DROP TABLE IF EXISTS "inventory_logs";
DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "categories";
DROP TABLE IF EXISTS "users";
DROP USER IF EXISTS "app_service_user";
DROP USER IF EXISTS "reporting_user";
CREATE USER "app_service_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "reporting_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "users" (
    "id" SERIAL PRIMARY KEY,
    "username" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "login_count" INTEGER DEFAULT 0,
    "last_login" TIMESTAMP,
    "preferences" JSON
);
CREATE TABLE "categories" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(100) NOT NULL,
    "description" TEXT,
    "parent_id" INTEGER,
    "slug" VARCHAR(100) NOT NULL
);
CREATE TABLE "products" (
    "id" SERIAL PRIMARY KEY,
    "category_id" INTEGER REFERENCES "categories"("id"),
    "sku" VARCHAR(50) UNIQUE NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "price" DECIMAL(12, 2) NOT NULL,
    "stock_quantity" INTEGER DEFAULT 0,
    "is_available" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "orders" (
    "id" SERIAL PRIMARY KEY,
    "user_id" INTEGER REFERENCES "users"("id"),
    "status" VARCHAR(50) NOT NULL,
    "total_amount" DECIMAL(12, 2) NOT NULL,
    "order_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "shipping_address" TEXT,
    "billing_address" TEXT,
    "payment_method" VARCHAR(50),
    "transaction_id" VARCHAR(255)
);
CREATE TABLE "order_items" (
    "id" SERIAL PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders"("id"),
    "product_id" INTEGER REFERENCES "products"("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" DECIMAL(12, 2) NOT NULL,
    "subtotal" DECIMAL(12, 2) NOT NULL
);
CREATE TABLE "inventory_logs" (
    "id" SERIAL PRIMARY KEY,
    "product_id" INTEGER REFERENCES "products"("id"),
    "change_amount" INTEGER NOT NULL,
    "reason" VARCHAR(255),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "changed_by" VARCHAR(100)
);
CREATE INDEX "idx_products_category" ON "products"("category_id");
CREATE INDEX "idx_orders_user" ON "orders"("user_id");
CREATE INDEX "idx_order_items_order" ON "order_items"("order_id");
GRANT SELECT, INSERT, UPDATE, DELETE ON "users" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "categories" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "products" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "orders" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "order_items" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "inventory_logs" TO "app_service_user";
GRANT SELECT ON "users" TO "reporting_user";
GRANT SELECT ON "categories" TO "reporting_user";
GRANT SELECT ON "products" TO "reporting_user";
GRANT SELECT ON "orders" TO "reporting_user";
GRANT SELECT ON "order_items" TO "reporting_user";
GRANT SELECT ON "inventory_logs" TO "reporting_user";
ALTER TABLE "users" ADD COLUMN "middle_name" VARCHAR(255);
ALTER TABLE "users" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "products" ADD COLUMN "weight" DECIMAL(10, 2);
ALTER TABLE "products" ADD COLUMN "dimensions" VARCHAR(50);
ALTER TABLE "orders" ADD COLUMN "tracking_number" VARCHAR(100);
ALTER TABLE "orders" ADD COLUMN "expected_delivery" TIMESTAMP;
ALTER TABLE "categories" ADD COLUMN "display_order" INTEGER DEFAULT 0;
ALTER TABLE "categories" ADD COLUMN "is_visible" BOOLEAN DEFAULT TRUE;
ALTER TABLE "inventory_logs" ADD COLUMN "warehouse_location" VARCHAR(100);
ALTER TABLE "inventory_logs" ADD COLUMN "batch_id" VARCHAR(100);
ALTER TABLE "order_items" ADD COLUMN "tax_amount" DECIMAL(12, 2) DEFAULT 0;
ALTER TABLE "order_items" ADD COLUMN "discount_amount" DECIMAL(12, 2) DEFAULT 0;
ALTER TABLE "users" ALTER COLUMN "username" SET NOT NULL;
ALTER TABLE "products" ALTER COLUMN "price" SET DEFAULT 0.00;
ALTER TABLE "orders" ALTER COLUMN "total_amount" SET DEFAULT 0.00;
ALTER TABLE "order_items" ALTER COLUMN "quantity" SET DEFAULT 1;
ALTER TABLE "products" ADD COLUMN "manufacturer" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "warranty_period" INTEGER;
ALTER TABLE "users" ADD COLUMN "country_code" CHAR(2);
ALTER TABLE "users" ADD COLUMN "language_pref" VARCHAR(10);
ALTER TABLE "orders" ADD COLUMN "currency_code" CHAR(3);
ALTER TABLE "orders" ADD COLUMN "notes" TEXT;
ALTER TABLE "categories" ADD COLUMN "meta_title" VARCHAR(255);
ALTER TABLE "categories" ADD COLUMN "meta_description" TEXT;
ALTER TABLE "inventory_logs" ADD COLUMN "is_adjustment" BOOLEAN DEFAULT FALSE;
ALTER TABLE "inventory_logs" ADD COLUMN "verified_by" VARCHAR(100);
ALTER TABLE "order_items" ADD COLUMN "item_note" TEXT;
ALTER TABLE "order_items" ADD COLUMN "return_reason" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "min_stock_level" INTEGER;
ALTER TABLE "products" ADD COLUMN "max_stock_level" INTEGER;
ALTER TABLE "users" ADD COLUMN "profile_image_url" TEXT;
ALTER TABLE "users" ADD COLUMN "last_password_reset" TIMESTAMP;
ALTER TABLE "orders" ADD COLUMN "shipping_method" VARCHAR(100);
ALTER TABLE "orders" ADD COLUMN "insurance_fee" DECIMAL(12, 2);
ALTER TABLE "categories" ADD COLUMN "icon_path" TEXT;
ALTER TABLE "categories" ADD COLUMN "color_code" VARCHAR(7);
ALTER TABLE "inventory_logs" ADD COLUMN "supplier_id" INTEGER;
ALTER TABLE "inventory_logs" ADD COLUMN "transaction_type" VARCHAR(50);
ALTER TABLE "order_items" ADD COLUMN "serial_number" VARCHAR(100);
ALTER TABLE "order_items" ADD COLUMN "warranty_status" VARCHAR(50);
ALTER TABLE "products" ADD COLUMN "is_featured" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "rating_average" DECIMAL(3, 2);
ALTER TABLE "users" ADD COLUMN "is_email_verified" BOOLEAN DEFAULT FALSE;
ALTER TABLE "users" ADD COLUMN "email_verification_token" VARCHAR(255);
ALTER TABLE "orders" ADD COLUMN "refund_status" VARCHAR(50);
ALTER TABLE "orders" ADD COLUMN "cancellation_reason" TEXT;
ALTER TABLE "categories" ADD COLUMN "seo_keywords" TEXT;
ALTER TABLE "categories" ADD COLUMN "canonical_url" TEXT;
ALTER TABLE "inventory_logs" ADD COLUMN "bin_location" VARCHAR(50);
ALTER TABLE "inventory_logs" ADD COLUMN "recorded_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "order_items" ADD COLUMN "is_gift" BOOLEAN DEFAULT FALSE;
ALTER TABLE "order_items" ADD COLUMN "gift_message" TEXT;
ALTER TABLE "products" ADD COLUMN "reorder_point" INTEGER;
ALTER TABLE "products" ADD COLUMN "lead_time_days" INTEGER;
ALTER TABLE "users" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "users" ADD COLUMN "gender" VARCHAR(20);
ALTER TABLE "orders" ADD COLUMN "gift_wrap" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "gift_wrap_price" DECIMAL(12, 2);
ALTER TABLE "categories" ADD COLUMN "template_id" VARCHAR(50);
ALTER TABLE "categories" ADD COLUMN "is_navigable" BOOLEAN DEFAULT TRUE;
ALTER TABLE "inventory_logs" ADD COLUMN "shelf_id" VARCHAR(50);
ALTER TABLE "inventory_logs" ADD COLUMN "pallet_id" VARCHAR(50);
ALTER TABLE "order_items" ADD COLUMN "shipment_id" INTEGER;
ALTER TABLE "order_items" ADD COLUMN "delivery_date" TIMESTAMP;
ALTER TABLE "products" ADD COLUMN "tags" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "attributes" JSON;