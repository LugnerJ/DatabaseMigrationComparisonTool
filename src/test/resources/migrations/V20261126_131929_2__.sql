DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "customers";
DROP USER IF EXISTS "web_app_user";
CREATE USER "web_app_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "customers" (
    "customer_id" INTEGER PRIMARY KEY,
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "email" VARCHAR(255),
    "registration_date" DATE,
    "account_status" VARCHAR(20),
    "loyalty_points" INTEGER,
    "last_login" TIMESTAMP,
    "notes" TEXT
);
CREATE TABLE "products" (
    "product_id" INTEGER PRIMARY KEY,
    "sku" VARCHAR(50),
    "product_name" VARCHAR(200),
    "price" DECIMAL(12, 2),
    "stock_quantity" INTEGER,
    "category" VARCHAR(100),
    "is_active" BOOLEAN,
    "created_at" TIMESTAMP,
    "description" TEXT
);
CREATE TABLE "orders" (
    "order_id" INTEGER PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers"("customer_id"),
    "order_date" TIMESTAMP,
    "total_amount" DECIMAL(12, 2),
    "status" VARCHAR(50),
    "shipping_address" TEXT,
    "billing_address" TEXT,
    "tracking_number" VARCHAR(100),
    "discount_code" VARCHAR(20),
    "is_gift" BOOLEAN
);
CREATE TABLE "order_items" (
    "order_item_id" INTEGER PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders"("order_id"),
    "product_id" INTEGER REFERENCES "products"("product_id"),
    "quantity" INTEGER,
    "unit_price" DECIMAL(12, 2),
    "tax_amount" DECIMAL(12, 2),
    "discount_amount" DECIMAL(12, 2),
    "subtotal" DECIMAL(12, 2),
    "return_status" VARCHAR(50)
);
GRANT SELECT, INSERT, UPDATE ON "customers" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE ON "products" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE ON "orders" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE ON "order_items" TO "web_app_user";
INSERT INTO "customers" ("customer_id", "first_name", "last_name", "email", "registration_date", "account_status", "loyalty_points", "last_login", "notes") VALUES (1, 'John', 'Doe', 'john@example.com', '2023-01-01', 'active', 100, '2023-10-01 10:00:00', 'Gold member');
INSERT INTO "products" ("product_id", "sku", "product_name", "price", "stock_quantity", "category", "is_active", "created_at", "description") VALUES (1, 'SKU001', 'Laptop', 1200.00, 50, 'Electronics', TRUE, '2023-01-01 00:00:00', 'High performance laptop');
INSERT INTO "orders" ("order_id", "customer_id", "order_date", "total_amount", "status", "shipping_address", "billing_address", "tracking_number", "discount_code", "is_gift") VALUES (1, 1, '2023-10-01 11:00:00', 1200.00, 'shipped', '123 Main St', '123 Main St', 'TRK123456', 'SAVE10', FALSE);
INSERT INTO "order_items" ("order_item_id", "order_id", "product_id", "quantity", "unit_price", "tax_amount", "discount_amount", "subtotal", "return_status") VALUES (1, 1, 1, 1, 1200.00, 120.00, 0.00, 1320.00, 'none');
ALTER TABLE "customers" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "customers" ADD COLUMN "preferred_language" VARCHAR(10);
ALTER TABLE "customers" ADD COLUMN "marketing_opt_in" BOOLEAN;
ALTER TABLE "customers" ADD COLUMN "birth_date" DATE;
ALTER TABLE "customers" ADD COLUMN "secondary_email" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "weight" DECIMAL(8, 2);
ALTER TABLE "products" ADD COLUMN "dimensions" VARCHAR(50);
ALTER TABLE "products" ADD COLUMN "manufacturer" VARCHAR(100);
ALTER TABLE "products" ADD COLUMN "warranty_period" VARCHAR(50);
ALTER TABLE "products" ADD COLUMN "country_of_origin" VARCHAR(50);
ALTER TABLE "orders" ADD COLUMN "delivery_notes" TEXT;
ALTER TABLE "orders" ADD COLUMN "payment_method" VARCHAR(50);
ALTER TABLE "orders" ADD COLUMN "currency" VARCHAR(5);
ALTER TABLE "orders" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "orders" ADD COLUMN "device_type" VARCHAR(50);
ALTER TABLE "order_items" ADD COLUMN "warehouse_location" VARCHAR(50);
ALTER TABLE "order_items" ADD COLUMN "shelf_number" VARCHAR(20);
ALTER TABLE "order_items" ADD COLUMN "batch_number" VARCHAR(50);
ALTER TABLE "order_items" ADD COLUMN "expiry_date" DATE;
ALTER TABLE "order_items" ADD COLUMN "quality_control_passed" BOOLEAN;
UPDATE "customers" SET "marketing_opt_in" = TRUE WHERE "customer_id" = 1;
UPDATE "products" SET "weight" = 2.5 WHERE "product_id" = 1;
UPDATE "orders" SET "payment_method" = 'Credit Card' WHERE "order_id" = 1;
UPDATE "order_items" SET "quality_control_passed" = TRUE WHERE "order_item_id" = 1;
INSERT INTO "customers" ("customer_id", "first_name", "last_name", "email", "registration_date", "account_status", "loyalty_points", "last_login", "notes", "phone_number", "preferred_language", "marketing_opt_in", "birth_date", "secondary_email") VALUES (2, 'Jane', 'Smith', 'jane@example.com', '2023-02-01', 'active', 250, '2023-10-02 09:00:00', 'Regular', '555-0199', 'EN', TRUE, '1990-05-15', 'jane_work@example.com');
INSERT INTO "products" ("product_id", "sku", "product_name", "price", "stock_quantity", "category", "is_active", "created_at", "description", "weight", "dimensions", "manufacturer", "warranty_period", "country_of_origin") VALUES (2, 'SKU002', 'Mouse', 25.00, 200, 'Electronics', TRUE, '2023-02-01 00:00:00', 'Wireless mouse', 0.2, '10x5x3', 'Logitech', '2 Years', 'China');
INSERT INTO "orders" ("order_id", "customer_id", "order_date", "total_amount", "status", "shipping_address", "billing_address", "tracking_number", "discount_code", "is_gift", "delivery_notes", "payment_method", "currency", "ip_address", "device_type") VALUES (2, 2, '2023-10-02 10:00:00', 50.00, 'pending', '456 Oak Ave', '456 Oak Ave', 'TRK987654', NULL, TRUE, 'Leave at door', 'PayPal', 'USD', '192.168.1.1', 'Mobile');
INSERT INTO "order_items" ("order_item_id", "order_id", "product_id", "quantity", "unit_price", "tax_amount", "discount_amount", "subtotal", "return_status", "warehouse_location", "shelf_number", "batch_number", "expiry_date", "quality_control_passed") VALUES (2, 2, 2, 2, 25.00, 5.00, 0.00, 55.00, 'none', 'WH-A1', 'A-101', 'B202301', '2025-12-31', TRUE);
ALTER TABLE "customers" ALTER COLUMN "loyalty_points" SET DEFAULT 0;
ALTER TABLE "products" ALTER COLUMN "is_active" SET DEFAULT TRUE;
ALTER TABLE "orders" ALTER COLUMN "order_date" SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "order_items" ALTER COLUMN "quantity" SET DEFAULT 1;
ALTER TABLE "order_items" ALTER COLUMN "quality_control_passed" SET DEFAULT FALSE;
INSERT INTO "customers" ("customer_id", "first_name", "last_name", "email", "registration_date", "account_status", "loyalty_points", "last_login", "notes", "phone_number", "preferred_language", "marketing_opt_in", "birth_date", "secondary_email") VALUES (3, 'Alice', 'Brown', 'alice@example.com', '2023-03-01', 'suspended', 0, '2023-09-01 08:00:00', 'Blocked user', '555-0000', 'FR', FALSE, '1985-12-12', NULL);
INSERT INTO "products" ("product_id", "sku", "product_name", "price", "stock_quantity", "category", "is_active", "created_at", "description", "weight", "dimensions", "manufacturer", "warranty_period", "country_of_origin") VALUES (3, 'SKU003', 'Keyboard', 75.00, 100, 'Electronics', TRUE, '2023-03-01 00:00:00', 'Mechanical keyboard', 1.0, '40x15x4', 'Keychron', '1 Year', 'Taiwan');
INSERT INTO "orders" ("order_id", "customer_id", "order_date", "total_amount", "status", "shipping_address", "billing_address", "tracking_number", "discount_code", "is_gift", "delivery_notes", "payment_method", "currency", "ip_address", "device_type") VALUES (3, 3, '2023-10-03 09:00:00', 75.00, 'cancelled', '789 Pine Rd', '789 Pine Rd', NULL, NULL, FALSE, NULL, 'Credit Card', 'USD', '10.0.0.1', 'Desktop');
INSERT INTO "order_items" ("order_item_id", "order_id", "product_id", "quantity", "unit_price", "tax_amount", "discount_amount", "subtotal", "return_status", "warehouse_location", "shelf_number", "batch_number", "expiry_date", "quality_control_passed") VALUES (3, 3, 3, 1, 75.00, 7.50, 0.00, 82.50, 'none', 'WH-B2', 'B-202', 'B202302', '2026-06-30', TRUE)