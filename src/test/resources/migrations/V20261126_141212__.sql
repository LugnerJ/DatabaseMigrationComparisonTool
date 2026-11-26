DROP TABLE IF EXISTS "inventory_logs";
DROP TABLE IF EXISTS "product_orders";
DROP TABLE IF EXISTS "product_inventory";
DROP TABLE IF EXISTS "customer_profiles";
DROP TABLE IF EXISTS "auth_users";
DROP ROLE IF EXISTS "service_admin";
DROP ROLE IF EXISTS "app_reader";

CREATE ROLE "service_admin" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE "app_reader" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE "auth_users" (
    "id" SERIAL PRIMARY KEY,
    "username" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "is_active" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "last_login" TIMESTAMP WITH TIME ZONE,
    "login_count" INTEGER DEFAULT 0,
    "session_token" VARCHAR(512),
    "mfa_enabled" BOOLEAN DEFAULT FALSE,
    "failed_attempts" INTEGER DEFAULT 0,
    "temp_lock" BOOLEAN DEFAULT FALSE
);

CREATE TABLE "customer_profiles" (
    "profile_id" SERIAL PRIMARY KEY,
    "user_id" INTEGER NOT NULL,
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "date_of_birth" DATE,
    "phone_number" VARCHAR(50),
    "address_line1" VARCHAR(255),
    "address_line2" VARCHAR(255),
    "city" VARCHAR(100),
    "postal_code" VARCHAR(20),
    "country" VARCHAR(100),
    "bio" TEXT,
    "profile_image_url" VARCHAR(500),
    "verified_member" BOOLEAN DEFAULT FALSE,
    "membership_tier" VARCHAR(50) DEFAULT 'bronze'
);

CREATE TABLE "product_inventory" (
    "product_id" SERIAL PRIMARY KEY,
    "sku" VARCHAR(100) UNIQUE NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "base_price" DECIMAL(12, 2),
    "stock_quantity" INTEGER DEFAULT 0,
    "warehouse_location" VARCHAR(100),
    "supplier_id" INTEGER,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_discontinued" BOOLEAN DEFAULT FALSE,
    "weight_grams" DECIMAL(10, 2),
    "dimensions" VARCHAR(100),
    "category_code" VARCHAR(50),
    "tags" TEXT[]
);

CREATE TABLE "product_orders" (
    "order_id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER NOT NULL,
    "product_id" INTEGER NOT NULL,
    "order_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "quantity" INTEGER NOT NULL,
    "total_price" DECIMAL(15, 2),
    "payment_status" VARCHAR(50),
    "shipping_address" TEXT,
    "tracking_number" VARCHAR(255),
    "status" VARCHAR(50),
    "notes" TEXT,
    "discount_code" VARCHAR(50),
    "applied_tax" DECIMAL(10, 2),
    "refunded_amount" DECIMAL(15, 2) DEFAULT 0,
    "is_cancelled" BOOLEAN DEFAULT FALSE
);

CREATE TABLE "inventory_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "product_id" INTEGER NOT NULL,
    "admin_id" INTEGER NOT NULL,
    "action" VARCHAR(100),
    "previous_quantity" INTEGER,
    "new_quantity" INTEGER,
    "reason" TEXT,
    "timestamp" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "ip_address" VARCHAR(45),
    "user_agent" TEXT,
    "session_id" VARCHAR(255),
    "system_alert" BOOLEAN DEFAULT FALSE,
    "is_audited" BOOLEAN DEFAULT FALSE
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO "app_reader";
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO "service_admin";

ALTER TABLE "customer_profiles" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "customer_profiles" ADD COLUMN "preferred_language" VARCHAR(10) DEFAULT 'en';
ALTER TABLE "customer_profiles" ADD COLUMN "marketing_opt_in" BOOLEAN DEFAULT FALSE;
ALTER TABLE "product_inventory" ADD COLUMN "is_serialized" BOOLEAN DEFAULT FALSE;
ALTER TABLE "product_inventory" ADD COLUMN "reorder_level" INTEGER DEFAULT 10;
ALTER TABLE "product_orders" ADD COLUMN "estimated_delivery" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "product_orders" ADD COLUMN "is_gift" BOOLEAN DEFAULT FALSE;
ALTER TABLE "auth_users" ADD COLUMN "password_hash" VARCHAR(512);
ALTER TABLE "auth_users" ADD COLUMN "recovery_email" VARCHAR(255);
ALTER TABLE "inventory_logs" ADD COLUMN "reference_order_id" INTEGER;

INSERT INTO "auth_users" ("username", "email", "password_hash") VALUES ('admin_root', 'admin@local.host', 'placeholder_hash');
INSERT INTO "product_inventory" ("sku", "name", "base_price", "stock_quantity") VALUES ('SKU-001', 'Default Product', 99.99, 100);
INSERT INTO "customer_profiles" ("user_id", "first_name", "last_name") VALUES (1, 'System', 'Admin');

UPDATE "product_inventory" SET "description" = 'High quality industrial product' WHERE "sku" = 'SKU-001';
UPDATE "customer_profiles" SET "membership_tier" = 'platinum' WHERE "user_id" = 1;
UPDATE "auth_users" SET "is_active" = TRUE WHERE "username" = 'admin_root';

ALTER TABLE "customer_profiles" ALTER COLUMN "first_name" SET DEFAULT 'Unknown';
ALTER TABLE "customer_profiles" ALTER COLUMN "last_name" SET DEFAULT 'User';
ALTER TABLE "product_inventory" ALTER COLUMN "base_price" SET DEFAULT 0.00;
ALTER TABLE "product_orders" ALTER COLUMN "status" SET DEFAULT 'pending';
ALTER TABLE "inventory_logs" ALTER COLUMN "timestamp" SET DEFAULT CURRENT_TIMESTAMP;

-- End of migration script --