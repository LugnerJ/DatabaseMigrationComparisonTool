DROP TABLE IF EXISTS "inventory_logs";
DROP TABLE IF EXISTS "product_details";
DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "categories";
DROP TABLE IF EXISTS "suppliers";
DROP USER IF EXISTS "db_admin_user";
DROP USER IF EXISTS "db_read_only_user";

CREATE USER "db_admin_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "db_read_only_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE "suppliers" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "contact_email" VARCHAR(255),
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "categories" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(100) NOT NULL,
    "description" TEXT
);

CREATE TABLE "customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "phone" VARCHAR(20),
    "registered_date" DATE DEFAULT CURRENT_DATE
);

CREATE TABLE "orders" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers"("id"),
    "order_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "total_amount" NUMERIC(12, 2) DEFAULT 0.00,
    "status" VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE "product_details" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "supplier_id" INTEGER REFERENCES "suppliers"("id"),
    "category_id" INTEGER REFERENCES "categories"("id"),
    "price" NUMERIC(12, 2) NOT NULL,
    "sku" VARCHAR(50) UNIQUE NOT NULL,
    "active" BOOLEAN DEFAULT TRUE
);

CREATE TABLE "order_items" (
    "id" SERIAL PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders"("id"),
    "product_id" INTEGER REFERENCES "product_details"("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" NUMERIC(12, 2) NOT NULL
);

CREATE TABLE "inventory_logs" (
    "id" SERIAL PRIMARY KEY,
    "product_id" INTEGER REFERENCES "product_details"("id"),
    "change_amount" INTEGER NOT NULL,
    "log_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "reason" TEXT
);

ALTER TABLE "customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "orders" ADD COLUMN "shipping_address" TEXT;
ALTER TABLE "suppliers" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;

INSERT INTO "categories" ("name", "description") VALUES ('Electronics', 'Devices and gadgets'), ('Home Appliances', 'Kitchen and living'), ('Books', 'Educational and entertainment');
INSERT INTO "suppliers" ("name", "contact_email") VALUES ('TechCorp', 'sales@techcorp.com'), ('HomeGoods Inc', 'info@homegoods.com');
INSERT INTO "product_details" ("name", "supplier_id", "category_id", "price", "sku") VALUES ('Laptop X1', 1, 1, 1200.00, 'LTX1-001'), ('Coffee Maker', 2, 2, 85.50, 'CM-99');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO "db_read_only_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO "db_admin_user";
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO "db_admin_user";

ALTER TABLE "order_items" ADD COLUMN "tax_amount" NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE "product_details" ADD COLUMN "weight_kg" NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE "customers" ADD COLUMN "last_login" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "suppliers" ADD COLUMN "rating" INTEGER DEFAULT 5;
ALTER TABLE "orders" ADD COLUMN "tracking_number" VARCHAR(100);
ALTER TABLE "inventory_logs" ADD COLUMN "processed_by" VARCHAR(100);
ALTER TABLE "categories" ADD COLUMN "parent_id" INTEGER;
ALTER TABLE "product_details" ADD COLUMN "warehouse_location" VARCHAR(50);
ALTER TABLE "customers" ADD COLUMN "newsletter_subscribed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "payment_method" VARCHAR(50);
ALTER TABLE "suppliers" ADD COLUMN "website" VARCHAR(255);
ALTER TABLE "product_details" ADD COLUMN "warranty_months" INTEGER DEFAULT 12;
ALTER TABLE "order_items" ADD COLUMN "discount_applied" NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE "inventory_logs" ADD COLUMN "batch_number" VARCHAR(50);
ALTER TABLE "categories" ADD COLUMN "slug" VARCHAR(100);
ALTER TABLE "customers" ADD COLUMN "notes" TEXT;
ALTER TABLE "orders" ADD COLUMN "notes" TEXT;
ALTER TABLE "suppliers" ADD COLUMN "headquarters" TEXT;
ALTER TABLE "product_details" ADD COLUMN "min_stock_level" INTEGER DEFAULT 5;
ALTER TABLE "inventory_logs" ADD COLUMN "manager_approved" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "tax_id" VARCHAR(50);
ALTER TABLE "orders" ADD COLUMN "discount_code" VARCHAR(20);
ALTER TABLE "suppliers" ADD COLUMN "contract_end_date" DATE;
ALTER TABLE "product_details" ADD COLUMN "manufacture_date" DATE;
ALTER TABLE "inventory_logs" ADD COLUMN "stock_before" INTEGER;
ALTER TABLE "inventory_logs" ADD COLUMN "stock_after" INTEGER;
ALTER TABLE "categories" ADD COLUMN "icon_path" VARCHAR(255);
ALTER TABLE "customers" ADD COLUMN "membership_level" VARCHAR(20);
ALTER TABLE "orders" ADD COLUMN "estimated_delivery" DATE;
ALTER TABLE "suppliers" ADD COLUMN "account_manager" VARCHAR(100);
ALTER TABLE "product_details" ADD COLUMN "is_discontinued" BOOLEAN DEFAULT FALSE;
ALTER TABLE "inventory_logs" ADD COLUMN "audit_id" VARCHAR(50);
ALTER TABLE "categories" ADD COLUMN "priority" INTEGER DEFAULT 0;
ALTER TABLE "customers" ADD COLUMN "referral_source" VARCHAR(100);
ALTER TABLE "orders" ADD COLUMN "gift_wrap" BOOLEAN DEFAULT FALSE;
ALTER TABLE "suppliers" ADD COLUMN "tax_registration" VARCHAR(50);
ALTER TABLE "product_details" ADD COLUMN "dimensions" VARCHAR(50);
ALTER TABLE "inventory_logs" ADD COLUMN "terminal_id" VARCHAR(50);
ALTER TABLE "categories" ADD COLUMN "created_by" VARCHAR(50);
ALTER TABLE "customers" ADD COLUMN "preferred_language" VARCHAR(10);
ALTER TABLE "orders" ADD COLUMN "refund_id" VARCHAR(50);
ALTER TABLE "suppliers" ADD COLUMN "delivery_lead_days" INTEGER DEFAULT 1;
ALTER TABLE "product_details" ADD COLUMN "color" VARCHAR(30);
ALTER TABLE "inventory_logs" ADD COLUMN "source_system" VARCHAR(50);
ALTER TABLE "categories" ADD COLUMN "is_internal" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "profile_image_url" VARCHAR(500);
ALTER TABLE "orders" ADD COLUMN "is_processed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "suppliers" ADD COLUMN "credit_limit" NUMERIC(15, 2);
ALTER TABLE "product_details" ADD COLUMN "material" VARCHAR(100);
ALTER TABLE "inventory_logs" ADD COLUMN "sync_status" VARCHAR(20);
ALTER TABLE "categories" ADD COLUMN "keywords" TEXT;
ALTER TABLE "customers" ADD COLUMN "marketing_consent" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "currency" VARCHAR(5) DEFAULT 'USD';
ALTER TABLE "suppliers" ADD COLUMN "fax_number" VARCHAR(20);
ALTER TABLE "product_details" ADD COLUMN "is_hazmat" BOOLEAN DEFAULT FALSE;
ALTER TABLE "inventory_logs" ADD COLUMN "error_log" TEXT;
ALTER TABLE "categories" ADD COLUMN "image_path" VARCHAR(255);
ALTER TABLE "customers" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "orders" ADD COLUMN "invoice_path" VARCHAR(255);
ALTER TABLE "suppliers" ADD COLUMN "payment_terms" VARCHAR(100);
ALTER TABLE "product_details" ADD COLUMN "energy_rating" VARCHAR(10);
ALTER TABLE "inventory_logs" ADD COLUMN "priority_level" INTEGER DEFAULT 1;