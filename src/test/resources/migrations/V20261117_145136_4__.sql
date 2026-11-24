DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "categories";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "logs";
DROP TABLE IF EXISTS "inventory";
DROP ROLE IF EXISTS "app_user";
DROP ROLE IF EXISTS "reporting_user";

CREATE ROLE "app_user" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE "reporting_user" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE "categories" (
    "id" INT PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" VARCHAR(1024),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE
);

CREATE TABLE "customers" (
    "id" INT PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "phone" VARCHAR(50),
    "registered_date" DATE DEFAULT CURRENT_DATE,
    "credit_limit" DECIMAL(15, 2) DEFAULT 0.00
);

CREATE TABLE "products" (
    "id" INT PRIMARY KEY,
    "category_id" INT REFERENCES "categories"("id"),
    "sku" VARCHAR(50) UNIQUE NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "price" DECIMAL(15, 2) NOT NULL,
    "supplier" VARCHAR(255),
    "weight_grams" INT,
    "dimensions" VARCHAR(100)
);

CREATE TABLE "inventory" (
    "product_id" INT PRIMARY KEY REFERENCES "products"("id"),
    "stock_level" INT DEFAULT 0,
    "reorder_point" INT DEFAULT 10,
    "warehouse_location" VARCHAR(50),
    "last_restock" DATE
);

CREATE TABLE "orders" (
    "order_id" INT PRIMARY KEY,
    "customer_id" INT REFERENCES "customers"("id"),
    "order_date" TIMESTAMP NOT NULL,
    "status" VARCHAR(20) DEFAULT 'PENDING',
    "total_amount" DECIMAL(15, 2) NOT NULL,
    "shipping_address" VARCHAR(500),
    "tracking_number" VARCHAR(100),
    "payment_method" VARCHAR(50)
);

CREATE TABLE "logs" (
    "log_id" SERIAL PRIMARY KEY,
    "event_type" VARCHAR(50),
    "user_id" VARCHAR(50),
    "payload" VARCHAR(2000),
    "occurred_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE "customers" ADD COLUMN "loyalty_points" INT DEFAULT 0;
ALTER TABLE "products" ADD COLUMN "is_discontinued" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "tax_amount" DECIMAL(15, 2) DEFAULT 0.00;
ALTER TABLE "orders" ADD COLUMN "discount_code" VARCHAR(20);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO "app_user";
GRANT SELECT ON ALL TABLES IN SCHEMA public TO "reporting_user";

INSERT INTO "categories" ("id", "name", "description") VALUES (1, 'Electronics', 'Consumer electronic devices');
INSERT INTO "categories" ("id", "name", "description") VALUES (2, 'Books', 'Hardcover and paperback books');
INSERT INTO "categories" ("id", "name", "description") VALUES (3, 'Home Office', 'Furniture and stationary');
INSERT INTO "categories" ("id", "name", "description") VALUES (4, 'Kitchen', 'Appliances and utensils');
INSERT INTO "categories" ("id", "name", "description") VALUES (5, 'Gardening', 'Tools and plants');

INSERT INTO "customers" ("id", "first_name", "last_name", "email", "credit_limit") VALUES (101, 'John', 'Doe', 'john.doe@example.com', 5000.00);
INSERT INTO "customers" ("id", "first_name", "last_name", "email", "credit_limit") VALUES (102, 'Jane', 'Smith', 'jane.smith@example.com', 7500.00);
INSERT INTO "customers" ("id", "first_name", "last_name", "email", "credit_limit") VALUES (103, 'Alice', 'Brown', 'alice.brown@example.com', 2000.00);
INSERT INTO "customers" ("id", "first_name", "last_name", "email", "credit_limit") VALUES (104, 'Bob', 'White', 'bob.white@example.com', 3000.00);

INSERT INTO "products" ("id", "category_id", "sku", "name", "price") VALUES (1001, 1, 'ELEC-001', 'Laptop', 1200.00);
INSERT INTO "products" ("id", "category_id", "sku", "name", "price") VALUES (1002, 1, 'ELEC-002', 'Mouse', 25.00);
INSERT INTO "products" ("id", "category_id", "sku", "name", "price") VALUES (1003, 2, 'BOOK-001', 'Database Design', 45.00);
INSERT INTO "products" ("id", "category_id", "sku", "name", "price") VALUES (1004, 3, 'OFFI-001', 'Chair', 150.00);

INSERT INTO "inventory" ("product_id", "stock_level", "warehouse_location") VALUES (1001, 50, 'A1');
INSERT INTO "inventory" ("product_id", "stock_level", "warehouse_location") VALUES (1002, 200, 'B2');
INSERT INTO "inventory" ("product_id", "stock_level", "warehouse_location") VALUES (1003, 100, 'C3');
INSERT INTO "inventory" ("product_id", "stock_level", "warehouse_location") VALUES (1004, 30, 'D4');

UPDATE "customers" SET "loyalty_points" = 100 WHERE "id" = 101;
UPDATE "customers" SET "loyalty_points" = 150 WHERE "id" = 102;
UPDATE "customers" SET "loyalty_points" = 50 WHERE "id" = 103;

INSERT INTO "logs" ("event_type", "user_id", "payload") VALUES ('INIT', 'admin', 'Migration executed successfully');
INSERT INTO "logs" ("event_type", "user_id", "payload") VALUES ('DATA_LOAD', 'admin', 'Categories and products initialized');

COMMENT ON TABLE "customers" IS 'Stores customer master data';
COMMENT ON TABLE "products" IS 'Catalog of all items for sale';
COMMENT ON TABLE "orders" IS 'Historical transactional data';

ALTER TABLE "customers" ALTER COLUMN "first_name" SET STORAGE EXTENDED;
ALTER TABLE "customers" ALTER COLUMN "last_name" SET STORAGE EXTENDED;
ALTER TABLE "products" ALTER COLUMN "name" SET STORAGE EXTENDED;
ALTER TABLE "orders" ALTER COLUMN "shipping_address" SET STORAGE EXTENDED;

INSERT INTO "logs" ("event_type", "user_id", "payload") VALUES ('COMPLETION', 'admin', 'Database migration process finalized for production release cycle 2024-Q1');