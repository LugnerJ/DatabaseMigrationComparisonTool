DROP TABLE IF EXISTS "audit_logs";
DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "categories";
DROP USER IF EXISTS "web_app_user";
DROP USER IF EXISTS "reporting_user";
CREATE USER "web_app_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "reporting_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "categories" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE
);
CREATE TABLE "customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "phone" VARCHAR(20),
    "registered_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "loyalty_points" INTEGER DEFAULT 0
);
CREATE TABLE "products" (
    "id" SERIAL PRIMARY KEY,
    "category_id" INTEGER REFERENCES "categories"("id"),
    "sku" VARCHAR(50) UNIQUE NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "price" NUMERIC(12, 2) NOT NULL,
    "stock_quantity" INTEGER DEFAULT 0,
    "last_updated" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "orders" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers"("id"),
    "order_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "status" VARCHAR(50) DEFAULT 'pending',
    "total_amount" NUMERIC(12, 2) DEFAULT 0.00,
    "shipping_address" TEXT
);
CREATE TABLE "order_items" (
    "id" SERIAL PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders"("id"),
    "product_id" INTEGER REFERENCES "products"("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" NUMERIC(12, 2) NOT NULL,
    "subtotal" NUMERIC(12, 2)
);
CREATE TABLE "audit_logs" (
    "id" SERIAL PRIMARY KEY,
    "action_type" VARCHAR(50),
    "table_name" VARCHAR(100),
    "record_id" INTEGER,
    "performed_by" VARCHAR(100),
    "executed_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON "categories" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE ON "customers" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE ON "products" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE ON "orders" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE ON "order_items" TO "web_app_user";
GRANT INSERT ON "audit_logs" TO "web_app_user";
GRANT SELECT ON "categories" TO "reporting_user";
GRANT SELECT ON "customers" TO "reporting_user";
GRANT SELECT ON "products" TO "reporting_user";
GRANT SELECT ON "orders" TO "reporting_user";
GRANT SELECT ON "order_items" TO "reporting_user";
ALTER TABLE "products" ADD COLUMN "discount_percentage" INTEGER DEFAULT 0;
ALTER TABLE "orders" ADD COLUMN "tax_amount" NUMERIC(12, 2) DEFAULT 0.00;
ALTER TABLE "customers" ADD COLUMN "last_login" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "categories" ADD COLUMN "display_order" INTEGER DEFAULT 0;
ALTER TABLE "order_items" ADD COLUMN "returned_quantity" INTEGER DEFAULT 0;
ALTER TABLE "audit_logs" ADD COLUMN "client_ip" VARCHAR(45);
ALTER TABLE "products" ADD COLUMN "manufacturer" VARCHAR(255);
ALTER TABLE "orders" ADD COLUMN "payment_method" VARCHAR(50);
ALTER TABLE "customers" ADD COLUMN "is_verified" BOOLEAN DEFAULT FALSE;
ALTER TABLE "categories" ADD COLUMN "parent_id" INTEGER;
ALTER TABLE "products" ADD COLUMN "weight_grams" INTEGER;
ALTER TABLE "orders" ADD COLUMN "tracking_number" VARCHAR(100);
ALTER TABLE "customers" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "categories" ADD COLUMN "slug" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "is_discontinued" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "notes" TEXT;
ALTER TABLE "order_items" ADD COLUMN "notes" TEXT;
ALTER TABLE "audit_logs" ADD COLUMN "browser_info" TEXT;
ALTER TABLE "products" ADD COLUMN "min_stock_level" INTEGER DEFAULT 10;
ALTER TABLE "orders" ADD COLUMN "discount_code" VARCHAR(20);
ALTER TABLE "customers" ADD COLUMN "preferred_language" VARCHAR(10);
ALTER TABLE "categories" ADD COLUMN "image_url" VARCHAR(500);
ALTER TABLE "products" ADD COLUMN "warranty_months" INTEGER;
ALTER TABLE "orders" ADD COLUMN "is_gift" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "subscription_active" BOOLEAN DEFAULT FALSE;
ALTER TABLE "categories" ADD COLUMN "meta_title" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "energy_rating" VARCHAR(10);
ALTER TABLE "orders" ADD COLUMN "currency" VARCHAR(3) DEFAULT 'USD';
ALTER TABLE "order_items" ADD COLUMN "is_bonus" BOOLEAN DEFAULT FALSE;
ALTER TABLE "audit_logs" ADD COLUMN "affected_rows" INTEGER DEFAULT 1;
ALTER TABLE "products" ADD COLUMN "origin_country" VARCHAR(100);
ALTER TABLE "orders" ADD COLUMN "shipping_method" VARCHAR(100);
ALTER TABLE "customers" ADD COLUMN "loyalty_level" VARCHAR(20) DEFAULT 'bronze';
ALTER TABLE "categories" ADD COLUMN "meta_description" VARCHAR(500);
ALTER TABLE "products" ADD COLUMN "base_cost" NUMERIC(12, 2);
ALTER TABLE "orders" ADD COLUMN "estimated_delivery" DATE;
ALTER TABLE "order_items" ADD COLUMN "batch_number" VARCHAR(50);
ALTER TABLE "audit_logs" ADD COLUMN "session_id" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "supplier_contact" VARCHAR(255);
ALTER TABLE "orders" ADD COLUMN "cancellation_reason" TEXT;
ALTER TABLE "customers" ADD COLUMN "address_line1" VARCHAR(255);
ALTER TABLE "categories" ADD COLUMN "keywords" TEXT;
ALTER TABLE "products" ADD COLUMN "material" VARCHAR(100);
ALTER TABLE "orders" ADD COLUMN "tax_rate_applied" NUMERIC(5, 2);
ALTER TABLE "order_items" ADD COLUMN "tax_amount" NUMERIC(12, 2);
ALTER TABLE "audit_logs" ADD COLUMN "app_version" VARCHAR(20);
ALTER TABLE "products" ADD COLUMN "storage_temperature" VARCHAR(20);
ALTER TABLE "orders" ADD COLUMN "fulfilled_at" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "customers" ADD COLUMN "address_line2" VARCHAR(255);
ALTER TABLE "categories" ADD COLUMN "icon_path" VARCHAR(500);
ALTER TABLE "products" ADD COLUMN "hazard_class" VARCHAR(50);
ALTER TABLE "orders" ADD COLUMN "currency_rate" NUMERIC(10, 6);
ALTER TABLE "order_items" ADD COLUMN "discount_amount" NUMERIC(12, 2);
ALTER TABLE "audit_logs" ADD COLUMN "request_id" UUID;
ALTER TABLE "products" ADD COLUMN "recycle_code" INTEGER;
ALTER TABLE "orders" ADD COLUMN "insurance_cost" NUMERIC(12, 2);
ALTER TABLE "customers" ADD COLUMN "city" VARCHAR(100);
ALTER TABLE "categories" ADD COLUMN "external_id" VARCHAR(100);
ALTER TABLE "products" ADD COLUMN "assembly_required" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "signature_required" BOOLEAN DEFAULT FALSE;
ALTER TABLE "order_items" ADD COLUMN "warranty_status" VARCHAR(50);
ALTER TABLE "audit_logs" ADD COLUMN "user_agent" TEXT;
ALTER TABLE "products" ADD COLUMN "color" VARCHAR(50);
ALTER TABLE "orders" ADD COLUMN "handling_fee" NUMERIC(12, 2);
ALTER TABLE "customers" ADD COLUMN "postal_code" VARCHAR(20);
ALTER TABLE "categories" ADD COLUMN "is_featured" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "size_variant" VARCHAR(20);
ALTER TABLE "orders" ADD COLUMN "package_weight" NUMERIC(10, 2);
ALTER TABLE "order_items" ADD COLUMN "is_refurbished" BOOLEAN DEFAULT FALSE;
ALTER TABLE "audit_logs" ADD COLUMN "latency_ms" INTEGER;
ALTER TABLE "products" ADD COLUMN "fragile" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "promotion_id" INTEGER;
ALTER TABLE "customers" ADD COLUMN "country_code" VARCHAR(5);
ALTER TABLE "categories" ADD COLUMN "depth_level" INTEGER DEFAULT 0;
ALTER TABLE "products" ADD COLUMN "is_bestseller" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "priority_code" VARCHAR(10);
ALTER TABLE "order_items" ADD COLUMN "priority_level" INTEGER DEFAULT 1;
ALTER TABLE "audit_logs" ADD COLUMN "debug_info" TEXT;
ALTER TABLE "products" ADD COLUMN "tax_category" VARCHAR(50);
ALTER TABLE "orders" ADD COLUMN "last_modified_by" VARCHAR(100);
ALTER TABLE "customers" ADD COLUMN "tax_id" VARCHAR(50);
ALTER TABLE "categories" ADD COLUMN "sort_weight" INTEGER DEFAULT 0;
ALTER TABLE "products" ADD COLUMN "brand_id" INTEGER;
ALTER TABLE "orders" ADD COLUMN "delivery_window_start" TIME;
ALTER TABLE "order_items" ADD COLUMN "return_reason" TEXT;
ALTER TABLE "audit_logs" ADD COLUMN "server_node" VARCHAR(50);
ALTER TABLE "products" ADD COLUMN "is_kit" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "delivery_window_end" TIME;
ALTER TABLE "customers" ADD COLUMN "company_name" VARCHAR(255);
ALTER TABLE "categories" ADD COLUMN "is_visible" BOOLEAN DEFAULT TRUE;
ALTER TABLE "products" ADD COLUMN "reorder_point" INTEGER DEFAULT 5;
ALTER TABLE "orders" ADD COLUMN "is_recurring" BOOLEAN DEFAULT FALSE;
ALTER TABLE "order_items" ADD COLUMN "is_gift_wrapped" BOOLEAN DEFAULT FALSE;
ALTER TABLE "audit_logs" ADD COLUMN "is_successful" BOOLEAN DEFAULT TRUE;
ALTER TABLE "products" ADD COLUMN "has_battery" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "is_partial" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "account_manager_id" INTEGER;
ALTER TABLE "categories" ADD COLUMN "color_code" VARCHAR(7);
ALTER TABLE "products" ADD COLUMN "is_digital" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "return_policy_id" INTEGER;
ALTER TABLE "order_items" ADD COLUMN "warehouse_location" VARCHAR(50)