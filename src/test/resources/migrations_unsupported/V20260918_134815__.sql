DROP TABLE IF EXISTS "public"."order_items";
DROP TABLE IF EXISTS "public"."orders";
DROP TABLE IF EXISTS "public"."customers";
DROP TABLE IF EXISTS "public"."products";
DROP TABLE IF EXISTS "public"."categories";
DROP USER IF EXISTS "db_admin_user";
DROP USER IF EXISTS "db_read_only_user";

CREATE TABLE "public"."categories" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "public"."products" (
    "id" SERIAL PRIMARY KEY,
    "category_id" INTEGER REFERENCES "public"."categories"("id"),
    "name" VARCHAR(255) NOT NULL,
    "sku" VARCHAR(50) UNIQUE NOT NULL,
    "price" NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    "stock_quantity" INTEGER NOT NULL DEFAULT 0,
    "is_active" BOOLEAN DEFAULT TRUE,
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "public"."customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "phone" VARCHAR(20),
    "address" TEXT,
    "registered_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "public"."orders" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "public"."customers"("id"),
    "order_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "status" VARCHAR(50) DEFAULT 'pending',
    "total_amount" NUMERIC(15, 2) DEFAULT 0.00,
    "notes" TEXT
);

CREATE TABLE "public"."order_items" (
    "id" SERIAL PRIMARY KEY,
    "order_id" INTEGER REFERENCES "public"."orders"("id"),
    "product_id" INTEGER REFERENCES "public"."products"("id"),
    "quantity" INTEGER NOT NULL CHECK ("quantity" > 0),
    "unit_price" NUMERIC(12, 2) NOT NULL,
    "subtotal" NUMERIC(12, 2) GENERATED ALWAYS AS ("quantity" * "unit_price") STORED
);

CREATE USER "db_admin_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "db_read_only_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA "public" TO "db_admin_user";
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA "public" TO "db_admin_user";
GRANT SELECT ON ALL TABLES IN SCHEMA "public" TO "db_read_only_user";

ALTER TABLE "public"."products" ADD COLUMN "internal_code" VARCHAR(50);
ALTER TABLE "public"."products" ADD COLUMN "weight_grams" INTEGER;
ALTER TABLE "public"."products" ADD COLUMN "warehouse_location" VARCHAR(100);
ALTER TABLE "public"."products" ADD COLUMN "supplier_name" VARCHAR(255);
ALTER TABLE "public"."products" ADD COLUMN "reorder_level" INTEGER;
ALTER TABLE "public"."products" ADD COLUMN "is_discontinued" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."products" ADD COLUMN "warranty_period_months" INTEGER;
ALTER TABLE "public"."products" ADD COLUMN "manufacturer_date" DATE;
ALTER TABLE "public"."products" ADD COLUMN "country_of_origin" VARCHAR(100);
ALTER TABLE "public"."products" ADD COLUMN "has_battery" BOOLEAN DEFAULT FALSE;

ALTER TABLE "public"."customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "public"."customers" ADD COLUMN "last_login" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "public"."customers" ADD COLUMN "marketing_opt_in" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."customers" ADD COLUMN "preferred_language" VARCHAR(10);
ALTER TABLE "public"."customers" ADD COLUMN "is_verified" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."customers" ADD COLUMN "account_manager_id" INTEGER;
ALTER TABLE "public"."customers" ADD COLUMN "birth_date" DATE;
ALTER TABLE "public"."customers" ADD COLUMN "shipping_zip" VARCHAR(20);
ALTER TABLE "public"."customers" ADD COLUMN "shipping_city" VARCHAR(100);
ALTER TABLE "public"."customers" ADD COLUMN "shipping_country" VARCHAR(100);

ALTER TABLE "public"."orders" ADD COLUMN "tracking_number" VARCHAR(100);
ALTER TABLE "public"."orders" ADD COLUMN "shipping_method" VARCHAR(50);
ALTER TABLE "public"."orders" ADD COLUMN "payment_status" VARCHAR(50);
ALTER TABLE "public"."orders" ADD COLUMN "tax_amount" NUMERIC(12, 2);
ALTER TABLE "public"."orders" ADD COLUMN "discount_code" VARCHAR(50);
ALTER TABLE "public"."orders" ADD COLUMN "currency" VARCHAR(3) DEFAULT 'USD';
ALTER TABLE "public"."orders" ADD COLUMN "expected_delivery" DATE;
ALTER TABLE "public"."orders" ADD COLUMN "actual_delivery" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "public"."orders" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "public"."orders" ADD COLUMN "device_type" VARCHAR(50);

ALTER TABLE "public"."categories" ADD COLUMN "parent_id" INTEGER;
ALTER TABLE "public"."categories" ADD COLUMN "display_order" INTEGER;
ALTER TABLE "public"."categories" ADD COLUMN "is_visible" BOOLEAN DEFAULT TRUE;
ALTER TABLE "public"."categories" ADD COLUMN "meta_title" VARCHAR(255);
ALTER TABLE "public"."categories" ADD COLUMN "meta_description" TEXT;
ALTER TABLE "public"."categories" ADD COLUMN "icon_url" VARCHAR(500);
ALTER TABLE "public"."categories" ADD COLUMN "slug" VARCHAR(255);
ALTER TABLE "public"."categories" ADD COLUMN "banner_image" VARCHAR(500);
ALTER TABLE "public"."categories" ADD COLUMN "css_class" VARCHAR(100);
ALTER TABLE "public"."categories" ADD COLUMN "template_name" VARCHAR(100);

ALTER TABLE "public"."order_items" ADD COLUMN "discount_amount" NUMERIC(12, 2) DEFAULT 0.00;
ALTER TABLE "public"."order_items" ADD COLUMN "tax_rate" NUMERIC(5, 4) DEFAULT 0.0000;
ALTER TABLE "public"."order_items" ADD COLUMN "notes" TEXT;
ALTER TABLE "public"."order_items" ADD COLUMN "is_returned" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."order_items" ADD COLUMN "return_reason" TEXT;
ALTER TABLE "public"."order_items" ADD COLUMN "package_weight" NUMERIC(10, 3);
ALTER TABLE "public"."order_items" ADD COLUMN "batch_number" VARCHAR(50);
ALTER TABLE "public"."order_items" ADD COLUMN "expiry_date" DATE;
ALTER TABLE "public"."order_items" ADD COLUMN "fulfillment_center" VARCHAR(100);
ALTER TABLE "public"."order_items" ADD COLUMN "serial_number" VARCHAR(100)