DROP TABLE IF EXISTS "inventory_logs";
DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "categories";
DROP USER IF EXISTS "app_service_user";
DROP USER IF EXISTS "report_reader";
CREATE TABLE "categories" (
    "category_id" INTEGER PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "created_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE
);
CREATE TABLE "customers" (
    "customer_id" INTEGER PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "phone" VARCHAR(20),
    "registration_date" DATE DEFAULT CURRENT_DATE,
    "is_premium" BOOLEAN DEFAULT FALSE
);
CREATE TABLE "products" (
    "product_id" INTEGER PRIMARY KEY,
    "category_id" INTEGER REFERENCES "categories"("category_id"),
    "sku" VARCHAR(50) UNIQUE NOT NULL,
    "title" VARCHAR(255) NOT NULL,
    "base_price" NUMERIC(12, 2) NOT NULL,
    "stock_quantity" INTEGER NOT NULL DEFAULT 0,
    "last_updated" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "orders" (
    "order_id" INTEGER PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers"("customer_id"),
    "order_date" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "status" VARCHAR(50) NOT NULL,
    "total_amount" NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    "shipping_address" TEXT
);
CREATE TABLE "order_items" (
    "item_id" INTEGER PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders"("order_id"),
    "product_id" INTEGER REFERENCES "products"("product_id"),
    "quantity" INTEGER NOT NULL,
    "price_at_purchase" NUMERIC(12, 2) NOT NULL
);
CREATE TABLE "inventory_logs" (
    "log_id" INTEGER PRIMARY KEY,
    "product_id" INTEGER REFERENCES "products"("product_id"),
    "change_amount" INTEGER NOT NULL,
    "change_reason" VARCHAR(255),
    "recorded_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER "app_service_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "report_reader" WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "categories" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "customers" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "products" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "orders" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "order_items" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "inventory_logs" TO "app_service_user";
GRANT SELECT ON TABLE "categories" TO "report_reader";
GRANT SELECT ON TABLE "customers" TO "report_reader";
GRANT SELECT ON TABLE "products" TO "report_reader";
GRANT SELECT ON TABLE "orders" TO "report_reader";
GRANT SELECT ON TABLE "order_items" TO "report_reader";
GRANT SELECT ON TABLE "inventory_logs" TO "report_reader";
ALTER TABLE "categories" ADD COLUMN "internal_code" VARCHAR(10);
ALTER TABLE "categories" ADD COLUMN "priority" INTEGER;
ALTER TABLE "customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "customers" ADD COLUMN "last_login" TIMESTAMP;
ALTER TABLE "products" ADD COLUMN "is_discontinued" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "weight" NUMERIC(10, 3);
ALTER TABLE "orders" ADD COLUMN "tracking_number" VARCHAR(100);
ALTER TABLE "orders" ADD COLUMN "tax_amount" NUMERIC(12, 2);
ALTER TABLE "order_items" ADD COLUMN "discount" NUMERIC(10, 2);
ALTER TABLE "order_items" ADD COLUMN "warehouse_location" VARCHAR(50);
ALTER TABLE "inventory_logs" ADD COLUMN "operator_id" INTEGER;
ALTER TABLE "inventory_logs" ADD COLUMN "batch_number" VARCHAR(50);
INSERT INTO "categories" ("category_id", "name", "description", "internal_code", "priority") VALUES (1, 'Electronics', 'Devices and gadgets', 'ELEC', 1);
INSERT INTO "categories" ("category_id", "name", "description", "internal_code", "priority") VALUES (2, 'Books', 'Hardcover and softcover books', 'BOOK', 2);
INSERT INTO "products" ("product_id", "category_id", "sku", "title", "base_price", "stock_quantity", "weight") VALUES (101, 1, 'LAPTOP-001', 'High Performance Laptop', 1200.00, 50, 2.500);
INSERT INTO "products" ("product_id", "category_id", "sku", "title", "base_price", "stock_quantity", "weight") VALUES (102, 2, 'BOOK-999', 'Learning PostgreSQL 16', 45.00, 200, 0.800);
INSERT INTO "customers" ("customer_id", "first_name", "last_name", "email", "loyalty_points") VALUES (1, 'John', 'Doe', 'john.doe@example.com', 150);
INSERT INTO "orders" ("order_id", "customer_id", "status", "total_amount", "tax_amount") VALUES (5001, 1, 'SHIPPED', 1245.00, 100.00);
INSERT INTO "order_items" ("item_id", "order_id", "product_id", "quantity", "price_at_purchase") VALUES (9001, 5001, 101, 1, 1200.00);
INSERT INTO "order_items" ("item_id", "order_id", "product_id", "quantity", "price_at_purchase") VALUES (9002, 5001, 102, 1, 45.00);
INSERT INTO "inventory_logs" ("log_id", "product_id", "change_amount", "change_reason") VALUES (1, 101, -1, 'Sale of order 5001');
INSERT INTO "inventory_logs" ("log_id", "product_id", "change_amount", "change_reason") VALUES (2, 102, -1, 'Sale of order 5001');