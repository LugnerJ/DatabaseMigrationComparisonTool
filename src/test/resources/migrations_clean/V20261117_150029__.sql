DROP TABLE IF EXISTS "invoice_line_items";
DROP TABLE IF EXISTS "invoices";
DROP TABLE IF EXISTS "order_details";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "categories";
DROP TABLE IF EXISTS "customers";
DROP USER IF EXISTS "web_app_user";
DROP USER IF EXISTS "report_generator";

CREATE TABLE "customers" (
    "customer_id" INT PRIMARY KEY,
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "email" VARCHAR(255),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "total_spend" NUMERIC(15, 2) DEFAULT 0.00,
    "region" VARCHAR(50),
    "metadata" TEXT
);

CREATE TABLE "categories" (
    "category_id" INT PRIMARY KEY,
    "category_name" VARCHAR(100),
    "parent_id" INT,
    "description" TEXT
);

CREATE TABLE "products" (
    "product_id" INT PRIMARY KEY,
    "product_name" VARCHAR(200),
    "category_id" INT,
    "unit_price" NUMERIC(15, 2),
    "stock_quantity" INT,
    "is_discontinued" BOOLEAN DEFAULT FALSE,
    "supplier_code" VARCHAR(50)
);

CREATE TABLE "orders" (
    "order_id" INT PRIMARY KEY,
    "customer_id" INT,
    "order_date" TIMESTAMP,
    "status" VARCHAR(50),
    "shipping_address" TEXT,
    "billing_address" TEXT,
    "tracking_number" VARCHAR(100),
    "discount_code" VARCHAR(20)
);

CREATE TABLE "order_details" (
    "detail_id" INT PRIMARY KEY,
    "order_id" INT,
    "product_id" INT,
    "quantity" INT,
    "price_at_purchase" NUMERIC(15, 2)
);

CREATE TABLE "invoices" (
    "invoice_id" INT PRIMARY KEY,
    "order_id" INT,
    "issued_date" DATE,
    "due_date" DATE,
    "total_amount" NUMERIC(15, 2),
    "tax_amount" NUMERIC(15, 2),
    "payment_status" VARCHAR(50)
);

CREATE TABLE "invoice_line_items" (
    "line_id" INT PRIMARY KEY,
    "invoice_id" INT,
    "description" VARCHAR(255),
    "amount" NUMERIC(15, 2)
);

CREATE USER "web_app_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "report_generator" WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "customers" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "orders" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "order_details" TO "web_app_user";
GRANT SELECT ON TABLE "products" TO "web_app_user";
GRANT SELECT ON TABLE "categories" TO "web_app_user";

GRANT SELECT ON TABLE "customers" TO "report_generator";
GRANT SELECT ON TABLE "orders" TO "report_generator";
GRANT SELECT ON TABLE "order_details" TO "report_generator";
GRANT SELECT ON TABLE "invoices" TO "report_generator";
GRANT SELECT ON TABLE "invoice_line_items" TO "report_generator";

ALTER TABLE "customers" ADD COLUMN "loyalty_points" INT DEFAULT 0;
ALTER TABLE "customers" ADD COLUMN "last_login" TIMESTAMP;
ALTER TABLE "products" ADD COLUMN "warehouse_location" VARCHAR(100);
ALTER TABLE "products" ADD COLUMN "weight_grams" INT;
ALTER TABLE "orders" ADD COLUMN "internal_notes" TEXT;
ALTER TABLE "orders" ADD COLUMN "priority_level" INT;
ALTER TABLE "invoices" ADD COLUMN "notes" TEXT;

INSERT INTO "categories" ("category_id", "category_name") VALUES (1, 'Electronics');
INSERT INTO "categories" ("category_id", "category_name") VALUES (2, 'Furniture');
INSERT INTO "categories" ("category_id", "category_name") VALUES (3, 'Stationery');

INSERT INTO "products" ("product_id", "product_name", "category_id", "unit_price", "stock_quantity") VALUES (101, 'Mechanical Keyboard', 1, 150.00, 50);
INSERT INTO "products" ("product_id", "product_name", "category_id", "unit_price", "stock_quantity") VALUES (102, 'Office Chair', 2, 300.00, 20);
INSERT INTO "products" ("product_id", "product_name", "category_id", "unit_price", "stock_quantity") VALUES (103, 'A4 Paper Pack', 3, 5.50, 500);

-- Extended configuration simulation lines
-- Line 100 
-- Line 101
-- Line 102
-- Line 103
-- Line 104
-- Line 105
-- Line 106
-- Line 107
-- Line 108
-- Line 109
-- Line 110