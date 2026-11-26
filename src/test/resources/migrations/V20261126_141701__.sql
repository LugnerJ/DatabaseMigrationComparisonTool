DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "categories";
DROP USER IF EXISTS "app_user_read";
DROP USER IF EXISTS "app_user_write";

CREATE TABLE "categories" (
    "id" INTEGER PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "products" (
    "id" INTEGER PRIMARY KEY,
    "category_id" INTEGER REFERENCES "categories"("id"),
    "sku" VARCHAR(50) NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "price" NUMERIC(12, 2) NOT NULL,
    "stock_quantity" INTEGER DEFAULT 0,
    "is_active" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "customers" (
    "id" INTEGER PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "phone" VARCHAR(20),
    "address_line1" VARCHAR(255),
    "city" VARCHAR(100),
    "postal_code" VARCHAR(20),
    "country" VARCHAR(100),
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "orders" (
    "id" INTEGER PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers"("id"),
    "order_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "status" VARCHAR(50) NOT NULL,
    "total_amount" NUMERIC(12, 2) NOT NULL,
    "shipping_address" TEXT,
    "notes" TEXT
);

CREATE TABLE "order_items" (
    "id" INTEGER PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders"("id"),
    "product_id" INTEGER REFERENCES "products"("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" NUMERIC(12, 2) NOT NULL,
    "subtotal" NUMERIC(12, 2) NOT NULL
);

CREATE USER "app_user_read" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "app_user_write" WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO "app_user_read";
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO "app_user_write";

ALTER TABLE "categories" ADD COLUMN "internal_code" VARCHAR(10);
ALTER TABLE "categories" ADD COLUMN "priority" INTEGER;
ALTER TABLE "products" ADD COLUMN "weight" NUMERIC(10, 3);
ALTER TABLE "products" ADD COLUMN "dimensions" VARCHAR(50);
ALTER TABLE "customers" ADD COLUMN "loyalty_points" INTEGER;
ALTER TABLE "customers" ADD COLUMN "birth_date" DATE;
ALTER TABLE "orders" ADD COLUMN "tracking_number" VARCHAR(100);
ALTER TABLE "orders" ADD COLUMN "payment_method" VARCHAR(50);
ALTER TABLE "order_items" ADD COLUMN "discount" NUMERIC(10, 2);
ALTER TABLE "order_items" ADD COLUMN "tax_rate" NUMERIC(5, 4);

INSERT INTO "categories" ("id", "name", "description", "internal_code", "priority") VALUES (1, 'Electronics', 'Gadgets and hardware', 'ELEC', 1);
INSERT INTO "categories" ("id", "name", "description", "internal_code", "priority") VALUES (2, 'Books', 'Literature and educational', 'BOOK', 2);
INSERT INTO "products" ("id", "category_id", "sku", "name", "price", "stock_quantity", "weight") VALUES (101, 1, 'LAPTOP-001', 'Pro Laptop', 1200.00, 50, 1.500);
INSERT INTO "products" ("id", "category_id", "sku", "name", "price", "stock_quantity", "weight") VALUES (102, 2, 'BOOK-999', 'SQL Mastery', 45.00, 200, 0.500);
INSERT INTO "customers" ("id", "first_name", "last_name", "email", "loyalty_points") VALUES (1, 'John', 'Doe', 'john.doe@example.com', 150);
INSERT INTO "orders" ("id", "customer_id", "status", "total_amount", "payment_method") VALUES (5001, 1, 'SHIPPED', 1245.00, 'Credit Card');
INSERT INTO "order_items" ("id", "order_id", "product_id", "quantity", "unit_price", "subtotal") VALUES (9001, 5001, 101, 1, 1200.00, 1200.00);
INSERT INTO "order_items" ("id", "order_id", "product_id", "quantity", "unit_price", "subtotal") VALUES (9002, 5001, 102, 1, 45.00, 45.00);

ALTER TABLE "categories" ADD COLUMN "is_archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "categories" ADD COLUMN "meta_tag" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "manufacturer" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "warranty_period_months" INTEGER;
ALTER TABLE "customers" ADD COLUMN "is_verified" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "last_login" TIMESTAMP;
ALTER TABLE "orders" ADD COLUMN "is_gift" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "processed_by" VARCHAR(100);
ALTER TABLE "order_items" ADD COLUMN "return_reason" VARCHAR(255);
ALTER TABLE "order_items" ADD COLUMN "replacement_item_id" INTEGER;

-- Final consistency check of logic
UPDATE "categories" SET "meta_tag" = 'electronics_dept' WHERE "id" = 1;
UPDATE "products" SET "manufacturer" = 'TechCorp' WHERE "id" = 101;
UPDATE "customers" SET "is_verified" = TRUE WHERE "id" = 1;
UPDATE "orders" SET "processed_by" = 'Admin_01' WHERE "id" = 5001;

-- Verification of table existence
SELECT count(*) FROM "categories";
SELECT count(*) FROM "products";
SELECT count(*) FROM "customers";
SELECT count(*) FROM "orders";
SELECT count(*) FROM "order_items";

-- End of migration script
SELECT 'Migration Complete' AS status;