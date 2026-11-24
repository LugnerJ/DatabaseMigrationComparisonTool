DROP TABLE IF EXISTS "inventory_logs";
DROP TABLE IF EXISTS "product_details";
DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "categories";
DROP USER IF EXISTS "app_service_user";

CREATE TABLE "categories" (
    "id" INTEGER PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "created_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "description" TEXT
);

CREATE TABLE "customers" (
    "id" INTEGER PRIMARY KEY,
    "username" VARCHAR(100) UNIQUE NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "account_balance" NUMERIC(15, 2) DEFAULT 0.00,
    "registered_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "last_login" TIMESTAMP,
    "is_premium" BOOLEAN DEFAULT FALSE
);

CREATE TABLE "orders" (
    "id" INTEGER PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers"("id"),
    "order_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "status" VARCHAR(50) DEFAULT 'pending',
    "total_amount" NUMERIC(15, 2),
    "shipping_address" TEXT,
    "tracking_number" VARCHAR(100)
);

CREATE TABLE "product_details" (
    "id" INTEGER PRIMARY KEY,
    "category_id" INTEGER REFERENCES "categories"("id"),
    "sku" VARCHAR(50) UNIQUE NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "price" NUMERIC(15, 2),
    "stock_quantity" INTEGER DEFAULT 0,
    "weight_grams" INTEGER,
    "dimensions" VARCHAR(100)
);

CREATE TABLE "order_items" (
    "id" INTEGER PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders"("id"),
    "product_id" INTEGER REFERENCES "product_details"("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" NUMERIC(15, 2)
);

CREATE TABLE "inventory_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "product_id" INTEGER REFERENCES "product_details"("id"),
    "change_amount" INTEGER,
    "operation_type" VARCHAR(20),
    "performed_by" VARCHAR(100),
    "recorded_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER "app_service_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON "categories" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "customers" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "orders" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "product_details" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "order_items" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON "inventory_logs" TO "app_service_user";

ALTER TABLE "customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "customers" ADD COLUMN "preferred_language" VARCHAR(10) DEFAULT 'en';
ALTER TABLE "customers" ADD COLUMN "marketing_opt_in" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "customers" ADD COLUMN "fax_number" VARCHAR(20);
ALTER TABLE "customers" ADD COLUMN "alternate_email" VARCHAR(255);
ALTER TABLE "customers" ADD COLUMN "profile_image_url" TEXT;
ALTER TABLE "customers" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "customers" ADD COLUMN "internal_notes" TEXT;
ALTER TABLE "customers" ADD COLUMN "last_modified" TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE "product_details" ADD COLUMN "is_discontinued" BOOLEAN DEFAULT FALSE;
ALTER TABLE "product_details" ADD COLUMN "manufacturer" VARCHAR(255);
ALTER TABLE "product_details" ADD COLUMN "country_of_origin" VARCHAR(100);
ALTER TABLE "product_details" ADD COLUMN "tax_code" VARCHAR(50);
ALTER TABLE "product_details" ADD COLUMN "warranty_period_months" INTEGER;
ALTER TABLE "product_details" ADD COLUMN "warehouse_location" VARCHAR(50);
ALTER TABLE "product_details" ADD COLUMN "min_stock_level" INTEGER;
ALTER TABLE "product_details" ADD COLUMN "max_stock_level" INTEGER;
ALTER TABLE "product_details" ADD COLUMN "reorder_point" INTEGER;
ALTER TABLE "product_details" ADD COLUMN "supplier_contact_name" VARCHAR(255);

ALTER TABLE "orders" ADD COLUMN "discount_code" VARCHAR(50);
ALTER TABLE "orders" ADD COLUMN "tax_amount" NUMERIC(15, 2);
ALTER TABLE "orders" ADD COLUMN "shipping_cost" NUMERIC(15, 2);
ALTER TABLE "orders" ADD COLUMN "payment_method" VARCHAR(50);
ALTER TABLE "orders" ADD COLUMN "is_gift" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "gift_message" TEXT;
ALTER TABLE "orders" ADD COLUMN "estimated_delivery" DATE;
ALTER TABLE "orders" ADD COLUMN "actual_delivery" TIMESTAMP;
ALTER TABLE "orders" ADD COLUMN "customer_ip_address" VARCHAR(45);
ALTER TABLE "orders" ADD COLUMN "device_type" VARCHAR(50);

ALTER TABLE "categories" ADD COLUMN "parent_category_id" INTEGER;
ALTER TABLE "categories" ADD COLUMN "seo_slug" VARCHAR(255);
ALTER TABLE "categories" ADD COLUMN "meta_title" VARCHAR(255);
ALTER TABLE "categories" ADD COLUMN "meta_description" TEXT;
ALTER TABLE "categories" ADD COLUMN "display_order" INTEGER;
ALTER TABLE "categories" ADD COLUMN "icon_path" TEXT;
ALTER TABLE "categories" ADD COLUMN "featured_product_id" INTEGER;
ALTER TABLE "categories" ADD COLUMN "is_public" BOOLEAN DEFAULT TRUE;
ALTER TABLE "categories" ADD COLUMN "admin_notes" TEXT;
ALTER TABLE "categories" ADD COLUMN "version_tag" VARCHAR(20);

INSERT INTO "categories" ("id", "name", "description") VALUES (1, 'Electronics', 'Digital devices');
INSERT INTO "categories" ("id", "name", "description") VALUES (2, 'Books', 'Physical and E-books');
INSERT INTO "categories" ("id", "name", "description") VALUES (3, 'Home', 'Appliances and Decor');
INSERT INTO "categories" ("id", "name", "description") VALUES (4, 'Toys', 'Games and Play');
INSERT INTO "categories" ("id", "name", "description") VALUES (5, 'Garden', 'Tools and Plants');
INSERT INTO "categories" ("id", "name", "description") VALUES (6, 'Sports', 'Fitness equipment');
INSERT INTO "categories" ("id", "name", "description") VALUES (7, 'Automotive', 'Car parts and accessories');
INSERT INTO "categories" ("id", "name", "description") VALUES (8, 'Fashion', 'Apparel and accessories');
INSERT INTO "categories" ("id", "name", "description") VALUES (9, 'Beauty', 'Skincare and makeup');
INSERT INTO "categories" ("id", "name", "description") VALUES (10, 'Groceries', 'Food and beverage');