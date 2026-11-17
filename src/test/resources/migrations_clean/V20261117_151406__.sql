DROP TABLE IF EXISTS "orders_audit";
DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "categories";
DROP TABLE IF EXISTS "customers";
DROP ROLE IF EXISTS "service_user";

CREATE TABLE "categories" (
    "id" INTEGER PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "active" BOOLEAN DEFAULT TRUE
);

CREATE TABLE "customers" (
    "id" INTEGER PRIMARY KEY,
    "first_name" VARCHAR(255) NOT NULL,
    "last_name" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "phone" VARCHAR(50),
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "products" (
    "id" INTEGER PRIMARY KEY,
    "category_id" INTEGER REFERENCES "categories" ("id"),
    "name" VARCHAR(255) NOT NULL,
    "sku" VARCHAR(100) UNIQUE NOT NULL,
    "price" DECIMAL(12, 2) NOT NULL,
    "stock_quantity" INTEGER DEFAULT 0,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "orders" (
    "id" INTEGER PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers" ("id"),
    "order_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "total_amount" DECIMAL(12, 2) DEFAULT 0.00,
    "status" VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE "order_items" (
    "id" INTEGER PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders" ("id"),
    "product_id" INTEGER REFERENCES "products" ("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" DECIMAL(12, 2) NOT NULL,
    "line_total" DECIMAL(12, 2)
);

CREATE TABLE "orders_audit" (
    "audit_id" SERIAL PRIMARY KEY,
    "table_name" VARCHAR(50),
    "operation" VARCHAR(10),
    "record_id" INTEGER,
    "change_timestamp" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER "service_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON "categories" TO "service_user";
GRANT SELECT, INSERT, UPDATE ON "customers" TO "service_user";
GRANT SELECT, INSERT, UPDATE ON "products" TO "service_user";
GRANT SELECT, INSERT, UPDATE ON "orders" TO "service_user";
GRANT SELECT, INSERT, UPDATE ON "order_items" TO "service_user";
GRANT SELECT, INSERT ON "orders_audit" TO "service_user";

INSERT INTO "categories" ("id", "name", "description") VALUES (1, 'Electronics', 'Gadgets and devices');
INSERT INTO "categories" ("id", "name", "description") VALUES (2, 'Books', 'Physical and digital books');
INSERT INTO "categories" ("id", "name", "description") VALUES (3, 'Clothing', 'Apparel and accessories');

INSERT INTO "products" ("id", "category_id", "name", "sku", "price", "stock_quantity") VALUES (101, 1, 'Laptop', 'LAP-001', 999.99, 50);
INSERT INTO "products" ("id", "category_id", "name", "sku", "price", "stock_quantity") VALUES (102, 1, 'Smartphone', 'PHN-002', 499.50, 120);
INSERT INTO "products" ("id", "category_id", "name", "sku", "price", "stock_quantity") VALUES (103, 2, 'Novel', 'BOK-001', 19.99, 500);

INSERT INTO "customers" ("id", "first_name", "last_name", "email") VALUES (1, 'John', 'Doe', 'john.doe@example.com');
INSERT INTO "customers" ("id", "first_name", "last_name", "email") VALUES (2, 'Jane', 'Smith', 'jane.smith@example.com');

INSERT INTO "orders" ("id", "customer_id", "total_amount", "status") VALUES (5001, 1, 1499.49, 'completed');
INSERT INTO "order_items" ("id", "order_id", "product_id", "quantity", "unit_price", "line_total") VALUES (1, 5001, 101, 1, 999.99, 999.99);
INSERT INTO "order_items" ("id", "order_id", "product_id", "quantity", "unit_price", "line_total") VALUES (2, 5001, 102, 1, 499.50, 499.50);

INSERT INTO "orders_audit" ("table_name", "operation", "record_id") VALUES ('orders', 'INSERT', 5001);

ALTER TABLE "products" ADD COLUMN "reorder_level" INTEGER DEFAULT 10;
ALTER TABLE "customers" ADD COLUMN "is_premium" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "shipping_address" TEXT;
ALTER TABLE "orders" ADD COLUMN "billing_address" TEXT;
ALTER TABLE "categories" ADD COLUMN "priority" INTEGER DEFAULT 0;
ALTER TABLE "order_items" ADD COLUMN "discount_applied" DECIMAL(5, 2) DEFAULT 0.00;
ALTER TABLE "products" ADD COLUMN "manufacturer" VARCHAR(100);
ALTER TABLE "customers" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "orders" ADD COLUMN "tracking_number" VARCHAR(100);
ALTER TABLE "categories" ADD COLUMN "icon_path" VARCHAR(500);
ALTER TABLE "products" ADD COLUMN "warranty_months" INTEGER DEFAULT 12;
ALTER TABLE "customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "orders" ADD COLUMN "payment_method" VARCHAR(50);
ALTER TABLE "order_items" ADD COLUMN "tax_amount" DECIMAL(10, 2) DEFAULT 0.00;
ALTER TABLE "products" ADD COLUMN "dimensions" VARCHAR(50);
ALTER TABLE "customers" ADD COLUMN "last_login" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "orders" ADD COLUMN "promo_code" VARCHAR(20);
ALTER TABLE "categories" ADD COLUMN "parent_id" INTEGER;
ALTER TABLE "products" ADD COLUMN "weight" DECIMAL(8, 2);
ALTER TABLE "order_items" ADD COLUMN "notes" TEXT;

UPDATE "products" SET "manufacturer" = 'TechCorp' WHERE "id" = 101;
UPDATE "products" SET "manufacturer" = 'PhoneInc' WHERE "id" = 102;
UPDATE "customers" SET "is_premium" = TRUE WHERE "id" = 1;
UPDATE "orders" SET "payment_method" = 'Credit Card' WHERE "id" = 5001;
UPDATE "orders" SET "shipping_address" = '123 Maple St' WHERE "id" = 5001;
UPDATE "categories" SET "priority" = 10 WHERE "id" = 1;
UPDATE "categories" SET "priority" = 5 WHERE "id" = 2;
UPDATE "categories" SET "priority" = 1 WHERE "id" = 3;
UPDATE "order_items" SET "discount_applied" = 5.00 WHERE "id" = 1;
UPDATE "products" SET "dimensions" = '12x8x1' WHERE "id" = 101;
UPDATE "products" SET "dimensions" = '6x3x0.5' WHERE "id" = 102;
UPDATE "customers" SET "loyalty_points" = 150 WHERE "id" = 1;
UPDATE "customers" SET "loyalty_points" = 20 WHERE "id" = 2;
UPDATE "orders" SET "promo_code" = 'SAVE10' WHERE "id" = 5001;
UPDATE "products" SET "weight" = 2.5 WHERE "id" = 101;
UPDATE "products" SET "weight" = 0.3 WHERE "id" = 102;
UPDATE "categories" SET "icon_path" = '/icons/elec.png' WHERE "id" = 1;
UPDATE "categories" SET "icon_path" = '/icons/books.png' WHERE "id" = 2;
UPDATE "categories" SET "icon_path" = '/icons/cloth.png' WHERE "id" = 3;
UPDATE "order_items" SET "tax_amount" = 82.50 WHERE "id" = 1;
UPDATE "order_items" SET "tax_amount" = 41.25 WHERE "id" = 2;
UPDATE "products" SET "warranty_months" = 24 WHERE "id" = 101;
UPDATE "products" SET "warranty_months" = 12 WHERE "id" = 102;
UPDATE "customers" SET "last_login" = CURRENT_TIMESTAMP WHERE "id" = 1;
UPDATE "customers" SET "last_login" = CURRENT_TIMESTAMP WHERE "id" = 2;
UPDATE "orders" SET "billing_address" = '123 Maple St' WHERE "id" = 5001;
UPDATE "orders" SET "tracking_number" = 'TRK99887766' WHERE "id" = 5001;
UPDATE "categories" SET "parent_id" = 0 WHERE "id" = 1;
UPDATE "categories" SET "parent_id" = 0 WHERE "id" = 2;
UPDATE "categories" SET "parent_id" = 0 WHERE "id" = 3;
UPDATE "order_items" SET "notes" = 'Fragile' WHERE "id" = 1;
UPDATE "order_items" SET "notes" = 'Standard' WHERE "id" = 2;