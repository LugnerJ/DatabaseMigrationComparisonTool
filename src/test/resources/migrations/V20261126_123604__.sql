DROP TABLE IF EXISTS "orders_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "inventory";
DROP TABLE IF EXISTS "shipping_logs";
DROP TABLE IF EXISTS "audit_logs";
DROP TABLE IF EXISTS "tax_rates";
DROP ROLE IF EXISTS "app_user";
DROP ROLE IF EXISTS "reporting_user";
CREATE TABLE "customers" (
    "customer_id" INTEGER PRIMARY KEY,
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "email" VARCHAR(255),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "membership_level" INTEGER,
    "phone_number" VARCHAR(20),
    "address_line1" TEXT,
    "city" VARCHAR(100),
    "postal_code" VARCHAR(20)
);
CREATE TABLE "products" (
    "product_id" INTEGER PRIMARY KEY,
    "sku" VARCHAR(50) UNIQUE,
    "product_name" VARCHAR(200),
    "description" TEXT,
    "price" NUMERIC(12, 2),
    "category_id" INTEGER,
    "weight" NUMERIC(8, 2),
    "is_discontinued" BOOLEAN DEFAULT FALSE,
    "manufacturer" VARCHAR(100),
    "warranty_months" INTEGER,
    "reorder_level" INTEGER
);
CREATE TABLE "orders" (
    "order_id" INTEGER PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers" ("customer_id"),
    "order_date" TIMESTAMP,
    "total_amount" NUMERIC(12, 2),
    "status" VARCHAR(50),
    "shipping_address" TEXT,
    "payment_method" VARCHAR(50),
    "tracking_number" VARCHAR(100),
    "delivery_notes" TEXT,
    "currency" VARCHAR(3),
    "tax_amount" NUMERIC(10, 2)
);
CREATE TABLE "orders_items" (
    "item_id" INTEGER PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders" ("order_id"),
    "product_id" INTEGER REFERENCES "products" ("product_id"),
    "quantity" INTEGER,
    "unit_price" NUMERIC(12, 2),
    "discount_applied" NUMERIC(10, 2),
    "notes" TEXT,
    "warehouse_location" VARCHAR(50),
    "batch_number" VARCHAR(50),
    "shelf_life_days" INTEGER
);
CREATE TABLE "inventory" (
    "stock_id" INTEGER PRIMARY KEY,
    "product_id" INTEGER REFERENCES "products" ("product_id"),
    "quantity_on_hand" INTEGER,
    "last_restocked" TIMESTAMP,
    "warehouse_id" INTEGER,
    "aisle_number" VARCHAR(10),
    "bin_number" VARCHAR(10),
    "minimum_stock" INTEGER,
    "maximum_stock" INTEGER,
    "last_audit_date" TIMESTAMP
);
CREATE TABLE "shipping_logs" (
    "log_id" INTEGER PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders" ("order_id"),
    "log_time" TIMESTAMP,
    "location" TEXT,
    "status_code" VARCHAR(20),
    "carrier" VARCHAR(50),
    "estimated_arrival" TIMESTAMP,
    "actual_arrival" TIMESTAMP,
    "is_delayed" BOOLEAN,
    "signature_required" BOOLEAN
);
CREATE TABLE "audit_logs" (
    "audit_id" INTEGER PRIMARY KEY,
    "table_name" VARCHAR(100),
    "operation" VARCHAR(10),
    "user_performed" VARCHAR(100),
    "timestamp" TIMESTAMP,
    "old_value" TEXT,
    "new_value" TEXT,
    "ip_address" VARCHAR(45),
    "app_version" VARCHAR(20),
    "session_id" VARCHAR(100)
);
CREATE TABLE "tax_rates" (
    "tax_id" INTEGER PRIMARY KEY,
    "region_code" VARCHAR(10),
    "tax_percentage" NUMERIC(5, 4),
    "effective_date" DATE,
    "expiry_date" DATE,
    "description" TEXT,
    "tax_type" VARCHAR(50),
    "is_vat" BOOLEAN,
    "admin_contact" VARCHAR(100),
    "notes" TEXT
);
CREATE ROLE "app_user" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE "reporting_user" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON "customers" TO "app_user";
GRANT SELECT, INSERT, UPDATE ON "products" TO "app_user";
GRANT SELECT, INSERT, UPDATE ON "orders" TO "app_user";
GRANT SELECT, INSERT, UPDATE ON "orders_items" TO "app_user";
GRANT SELECT, INSERT, UPDATE ON "inventory" TO "app_user";
GRANT SELECT ON "customers" TO "reporting_user";
GRANT SELECT ON "products" TO "reporting_user";
GRANT SELECT ON "orders" TO "reporting_user";
GRANT SELECT ON "orders_items" TO "reporting_user";
GRANT SELECT ON "inventory" TO "reporting_user";
GRANT SELECT ON "shipping_logs" TO "reporting_user";
GRANT SELECT ON "tax_rates" TO "reporting_user";
ALTER TABLE "customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "products" ADD COLUMN "dimensions" TEXT;
ALTER TABLE "orders" ADD COLUMN "priority_level" INTEGER DEFAULT 1;
ALTER TABLE "orders_items" ADD COLUMN "return_reason" TEXT;
ALTER TABLE "inventory" ADD COLUMN "damaged_quantity" INTEGER DEFAULT 0;
ALTER TABLE "shipping_logs" ADD COLUMN "courier_id" INTEGER;
ALTER TABLE "audit_logs" ADD COLUMN "error_trace" TEXT;
ALTER TABLE "tax_rates" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
INSERT INTO "tax_rates" ("tax_id", "region_code", "tax_percentage", "effective_date", "expiry_date", "description", "tax_type", "is_vat", "admin_contact", "notes", "is_active") VALUES (1, 'US-NY', 0.0887, '2023-01-01', '2099-12-31', 'New York Sales Tax', 'Sales', FALSE, 'admin@tax.gov', 'Standard rate', TRUE);
INSERT INTO "tax_rates" ("tax_id", "region_code", "tax_percentage", "effective_date", "expiry_date", "description", "tax_type", "is_vat", "admin_contact", "notes", "is_active") VALUES (2, 'EU-DE', 0.1900, '2023-01-01', '2099-12-31', 'German VAT', 'VAT', TRUE, 'vat-office@de.gov', 'Standard VAT', TRUE);
INSERT INTO "customers" ("customer_id", "first_name", "last_name", "email", "created_at", "is_active", "membership_level", "phone_number", "address_line1", "city", "postal_code", "loyalty_points") VALUES (1, 'John', 'Doe', 'john.doe@example.com', CURRENT_TIMESTAMP, TRUE, 1, '555-0101', '123 Maple St', 'New York', '10001', 100);
INSERT INTO "products" ("product_id", "sku", "product_name", "description", "price", "category_id", "weight", "is_discontinued", "manufacturer", "warranty_months", "reorder_level", "dimensions") VALUES (1, 'PROD-001', 'Widget A', 'High quality widget', 19.99, 10, 0.5, FALSE, 'Acme Corp', 12, 50, '10x10x5cm');
INSERT INTO "orders" ("order_id", "customer_id", "order_date", "total_amount", "status", "shipping_address", "payment_method", "tracking_number", "delivery_notes", "currency", "tax_amount", "priority_level") VALUES (1, 1, CURRENT_TIMESTAMP, 39.98, 'PENDING', '123 Maple St', 'Credit Card', 'TRACK123', 'None', 'USD', 3.54, 1);
INSERT INTO "orders_items" ("item_id", "order_id", "product_id", "quantity", "unit_price", "discount_applied", "notes", "warehouse_location", "batch_number", "shelf_life_days", "return_reason") VALUES (1, 1, 1, 2, 19.99, 0.00, 'Fresh stock', 'WH-NY-01', 'B-999', 365, NULL);
INSERT INTO "inventory" ("stock_id", "product_id", "quantity_on_hand", "last_restocked", "warehouse_id", "aisle_number", "bin_number", "minimum_stock", "maximum_stock", "last_audit_date", "damaged_quantity") VALUES (1, 1, 500, CURRENT_TIMESTAMP, 1, 'A1', 'B1', 10, 1000, CURRENT_TIMESTAMP, 0);
INSERT INTO "shipping_logs" ("log_id", "order_id", "log_time", "location", "status_code", "carrier", "estimated_arrival", "actual_arrival", "is_delayed", "signature_required", "courier_id") VALUES (1, 1, CURRENT_TIMESTAMP, 'Warehouse', 'PICKED', 'UPS', CURRENT_TIMESTAMP + INTERVAL '3 days', NULL, FALSE, FALSE, 1001);
INSERT INTO "audit_logs" ("audit_id", "table_name", "operation", "user_performed", "timestamp", "old_value", "new_value", "ip_address", "app_version", "session_id", "error_trace") VALUES (1, 'orders', 'INSERT', 'admin', CURRENT_TIMESTAMP, NULL, 'Initial order record', '127.0.0.1', '1.0.0', 'SESS-001', NULL);