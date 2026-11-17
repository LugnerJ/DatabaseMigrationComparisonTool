DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "categories";
DROP TABLE IF EXISTS "inventory";
DROP ROLE IF EXISTS "app_user";
DROP ROLE IF EXISTS "report_user";

CREATE ROLE "app_user" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE "report_user" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE "categories" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE
);

CREATE TABLE "products" (
    "id" SERIAL PRIMARY KEY,
    "category_id" INTEGER REFERENCES "categories"("id"),
    "name" VARCHAR(255) NOT NULL,
    "sku" VARCHAR(100) UNIQUE NOT NULL,
    "price" NUMERIC(12, 2) DEFAULT 0.00,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "phone" VARCHAR(20),
    "registered_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "orders" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers"("id"),
    "order_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "total_amount" NUMERIC(15, 2) NOT NULL,
    "status" VARCHAR(50) DEFAULT 'pending',
    "notes" TEXT
);

CREATE TABLE "inventory" (
    "product_id" INTEGER PRIMARY KEY REFERENCES "products"("id"),
    "stock_level" INTEGER DEFAULT 0,
    "last_restocked" TIMESTAMP WITH TIME ZONE,
    "warehouse_location" VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE ON "categories" TO "app_user";
GRANT SELECT, INSERT, UPDATE ON "products" TO "app_user";
GRANT SELECT, INSERT, UPDATE ON "customers" TO "app_user";
GRANT SELECT, INSERT, UPDATE ON "orders" TO "app_user";
GRANT SELECT, INSERT, UPDATE ON "inventory" TO "app_user";

GRANT SELECT ON "categories" TO "report_user";
GRANT SELECT ON "products" TO "report_user";
GRANT SELECT ON "customers" TO "report_user";
GRANT SELECT ON "orders" TO "report_user";
GRANT SELECT ON "inventory" TO "report_user";

INSERT INTO "categories" ("name", "description") VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO "categories" ("name", "description") VALUES ('Books', 'Hardcover and softcover books');
INSERT INTO "products" ("category_id", "name", "sku", "price") VALUES (1, 'Laptop', 'LAP-001', 999.99);
INSERT INTO "products" ("category_id", "name", "sku", "price") VALUES (1, 'Mouse', 'MOU-002', 25.50);
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO "orders" ("customer_id", "total_amount") VALUES (1, 1025.49);
INSERT INTO "inventory" ("product_id", "stock_level") VALUES (1, 50);
INSERT INTO "inventory" ("product_id", "stock_level") VALUES (2, 200);

ALTER TABLE "customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "orders" ADD COLUMN "tracking_number" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "manufacturer" VARCHAR(255);
ALTER TABLE "categories" ADD COLUMN "slug" VARCHAR(255);
ALTER TABLE "inventory" ADD COLUMN "aisle_number" INTEGER;
ALTER TABLE "products" ADD COLUMN "warranty_months" INTEGER;
ALTER TABLE "orders" ADD COLUMN "payment_method" VARCHAR(50);
ALTER TABLE "customers" ADD COLUMN "birth_date" DATE;
ALTER TABLE "categories" ADD COLUMN "priority" INTEGER;
ALTER TABLE "products" ADD COLUMN "weight_grams" INTEGER;
ALTER TABLE "inventory" ADD COLUMN "min_stock_alert" INTEGER;
ALTER TABLE "orders" ADD COLUMN "is_gift" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "newsletter_subscribed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "categories" ADD COLUMN "meta_title" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "is_featured" BOOLEAN DEFAULT FALSE;
ALTER TABLE "inventory" ADD COLUMN "damaged_stock" INTEGER DEFAULT 0;
ALTER TABLE "orders" ADD COLUMN "tax_amount" NUMERIC(10, 2);
ALTER TABLE "customers" ADD COLUMN "address_line1" TEXT;
ALTER TABLE "categories" ADD COLUMN "parent_id" INTEGER;
ALTER TABLE "products" ADD COLUMN "dimensions" VARCHAR(100);
ALTER TABLE "inventory" ADD COLUMN "supplier_name" VARCHAR(255);
ALTER TABLE "orders" ADD COLUMN "currency" VARCHAR(3) DEFAULT 'USD';
ALTER TABLE "customers" ADD COLUMN "city" VARCHAR(100);
ALTER TABLE "categories" ADD COLUMN "image_url" VARCHAR(500);
ALTER TABLE "products" ADD COLUMN "is_available" BOOLEAN DEFAULT TRUE;
ALTER TABLE "inventory" ADD COLUMN "reorder_point" INTEGER;
ALTER TABLE "orders" ADD COLUMN "shipping_cost" NUMERIC(10, 2);
ALTER TABLE "customers" ADD COLUMN "zip_code" VARCHAR(20);
ALTER TABLE "categories" ADD COLUMN "display_order" INTEGER;
ALTER TABLE "products" ADD COLUMN "material" VARCHAR(100);
ALTER TABLE "inventory" ADD COLUMN "batch_number" VARCHAR(50);
ALTER TABLE "orders" ADD COLUMN "discount_applied" NUMERIC(10, 2);
ALTER TABLE "customers" ADD COLUMN "country" VARCHAR(100);
ALTER TABLE "categories" ADD COLUMN "seo_keywords" TEXT;
ALTER TABLE "products" ADD COLUMN "color" VARCHAR(50);
ALTER TABLE "inventory" ADD COLUMN "bin_location" VARCHAR(20);
ALTER TABLE "orders" ADD COLUMN "cancellation_reason" TEXT;
ALTER TABLE "customers" ADD COLUMN "last_login" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "categories" ADD COLUMN "admin_notes" TEXT;
ALTER TABLE "products" ADD COLUMN "voltage" VARCHAR(20);
ALTER TABLE "inventory" ADD COLUMN "audit_date" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "orders" ADD COLUMN "completed_at" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "customers" ADD COLUMN "profile_image_url" VARCHAR(500);
ALTER TABLE "categories" ADD COLUMN "is_hidden" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "energy_rating" VARCHAR(10);
ALTER TABLE "inventory" ADD COLUMN "expiry_date" DATE;
ALTER TABLE "orders" ADD COLUMN "is_cancelled" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "preferred_language" VARCHAR(10);
ALTER TABLE "categories" ADD COLUMN "template_id" INTEGER;
ALTER TABLE "products" ADD COLUMN "release_date" DATE;
ALTER TABLE "inventory" ADD COLUMN "storage_temperature" VARCHAR(20);
ALTER TABLE "orders" ADD COLUMN "dispatch_date" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "customers" ADD COLUMN "is_vip" BOOLEAN DEFAULT FALSE;
ALTER TABLE "categories" ADD COLUMN "view_count" BIGINT DEFAULT 0;
ALTER TABLE "products" ADD COLUMN "is_discontinued" BOOLEAN DEFAULT FALSE;
ALTER TABLE "inventory" ADD COLUMN "notes" TEXT;
ALTER TABLE "orders" ADD COLUMN "invoice_id" VARCHAR(100)