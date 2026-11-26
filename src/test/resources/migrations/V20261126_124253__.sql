DROP TABLE IF EXISTS "inventory_logs";
DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "categories";
DROP TABLE IF EXISTS "customers";
DROP USER IF EXISTS "web_app_user";
CREATE USER "web_app_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "loyalty_points" INTEGER DEFAULT 0,
    "phone_number" VARCHAR(20),
    "address_line1" VARCHAR(255),
    "city" VARCHAR(100),
    "postal_code" VARCHAR(20),
    "country_code" CHAR(2)
);
CREATE TABLE "categories" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(100) NOT NULL,
    "description" TEXT,
    "parent_id" INTEGER,
    "is_visible" BOOLEAN DEFAULT TRUE
);
CREATE TABLE "products" (
    "id" SERIAL PRIMARY KEY,
    "category_id" INTEGER REFERENCES "categories"("id"),
    "sku" VARCHAR(50) UNIQUE NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "price" NUMERIC(12, 2) NOT NULL,
    "stock_quantity" INTEGER DEFAULT 0,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_discontinued" BOOLEAN DEFAULT FALSE,
    "weight_grams" INTEGER,
    "manufacturer" VARCHAR(100)
);
CREATE TABLE "orders" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers"("id"),
    "order_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "total_amount" NUMERIC(12, 2) DEFAULT 0.00,
    "status" VARCHAR(50) DEFAULT 'pending',
    "shipping_address" TEXT,
    "tracking_number" VARCHAR(100),
    "payment_method" VARCHAR(50),
    "is_paid" BOOLEAN DEFAULT FALSE,
    "notes" TEXT
);
CREATE TABLE "order_items" (
    "id" SERIAL PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders"("id"),
    "product_id" INTEGER REFERENCES "products"("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" NUMERIC(12, 2) NOT NULL,
    "discount" NUMERIC(12, 2) DEFAULT 0.00,
    "tax_amount" NUMERIC(12, 2) DEFAULT 0.00
);
CREATE TABLE "inventory_logs" (
    "id" SERIAL PRIMARY KEY,
    "product_id" INTEGER REFERENCES "products"("id"),
    "change_amount" INTEGER NOT NULL,
    "reason" VARCHAR(255),
    "log_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "user_performed" VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE ON "customers" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE ON "orders" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE ON "order_items" TO "web_app_user";
GRANT SELECT ON "products" TO "web_app_user";
GRANT SELECT ON "categories" TO "web_app_user";
INSERT INTO "categories" ("name", "description") VALUES ('Electronics', 'All electronic gadgets');
INSERT INTO "categories" ("name", "description") VALUES ('Books', 'Physical and digital books');
INSERT INTO "customers" ("first_name", "last_name", "email", "phone_number") VALUES ('John', 'Doe', 'john.doe@example.com', '555-0101');
INSERT INTO "customers" ("first_name", "last_name", "email", "phone_number") VALUES ('Jane', 'Smith', 'jane.smith@example.com', '555-0102');
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (1, 'ELEC-001', 'Smartphone', 699.99, 100);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (1, 'ELEC-002', 'Laptop', 1299.99, 50);
INSERT INTO "products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (2, 'BOOK-001', 'Learning SQL', 45.00, 200);
INSERT INTO "orders" ("customer_id", "total_amount", "status", "payment_method") VALUES (1, 699.99, 'completed', 'Credit Card');
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "unit_price") VALUES (1, 1, 1, 699.99);
UPDATE "products" SET "stock_quantity" = "stock_quantity" - 1 WHERE "id" = 1;
INSERT INTO "inventory_logs" ("product_id", "change_amount", "reason", "user_performed") VALUES (1, -1, 'Order #1 fulfillment', 'system_admin');
SELECT * FROM "customers" WHERE "is_active" = TRUE;
SELECT * FROM "products" WHERE "price" > 100.00;
SELECT count(*) FROM "orders";
SELECT sum("total_amount") FROM "orders";
SELECT "name", "price" FROM "products" ORDER BY "price" DESC;
SELECT "first_name", "last_name" FROM "customers" WHERE "email" LIKE '%@example.com';
UPDATE "customers" SET "loyalty_points" = "loyalty_points" + 10 WHERE "id" = 1;
UPDATE "products" SET "description" = 'High performance smartphone' WHERE "sku" = 'ELEC-001';
SELECT "order_date", "total_amount" FROM "orders" WHERE "order_date" > '2023-01-01';
ALTER TABLE "customers" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "products" ADD COLUMN "warranty_months" INTEGER;
ALTER TABLE "orders" ADD COLUMN "shipping_date" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "order_items" ADD COLUMN "is_returned" BOOLEAN DEFAULT FALSE;
ALTER TABLE "categories" ADD COLUMN "slug" VARCHAR(100);
SELECT * FROM "products" LIMIT 5;
SELECT * FROM "orders" JOIN "customers" ON "orders"."customer_id" = "customers"."id";
INSERT INTO "categories" ("name") VALUES ('Home & Garden');
INSERT INTO "products" ("category_id", "sku", "name", "price") VALUES (3, 'HOME-001', 'Blender', 89.99);
DELETE FROM "inventory_logs" WHERE "log_date" < CURRENT_DATE - INTERVAL '1 year';
SELECT DISTINCT "country_code" FROM "customers";
SELECT "name", "stock_quantity" FROM "products" WHERE "stock_quantity" < 10;
UPDATE "orders" SET "status" = 'shipped' WHERE "id" = 1;
SELECT * FROM "customers" ORDER BY "created_at" ASC;
INSERT INTO "inventory_logs" ("product_id", "change_amount", "reason") VALUES (2, 50, 'Restock');
UPDATE "products" SET "stock_quantity" = "stock_quantity" + 50 WHERE "id" = 2;
SELECT "first_name", "last_name", "email" FROM "customers" WHERE "loyalty_points" > 50;
SELECT * FROM "products" WHERE "manufacturer" IS NULL;
ALTER TABLE "customers" ADD COLUMN "middle_name" VARCHAR(100);
SELECT * FROM "orders" WHERE "status" != 'cancelled';
SELECT avg("price") FROM "products";
SELECT max("price") FROM "products";
SELECT min("price") FROM "products";
SELECT count("id") FROM "customers";
SELECT * FROM "products" WHERE "name" ILIKE 'smar%';
SELECT * FROM "orders" ORDER BY "total_amount" DESC LIMIT 10;