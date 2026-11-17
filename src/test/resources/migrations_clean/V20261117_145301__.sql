DROP TABLE IF EXISTS "inventory_logs";
DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "users";
DROP ROLE IF EXISTS "app_service_user";
CREATE ROLE "app_service_user" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "users" (
    "id" SERIAL PRIMARY KEY,
    "username" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "last_login" TIMESTAMP,
    "login_count" INTEGER DEFAULT 0,
    "failed_attempts" INTEGER DEFAULT 0,
    "password_hash" VARCHAR(512),
    "user_role" VARCHAR(50) DEFAULT 'customer',
    "preferences" TEXT
);
CREATE TABLE "products" (
    "id" SERIAL PRIMARY KEY,
    "sku" VARCHAR(100) UNIQUE NOT NULL,
    "name" VARCHAR(500) NOT NULL,
    "description" TEXT,
    "base_price" NUMERIC(12, 2) NOT NULL,
    "tax_rate" NUMERIC(5, 4) DEFAULT 0.0500,
    "stock_quantity" INTEGER DEFAULT 0,
    "supplier_id" INTEGER,
    "warehouse_location" VARCHAR(100),
    "is_discontinued" BOOLEAN DEFAULT FALSE,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "orders" (
    "id" SERIAL PRIMARY KEY,
    "user_id" INTEGER NOT NULL REFERENCES "users" ("id"),
    "order_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "total_amount" NUMERIC(15, 2) DEFAULT 0.00,
    "status" VARCHAR(50) DEFAULT 'pending',
    "shipping_address" TEXT,
    "billing_address" TEXT,
    "tracking_number" VARCHAR(255),
    "payment_method" VARCHAR(100),
    "discount_code" VARCHAR(50),
    "notes" TEXT
);
CREATE TABLE "order_items" (
    "id" SERIAL PRIMARY KEY,
    "order_id" INTEGER NOT NULL REFERENCES "orders" ("id"),
    "product_id" INTEGER NOT NULL REFERENCES "products" ("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" NUMERIC(12, 2) NOT NULL,
    "line_total" NUMERIC(15, 2) GENERATED ALWAYS AS ("quantity" * "unit_price") STORED
);
CREATE TABLE "inventory_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "product_id" INTEGER NOT NULL REFERENCES "products" ("id"),
    "change_amount" INTEGER NOT NULL,
    "reason" VARCHAR(255),
    "recorded_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "operator_id" INTEGER REFERENCES "users" ("id")
);
GRANT SELECT, INSERT, UPDATE ON "users" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE ON "products" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE ON "orders" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE ON "order_items" TO "app_service_user";
GRANT SELECT, INSERT ON "inventory_logs" TO "app_service_user";
INSERT INTO "users" ("username", "email", "preferences") VALUES ('admin_root', 'admin@internal.local', '{"theme": "dark", "notifications": true}');
INSERT INTO "products" ("sku", "name", "base_price") VALUES ('PROD-001', 'Widget A', 19.99);
INSERT INTO "products" ("sku", "name", "base_price") VALUES ('PROD-002', 'Gadget B', 49.50);
INSERT INTO "products" ("sku", "name", "base_price") VALUES ('PROD-003', 'Tool C', 125.00);
INSERT INTO "orders" ("user_id", "total_amount", "status") VALUES (1, 19.99, 'completed');
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "unit_price") VALUES (1, 1, 1, 19.99);
ALTER TABLE "users" ADD COLUMN "phone_number" VARCHAR(30);
ALTER TABLE "users" ADD COLUMN "email_verified" BOOLEAN DEFAULT FALSE;
ALTER TABLE "users" ADD COLUMN "security_question" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "manufacturer_contact" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "category_code" VARCHAR(50);
ALTER TABLE "orders" ADD COLUMN "is_gift" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "delivery_estimate" DATE;
ALTER TABLE "inventory_logs" ADD COLUMN "transaction_id" UUID;
ALTER TABLE "users" RENAME COLUMN "preferences" TO "user_settings";
ALTER TABLE "products" RENAME COLUMN "sku" TO "product_sku";
ALTER TABLE "orders" RENAME COLUMN "notes" TO "internal_notes";
INSERT INTO "inventory_logs" ("product_id", "change_amount", "reason") VALUES (1, 10, 'Initial Stock');
INSERT INTO "inventory_logs" ("product_id", "change_amount", "reason") VALUES (2, 5, 'Initial Stock');
INSERT INTO "inventory_logs" ("product_id", "change_amount", "reason") VALUES (3, 2, 'Initial Stock');
UPDATE "products" SET "stock_quantity" = 10 WHERE "product_sku" = 'PROD-001';
UPDATE "products" SET "stock_quantity" = 5 WHERE "product_sku" = 'PROD-002';
UPDATE "products" SET "stock_quantity" = 2 WHERE "product_sku" = 'PROD-003';
ALTER TABLE "users" ALTER COLUMN "username" SET NOT NULL;
ALTER TABLE "products" ALTER COLUMN "base_price" SET DEFAULT 0.00;
ALTER TABLE "orders" ALTER COLUMN "status" SET DEFAULT 'new';
ALTER TABLE "order_items" ALTER COLUMN "quantity" SET DEFAULT 1;
ALTER TABLE "inventory_logs" ALTER COLUMN "recorded_at" SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "users" ALTER COLUMN "is_active" SET DEFAULT TRUE;
ALTER TABLE "products" ALTER COLUMN "is_discontinued" SET DEFAULT FALSE;
ALTER TABLE "orders" ALTER COLUMN "is_gift" SET DEFAULT FALSE;
ALTER TABLE "users" ADD COLUMN "last_password_change" TIMESTAMP;
ALTER TABLE "products" ADD COLUMN "weight_grams" INTEGER;
ALTER TABLE "orders" ADD COLUMN "tax_total" NUMERIC(10, 2);
ALTER TABLE "inventory_logs" ADD COLUMN "batch_number" VARCHAR(100);
ALTER TABLE "users" ADD COLUMN "account_locked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "warranty_period_months" INTEGER;
ALTER TABLE "orders" ADD COLUMN "currency" VARCHAR(3) DEFAULT 'USD';
ALTER TABLE "inventory_logs" ADD COLUMN "warehouse_zone" VARCHAR(10);
ALTER TABLE "users" ADD COLUMN "preferred_language" VARCHAR(5) DEFAULT 'en';
ALTER TABLE "products" ADD COLUMN "image_url" TEXT;
ALTER TABLE "orders" ADD COLUMN "fulfillment_center" VARCHAR(100);
ALTER TABLE "inventory_logs" ADD COLUMN "aisle_number" INTEGER;
ALTER TABLE "users" ADD COLUMN "marketing_opt_in" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "reorder_point" INTEGER DEFAULT 10;
ALTER TABLE "orders" ADD COLUMN "customer_ip_address" VARCHAR(45);
ALTER TABLE "inventory_logs" ADD COLUMN "shelf_number" INTEGER;
ALTER TABLE "users" ADD COLUMN "profile_image_path" TEXT;
ALTER TABLE "products" ADD COLUMN "rating" NUMERIC(3, 2);
ALTER TABLE "orders" ADD COLUMN "promotion_id" INTEGER;
ALTER TABLE "inventory_logs" ADD COLUMN "bin_number" INTEGER;
ALTER TABLE "users" ADD COLUMN "last_failed_login" TIMESTAMP;
ALTER TABLE "products" ADD COLUMN "manufacturer_name" VARCHAR(255);
ALTER TABLE "orders" ADD COLUMN "refund_amount" NUMERIC(12, 2);
ALTER TABLE "inventory_logs" ADD COLUMN "cycle_count_id" INTEGER;
ALTER TABLE "users" ADD COLUMN "registration_source" VARCHAR(50);
ALTER TABLE "products" ADD COLUMN "dimension_h" NUMERIC(8, 2);
ALTER TABLE "orders" ADD COLUMN "gift_message" TEXT;
ALTER TABLE "inventory_logs" ADD COLUMN "damage_code" VARCHAR(20);
ALTER TABLE "users" ADD COLUMN "otp_secret" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "dimension_w" NUMERIC(8, 2);
ALTER TABLE "orders" ADD COLUMN "is_priority_shipping" BOOLEAN DEFAULT FALSE;
ALTER TABLE "inventory_logs" ADD COLUMN "verified_by" INTEGER;
ALTER TABLE "users" ADD COLUMN "temp_password" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "dimension_l" NUMERIC(8, 2);
ALTER TABLE "orders" ADD COLUMN "requested_delivery_date" DATE;
ALTER TABLE "inventory_logs" ADD COLUMN "audit_flag" BOOLEAN DEFAULT FALSE;
ALTER TABLE "users" ADD COLUMN "deactivation_reason" TEXT;
ALTER TABLE "products" ADD COLUMN "material_type" VARCHAR(100);
ALTER TABLE "orders" ADD COLUMN "was_manual_override" BOOLEAN DEFAULT FALSE;
ALTER TABLE "inventory_logs" ADD COLUMN "storage_temp" NUMERIC(5, 2);
ALTER TABLE "users" ADD COLUMN "secondary_email" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "assembly_required" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "processing_station" VARCHAR(50);
ALTER TABLE "inventory_logs" ADD COLUMN "humidity_level" NUMERIC(5, 2);
ALTER TABLE "users" ADD COLUMN "user_metadata" TEXT;
ALTER TABLE "products" ADD COLUMN "color" VARCHAR(50);
ALTER TABLE "orders" ADD COLUMN "internal_reference_id" VARCHAR(100);
ALTER TABLE "inventory_logs" ADD COLUMN "shift_code" VARCHAR(10);
ALTER TABLE "users" ADD COLUMN "is_staff" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "size" VARCHAR(20);
ALTER TABLE "orders" ADD COLUMN "shipment_priority" INTEGER DEFAULT 1;
ALTER TABLE "inventory_logs" ADD COLUMN "sensor_id" VARCHAR(50)