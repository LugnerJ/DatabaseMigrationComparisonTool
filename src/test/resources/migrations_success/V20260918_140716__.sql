DROP TABLE IF EXISTS "public"."order_items";
DROP TABLE IF EXISTS "public"."orders";
DROP TABLE IF EXISTS "public"."products";
DROP TABLE IF EXISTS "public"."customers";
DROP TABLE IF EXISTS "public"."audit_logs";
DROP ROLE IF EXISTS "app_manager";
DROP ROLE IF EXISTS "app_reader";

CREATE TABLE "public"."customers" (
    "customer_id" INTEGER PRIMARY KEY,
    "first_name" VARCHAR(255) NOT NULL,
    "last_name" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "phone_number" VARCHAR(50),
    "address_line1" TEXT,
    "address_line2" TEXT,
    "city" VARCHAR(100),
    "postal_code" VARCHAR(20),
    "country" VARCHAR(100)
);

CREATE TABLE "public"."products" (
    "product_id" INTEGER PRIMARY KEY,
    "sku" VARCHAR(100) UNIQUE NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "price" NUMERIC(12, 2) NOT NULL,
    "stock_quantity" INTEGER DEFAULT 0,
    "category" VARCHAR(100),
    "is_available" BOOLEAN DEFAULT TRUE,
    "weight_grams" INTEGER,
    "manufacturer" VARCHAR(255),
    "warranty_period_months" INTEGER,
    "last_restocked" TIMESTAMP WITH TIME ZONE
);

CREATE TABLE "public"."orders" (
    "order_id" INTEGER PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "public"."customers"("customer_id"),
    "order_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "total_amount" NUMERIC(12, 2) NOT NULL,
    "status" VARCHAR(50),
    "shipping_address" TEXT,
    "billing_address" TEXT,
    "payment_method" VARCHAR(50),
    "tracking_number" VARCHAR(100),
    "notes" TEXT,
    "discount_code" VARCHAR(50),
    "tax_amount" NUMERIC(12, 2)
);

CREATE TABLE "public"."order_items" (
    "order_item_id" INTEGER PRIMARY KEY,
    "order_id" INTEGER REFERENCES "public"."orders"("order_id"),
    "product_id" INTEGER REFERENCES "public"."products"("product_id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" NUMERIC(12, 2) NOT NULL,
    "line_total" NUMERIC(12, 2) NOT NULL,
    "tax_rate" NUMERIC(5, 2),
    "discount_amount" NUMERIC(12, 2),
    "return_status" VARCHAR(50),
    "warehouse_location" VARCHAR(50)
);

CREATE TABLE "public"."audit_logs" (
    "log_id" INTEGER PRIMARY KEY,
    "table_name" VARCHAR(100),
    "operation" VARCHAR(10),
    "changed_by" VARCHAR(100),
    "change_timestamp" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "old_value" TEXT,
    "new_value" TEXT,
    "ip_address" VARCHAR(45),
    "user_agent" TEXT,
    "session_id" VARCHAR(255),
    "severity_level" INTEGER,
    "module_name" VARCHAR(100)
);

CREATE ROLE "app_manager" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE "app_reader" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "public"."customers" TO "app_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "public"."products" TO "app_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "public"."orders" TO "app_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "public"."order_items" TO "app_manager";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "public"."audit_logs" TO "app_manager";

GRANT SELECT ON TABLE "public"."customers" TO "app_reader";
GRANT SELECT ON TABLE "public"."products" TO "app_reader";
GRANT SELECT ON TABLE "public"."orders" TO "app_reader";
GRANT SELECT ON TABLE "public"."order_items" TO "app_reader";

ALTER TABLE "public"."customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "public"."customers" ADD COLUMN "last_login" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "public"."products" ADD COLUMN "min_stock_level" INTEGER DEFAULT 5;
ALTER TABLE "public"."products" ADD COLUMN "is_featured" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."orders" ADD COLUMN "is_gift" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."orders" ADD COLUMN "delivery_date" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "public"."order_items" ADD COLUMN "gift_message" TEXT;
ALTER TABLE "public"."audit_logs" ADD COLUMN "request_id" VARCHAR(100);
ALTER TABLE "public"."audit_logs" ADD COLUMN "error_code" VARCHAR(50);

INSERT INTO "public"."products" ("product_id", "sku", "name", "price", "stock_quantity") VALUES (1, 'SKU-001', 'Generic Product', 10.00, 100);
INSERT INTO "public"."products" ("product_id", "sku", "name", "price", "stock_quantity") VALUES (2, 'SKU-002', 'Premium Widget', 50.00, 50);
INSERT INTO "public"."products" ("product_id", "sku", "name", "price", "stock_quantity") VALUES (3, 'SKU-003', 'Basic Gadget', 25.00, 75);
INSERT INTO "public"."products" ("product_id", "sku", "name", "price", "stock_quantity") VALUES (4, 'SKU-004', 'Super Gadget', 100.00, 20);
INSERT INTO "public"."products" ("product_id", "sku", "name", "price", "stock_quantity") VALUES (5, 'SKU-005', 'Essential Kit', 75.00, 30);
INSERT INTO "public"."products" ("product_id", "sku", "name", "price", "stock_quantity") VALUES (6, 'SKU-006', 'Basic Tool', 15.00, 200);
INSERT INTO "public"."products" ("product_id", "sku", "name", "price", "stock_quantity") VALUES (7, 'SKU-007', 'Advanced Tool', 150.00, 10);
INSERT INTO "public"."products" ("product_id", "sku", "name", "price", "stock_quantity") VALUES (8, 'SKU-008', 'Software License', 200.00, 999);
INSERT INTO "public"."products" ("product_id", "sku", "name", "price", "stock_quantity") VALUES (9, 'SKU-009', 'Support Plan', 500.00, 1000);
INSERT INTO "public"."products" ("product_id", "sku", "name", "price", "stock_quantity") VALUES (10, 'SKU-010', 'Replacement Parts', 5.00, 500)