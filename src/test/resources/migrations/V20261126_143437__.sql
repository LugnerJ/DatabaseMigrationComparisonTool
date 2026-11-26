DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "categories";
DROP USER IF EXISTS "web_app_user";
CREATE USER "web_app_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "categories" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "slug" VARCHAR(255) UNIQUE NOT NULL,
    "description" TEXT,
    "active" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "products" (
    "id" SERIAL PRIMARY KEY,
    "category_id" INTEGER NOT NULL,
    "name" VARCHAR(500) NOT NULL,
    "sku" VARCHAR(100) UNIQUE NOT NULL,
    "price" DECIMAL(19, 4) NOT NULL,
    "stock_quantity" INTEGER DEFAULT 0,
    "is_featured" BOOLEAN DEFAULT FALSE,
    "weight_grams" INTEGER,
    "dimensions" VARCHAR(100),
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(150) NOT NULL,
    "last_name" VARCHAR(150) NOT NULL,
    "email" VARCHAR(320) UNIQUE NOT NULL,
    "phone" VARCHAR(30),
    "address_line1" VARCHAR(255),
    "city" VARCHAR(100),
    "postal_code" VARCHAR(20),
    "country_code" CHAR(2),
    "birth_date" DATE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "orders" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER NOT NULL,
    "order_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "status" VARCHAR(50) NOT NULL,
    "total_amount" DECIMAL(19, 4) NOT NULL,
    "shipping_address" TEXT,
    "tracking_number" VARCHAR(255),
    "payment_method" VARCHAR(50),
    "notes" TEXT
);
CREATE TABLE "order_items" (
    "id" SERIAL PRIMARY KEY,
    "order_id" INTEGER NOT NULL,
    "product_id" INTEGER NOT NULL,
    "quantity" INTEGER NOT NULL,
    "unit_price" DECIMAL(19, 4) NOT NULL,
    "discount_applied" DECIMAL(19, 4) DEFAULT 0.0,
    "tax_amount" DECIMAL(19, 4) DEFAULT 0.0
);
GRANT SELECT, INSERT, UPDATE ON TABLE "categories" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE ON TABLE "products" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE ON TABLE "customers" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE ON TABLE "orders" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE ON TABLE "order_items" TO "web_app_user";
INSERT INTO "categories" ("name", "slug") VALUES ('Electronics', 'electronics'), ('Home & Kitchen', 'home-kitchen'), ('Books', 'books');
INSERT INTO "products" ("category_id", "name", "sku", "price") VALUES (1, 'Smartphone', 'PHN-001', 599.99), (1, 'Laptop', 'LPT-002', 1200.00), (2, 'Coffee Maker', 'CFM-003', 89.50);
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO "orders" ("customer_id", "status", "total_amount") VALUES (1, 'pending', 689.49);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "unit_price") VALUES (1, 1, 1, 599.99), (1, 3, 1, 89.50);
ALTER TABLE "products" ADD COLUMN "search_keywords" TEXT;
ALTER TABLE "customers" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "orders" ADD COLUMN "processed_at" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "categories" ADD COLUMN "display_order" INTEGER DEFAULT 0;
ALTER TABLE "products" ADD COLUMN "warranty_months" INTEGER DEFAULT 12;
ALTER TABLE "customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "orders" ADD COLUMN "currency" VARCHAR(3) DEFAULT 'USD';
ALTER TABLE "order_items" ADD COLUMN "returned" BOOLEAN DEFAULT FALSE;
ALTER TABLE "categories" ADD COLUMN "meta_title" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "manufacturer" VARCHAR(255);
ALTER TABLE "customers" ADD COLUMN "marketing_opt_in" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "gift_message" TEXT;
ALTER TABLE "order_items" ADD COLUMN "shipment_id" INTEGER;
ALTER TABLE "categories" ADD COLUMN "meta_description" TEXT;
ALTER TABLE "products" ADD COLUMN "color" VARCHAR(50);
ALTER TABLE "customers" ADD COLUMN "last_login" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "orders" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "order_items" ADD COLUMN "fulfillment_status" VARCHAR(50);
ALTER TABLE "categories" ADD COLUMN "parent_id" INTEGER;
ALTER TABLE "products" ADD COLUMN "material" VARCHAR(100);
ALTER TABLE "customers" ADD COLUMN "registration_source" VARCHAR(50);
ALTER TABLE "orders" ADD COLUMN "is_archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "order_items" ADD COLUMN "quality_check_passed" BOOLEAN DEFAULT TRUE;
ALTER TABLE "categories" ADD COLUMN "icon_path" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "dimensions_unit" VARCHAR(20);
ALTER TABLE "customers" ADD COLUMN "preferred_language" VARCHAR(10);
ALTER TABLE "orders" ADD COLUMN "payment_reference" VARCHAR(255);
ALTER TABLE "order_items" ADD COLUMN "notes" TEXT;
ALTER TABLE "categories" ADD COLUMN "seo_url" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "brand_id" INTEGER;
ALTER TABLE "customers" ADD COLUMN "avatar_url" VARCHAR(500);
ALTER TABLE "orders" ADD COLUMN "shipping_method" VARCHAR(100);
ALTER TABLE "order_items" ADD COLUMN "return_reason" TEXT;
ALTER TABLE "categories" ADD COLUMN "is_visible" BOOLEAN DEFAULT TRUE;
ALTER TABLE "products" ADD COLUMN "is_discontinued" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "company_name" VARCHAR(255);
ALTER TABLE "orders" ADD COLUMN "tax_total" DECIMAL(19, 4) DEFAULT 0.0;
ALTER TABLE "order_items" ADD COLUMN "serial_number" VARCHAR(100);