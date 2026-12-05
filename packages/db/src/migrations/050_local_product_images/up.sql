-- The product photos are served by this app (apps/web/public/products/),
-- not from the template's own image store: 030_seed_products wrote the
-- template's addresses, and its checksum keeps it as it is, so this moves
-- each of the ten rows the seed wrote to the copy shipped with the app.
--
-- Idempotent, as every migration here must be: a row is matched on the file
-- name the seed gave it, so a row already moved, or a product someone has
-- since given another photo, is left alone.
UPDATE products SET image_url = '/products/smartphone.webp' WHERE image_url LIKE 'https://%/smartphone-gaPvyZW6aww0IhD3dOpaU6gBGILtcJ.webp';
UPDATE products SET image_url = '/products/earbuds.webp' WHERE image_url LIKE 'https://%/earbuds-3rew4JGdIK81KNlR8Edr8NBBhFTOtX.webp';
UPDATE products SET image_url = '/products/home.webp' WHERE image_url LIKE 'https://%/home-iTeNnmKSMnrykOS9IYyJvnLFgap7Vw.webp';
UPDATE products SET image_url = '/products/tv.webp' WHERE image_url LIKE 'https://%/tv-H4l26crxtm9EQHLWc0ddrsXZ0V0Ofw.webp';
UPDATE products SET image_url = '/products/laptop.webp' WHERE image_url LIKE 'https://%/laptop-9bgUhjY491hkxiMDeSgqb9R5I3lHNL.webp';
UPDATE products SET image_url = '/products/headset.webp' WHERE image_url LIKE 'https://%/headset-lYnRnpjDbZkB78lS7nnqEJFYFAUDg6.webp';
UPDATE products SET image_url = '/products/watch.webp' WHERE image_url LIKE 'https://%/watch-S2VeARK6sEM9QFg4yNQNjHFaHc3sXv.webp';
UPDATE products SET image_url = '/products/speaker.webp' WHERE image_url LIKE 'https://%/speaker-4Zk0Ctx5AvxnwNNTFWVK4Gtpru4YEf.webp';
UPDATE products SET image_url = '/products/charger.webp' WHERE image_url LIKE 'https://%/charger-GzRr0NSkCj0ZYWkTMvxXGZQu47w9r5.webp';
UPDATE products SET image_url = '/products/thermostat.webp' WHERE image_url LIKE 'https://%/thermostat-8GnK2LDE3lZAjUVtiBk61RrSuqSTF7.webp';
