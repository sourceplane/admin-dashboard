import { describe, expect, it } from "vitest";
import { createHash } from "node:crypto";
import { readFileSync } from "node:fs";
import * as path from "node:path";
import { manifest } from "@saas/db/manifest";
import { buildPlan, runMigrations } from "@saas/db/runner";

const migrationsDir = path.resolve(__dirname, "../../../packages/db/src/migrations");
const drizzleDir = path.resolve(__dirname, "../../../apps/web/lib/migrations");

// db-migrate applies packages/db's copy to stage and prod; drizzle-kit applies
// apps/web's to a local database. They must be the same statements.
const DRIZZLE_TWIN: Record<string, string> = {
  "010_products": "0000_products.sql",
  "020_row_level_security": "0001_row_level_security.sql",
  "030_seed_products": "0002_seed_products.sql",
  "040_app_secrets": "0003_app_secrets.sql",
  "050_local_product_images": "0004_local_product_images.sql",
};

function statements(sql: string): string[] {
  return sql
    .split("\n")
    .filter((line) => !line.trim().startsWith("--"))
    .join("\n")
    .split(";")
    .map((s) => s.replace(/\s+/g, " ").trim())
    .filter(Boolean);
}

describe("the migration manifest (packages/db)", () => {
  it("starts with the control migration and names every file with its checksum", () => {
    expect(manifest.migrations[0]?.id).toBe("000_control_baseline");
    for (const entry of manifest.migrations) {
      const file = readFileSync(path.join(migrationsDir, entry.path));
      expect(createHash("sha256").update(file).digest("hex"), entry.id).toBe(entry.checksum);
    }
  });

  it("plans every migration as pending offline", async () => {
    const result = await runMigrations(manifest, { mode: "plan", migrationsDir, adapter: null });
    expect(result.failed).toBeNull();
    expect(result.applied).toEqual(manifest.migrations.map((m) => m.id));
  });

  it("gives every app migration a drizzle-kit twin with the same statements", () => {
    const app = manifest.migrations.filter((m) => m.context === "app");
    expect(app.map((m) => m.id)).toEqual(Object.keys(DRIZZLE_TWIN));
    for (const entry of app) {
      const ours = readFileSync(path.join(migrationsDir, entry.path), "utf8");
      const twin = readFileSync(path.join(drizzleDir, DRIZZLE_TWIN[entry.id]!), "utf8");
      expect(statements(twin), entry.id).toEqual(statements(ours));
    }
  });

  it("lists every drizzle-kit migration in drizzle-kit's journal, in order", () => {
    const journal = JSON.parse(readFileSync(path.join(drizzleDir, "meta/_journal.json"), "utf8")) as {
      entries: { idx: number; tag: string }[];
    };
    expect(journal.entries.map((e) => `${e.tag}.sql`)).toEqual(Object.values(DRIZZLE_TWIN));
  });

  it("creates the enum and the table idempotently", () => {
    const sql = readFileSync(path.join(migrationsDir, "010_products/up.sql"), "utf8");
    expect(sql).toMatch(/CREATE TYPE "public"\."status"[^;]*;\s*EXCEPTION\s*WHEN duplicate_object THEN null;/);
    expect(sql).toMatch(/CREATE TABLE IF NOT EXISTS "products"/);
  });

  it("seeds by id, keeping a row that is already there", () => {
    const sql = readFileSync(path.join(migrationsDir, "030_seed_products/up.sql"), "utf8");
    expect(sql).toMatch(/ON CONFLICT \("id"\) DO NOTHING/);
    expect(sql).not.toMatch(/CREATE|DROP|DELETE|UPDATE/i);
  });

  it("skips what the database already recorded", () => {
    const applied = new Map([[manifest.migrations[0]!.id, manifest.migrations[0]!.checksum]]);
    const plan = buildPlan(manifest, applied, migrationsDir);
    expect(plan.alreadyApplied).toEqual([manifest.migrations[0]!.id]);
    expect(plan.pending.map((m) => m.id)).toEqual(manifest.migrations.slice(1).map((m) => m.id));
    expect(plan.checksumMismatches).toEqual([]);
  });
});
