-- The same SQL as packages/db/src/migrations/050_local_product_images/up.sql
-- (which says why), for drizzle-kit (`pnpm db:migrate`) against a local
-- database. A custom migration (`drizzle-kit generate --custom`): the data,
-- not the schema, changes.
UPDATE products SET image_url = '/products/smartphone.webp' WHERE image_url LIKE 'https://%/smartphone-gaPvyZW6aww0IhD3dOpaU6gBGILtcJ.webp';
--> statement-breakpoint
UPDATE products SET image_url = '/products/earbuds.webp' WHERE image_url LIKE 'https://%/earbuds-3rew4JGdIK81KNlR8Edr8NBBhFTOtX.webp';
--> statement-breakpoint
UPDATE products SET image_url = '/products/home.webp' WHERE image_url LIKE 'https://%/home-iTeNnmKSMnrykOS9IYyJvnLFgap7Vw.webp';
--> statement-breakpoint
UPDATE products SET image_url = '/products/tv.webp' WHERE image_url LIKE 'https://%/tv-H4l26crxtm9EQHLWc0ddrsXZ0V0Ofw.webp';
--> statement-breakpoint
UPDATE products SET image_url = '/products/laptop.webp' WHERE image_url LIKE 'https://%/laptop-9bgUhjY491hkxiMDeSgqb9R5I3lHNL.webp';
--> statement-breakpoint
UPDATE products SET image_url = '/products/headset.webp' WHERE image_url LIKE 'https://%/headset-lYnRnpjDbZkB78lS7nnqEJFYFAUDg6.webp';
--> statement-breakpoint
UPDATE products SET image_url = '/products/watch.webp' WHERE image_url LIKE 'https://%/watch-S2VeARK6sEM9QFg4yNQNjHFaHc3sXv.webp';
--> statement-breakpoint
UPDATE products SET image_url = '/products/speaker.webp' WHERE image_url LIKE 'https://%/speaker-4Zk0Ctx5AvxnwNNTFWVK4Gtpru4YEf.webp';
--> statement-breakpoint
UPDATE products SET image_url = '/products/charger.webp' WHERE image_url LIKE 'https://%/charger-GzRr0NSkCj0ZYWkTMvxXGZQu47w9r5.webp';
--> statement-breakpoint
UPDATE products SET image_url = '/products/thermostat.webp' WHERE image_url LIKE 'https://%/thermostat-8GnK2LDE3lZAjUVtiBk61RrSuqSTF7.webp';
