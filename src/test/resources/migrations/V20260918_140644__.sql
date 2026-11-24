DROP TABLE IF EXISTS "public"."audit_logs";
DROP TABLE IF EXISTS "public"."orders";
DROP TABLE IF EXISTS "public"."products";
DROP TABLE IF EXISTS "public"."users_data";
DROP USER IF EXISTS "app_manager";
DROP USER IF EXISTS "readonly_user";
CREATE TABLE "public"."users_data" (
    "id" SERIAL PRIMARY KEY,
    "username" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "is_active" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "last_login" TIMESTAMP WITH TIME ZONE,
    "user_role" VARCHAR(50) DEFAULT 'member'
);
CREATE TABLE "public"."products" (
    "product_id" SERIAL PRIMARY KEY,
    "sku" VARCHAR(100) UNIQUE NOT NULL,
    "product_name" VARCHAR(500) NOT NULL,
    "stock_quantity" INTEGER DEFAULT 0,
    "price" DECIMAL(12, 2) NOT NULL,
    "manufacturer_id" INTEGER,
    "is_discontinued" BOOLEAN DEFAULT FALSE,
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "public"."orders" (
    "order_id" SERIAL PRIMARY KEY,
    "user_id" INTEGER REFERENCES "public"."users_data"("id"),
    "order_status" VARCHAR(50) DEFAULT 'pending',
    "total_amount" DECIMAL(15, 2) DEFAULT 0.00,
    "shipping_address" TEXT,
    "order_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "tracking_number" VARCHAR(200)
);
CREATE TABLE "public"."audit_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "table_name" VARCHAR(100),
    "action_type" VARCHAR(20),
    "changed_by" VARCHAR(255),
    "log_timestamp" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "details" TEXT
);
CREATE USER "app_manager" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "readonly_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA "public" TO "app_manager";
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA "public" TO "app_manager";
GRANT SELECT ON ALL TABLES IN SCHEMA "public" TO "readonly_user";
ALTER TABLE "public"."users_data" ADD COLUMN "profile_bio" TEXT;
ALTER TABLE "public"."users_data" ADD COLUMN "login_attempts" INTEGER DEFAULT 0;
ALTER TABLE "public"."products" ADD COLUMN "description" TEXT;
ALTER TABLE "public"."products" ADD COLUMN "category_code" VARCHAR(20);
ALTER TABLE "public"."orders" ADD COLUMN "payment_method" VARCHAR(50);
ALTER TABLE "public"."orders" ADD COLUMN "delivery_estimate" DATE;
INSERT INTO "public"."users_data" ("username", "email", "user_role") VALUES ('admin_root', 'admin@internal.local', 'admin');
INSERT INTO "public"."users_data" ("username", "email", "user_role") VALUES ('support_user', 'support@internal.local', 'staff');
INSERT INTO "public"."products" ("sku", "product_name", "price") VALUES ('SKU-001', 'Enterprise Server', 5000.00);
INSERT INTO "public"."products" ("sku", "product_name", "price") VALUES ('SKU-002', 'Workstation Pro', 2500.00);
INSERT INTO "public"."products" ("sku", "product_name", "price") VALUES ('SKU-003', 'Cloud Storage Unit', 150.00);
INSERT INTO "public"."products" ("sku", "product_name", "price") VALUES ('SKU-004', 'Networking Switch', 800.00);
INSERT INTO "public"."products" ("sku", "product_name", "price") VALUES ('SKU-005', 'Display Monitor 4K', 450.00);
INSERT INTO "public"."orders" ("user_id", "order_status", "total_amount") VALUES (1, 'completed', 7500.00);
INSERT INTO "public"."orders" ("user_id", "order_status", "total_amount") VALUES (2, 'shipped', 150.00);
INSERT INTO "public"."audit_logs" ("table_name", "action_type", "changed_by", "details") VALUES ('users_data', 'INSERT', 'system', 'Created admin root');
INSERT INTO "public"."audit_logs" ("table_name", "action_type", "changed_by", "details") VALUES ('products', 'INSERT', 'admin_root', 'Initialized core inventory');
UPDATE "public"."products" SET "stock_quantity" = 10 WHERE "sku" = 'SKU-001';
UPDATE "public"."products" SET "stock_quantity" = 25 WHERE "sku" = 'SKU-002';
UPDATE "public"."products" SET "stock_quantity" = 100 WHERE "sku" = 'SKU-003';
UPDATE "public"."products" SET "stock_quantity" = 50 WHERE "sku" = 'SKU-004';
UPDATE "public"."products" SET "stock_quantity" = 200 WHERE "sku" = 'SKU-005';
ALTER TABLE "public"."audit_logs" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "public"."audit_logs" ADD COLUMN "severity_level" INTEGER DEFAULT 1;
ALTER TABLE "public"."orders" ADD COLUMN "processed_by" VARCHAR(100);
ALTER TABLE "public"."orders" ADD COLUMN "is_cancelled" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."products" ADD COLUMN "weight_kg" DECIMAL(8, 2);
ALTER TABLE "public"."products" ADD COLUMN "dimensions_cm" VARCHAR(50);
ALTER TABLE "public"."users_data" ADD COLUMN "last_password_change" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "public"."users_data" ADD COLUMN "mfa_enabled" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."audit_logs" ADD COLUMN "transaction_id" VARCHAR(100);
ALTER TABLE "public"."audit_logs" ADD COLUMN "error_code" INTEGER;
ALTER TABLE "public"."orders" ADD COLUMN "internal_notes" TEXT;
ALTER TABLE "public"."orders" ADD COLUMN "fulfillment_center" VARCHAR(100);
ALTER TABLE "public"."products" ADD COLUMN "supplier_contact" VARCHAR(255);
ALTER TABLE "public"."products" ADD COLUMN "min_stock_alert" INTEGER DEFAULT 5;
ALTER TABLE "public"."users_data" ADD COLUMN "temporary_password" VARCHAR(255);
ALTER TABLE "public"."users_data" ADD COLUMN "account_locked" BOOLEAN DEFAULT FALSE;
INSERT INTO "public"."audit_logs" ("table_name", "action_type", "changed_by", "details") VALUES ('schema', 'ALTER', 'migration_tool', 'Added column login_attempts');
INSERT INTO "public"."audit_logs" ("table_name", "action_type", "changed_by", "details") VALUES ('schema', 'ALTER', 'migration_tool', 'Added column weight_kg');
INSERT INTO "public"."audit_logs" ("table_name", "action_type", "changed_by", "details") VALUES ('schema', 'ALTER', 'migration_tool', 'Added column mfa_enabled');