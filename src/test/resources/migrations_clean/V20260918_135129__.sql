DROP TABLE IF EXISTS "public"."audit_logs";
DROP TABLE IF EXISTS "public"."order_items";
DROP TABLE IF EXISTS "public"."orders";
DROP TABLE IF EXISTS "public"."products";
DROP TABLE IF EXISTS "public"."customers";
DROP TABLE IF EXISTS "public"."categories";
DROP USER IF EXISTS "app_service_user";
CREATE USER "app_service_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "public"."categories" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "slug" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "public"."customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "phone" VARCHAR(50),
    "is_active" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "public"."products" (
    "id" SERIAL PRIMARY KEY,
    "category_id" INTEGER REFERENCES "public"."categories"("id"),
    "sku" VARCHAR(100) UNIQUE NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "price" NUMERIC(12, 2) NOT NULL,
    "stock_quantity" INTEGER DEFAULT 0,
    "is_available" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "public"."orders" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "public"."customers"("id"),
    "order_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "total_amount" NUMERIC(15, 2) DEFAULT 0.00,
    "status" VARCHAR(50) DEFAULT 'pending',
    "shipping_address" TEXT
);
CREATE TABLE "public"."order_items" (
    "id" SERIAL PRIMARY KEY,
    "order_id" INTEGER REFERENCES "public"."orders"("id"),
    "product_id" INTEGER REFERENCES "public"."products"("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" NUMERIC(12, 2) NOT NULL
);
CREATE TABLE "public"."audit_logs" (
    "id" SERIAL PRIMARY KEY,
    "table_name" VARCHAR(100),
    "operation" VARCHAR(50),
    "performed_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "user_identity" VARCHAR(100)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO "app_service_user";
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO "app_service_user";
INSERT INTO "public"."categories" ("name", "slug") VALUES ('Electronics', 'electronics');
INSERT INTO "public"."categories" ("name", "slug") VALUES ('Books', 'books');
INSERT INTO "public"."categories" ("name", "slug") VALUES ('Home', 'home');
INSERT INTO "public"."categories" ("name", "slug") VALUES ('Garden', 'garden');
INSERT INTO "public"."categories" ("name", "slug") VALUES ('Sports', 'sports');
INSERT INTO "public"."categories" ("name", "slug") VALUES ('Toys', 'toys');
INSERT INTO "public"."categories" ("name", "slug") VALUES ('Clothing', 'clothing');
INSERT INTO "public"."categories" ("name", "slug") VALUES ('Automotive', 'automotive');
INSERT INTO "public"."categories" ("name", "slug") VALUES ('Beauty', 'beauty');
INSERT INTO "public"."categories" ("name", "slug") VALUES ('Health', 'health');
INSERT INTO "public"."customers" ("first_name", "last_name", "email") VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO "public"."customers" ("first_name", "last_name", "email") VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO "public"."customers" ("first_name", "last_name", "email") VALUES ('Alice', 'Johnson', 'alice.j@example.com');
INSERT INTO "public"."customers" ("first_name", "last_name", "email") VALUES ('Bob', 'Brown', 'bob.b@example.com');
INSERT INTO "public"."customers" ("first_name", "last_name", "email") VALUES ('Charlie', 'Davis', 'charlie.d@example.com');
INSERT INTO "public"."products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (1, 'ELEC-001', 'Smartphone', 699.99, 50);
INSERT INTO "public"."products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (1, 'ELEC-002', 'Laptop', 1200.00, 20);
INSERT INTO "public"."products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (2, 'BOOK-001', 'SQL Guide', 45.00, 100);
INSERT INTO "public"."products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (3, 'HOME-001', 'Desk Lamp', 25.50, 200);
INSERT INTO "public"."products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (4, 'GARD-001', 'Shovel', 15.00, 75);
INSERT INTO "public"."products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (5, 'SPRT-001', 'Soccer Ball', 30.00, 40);
INSERT INTO "public"."products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (6, 'TOYS-001', 'Building Blocks', 60.00, 30);
INSERT INTO "public"."products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (7, 'CLOT-001', 'T-Shirt', 20.00, 500);
INSERT INTO "public"."products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (8, 'AUTO-001', 'Car Oil', 10.00, 150);
INSERT INTO "public"."products" ("category_id", "sku", "name", "price", "stock_quantity") VALUES (9, 'BEAU-001', 'Soap', 5.00, 1000);
INSERT INTO "public"."orders" ("customer_id", "total_amount", "status") VALUES (1, 744.99, 'completed');
INSERT INTO "public"."order_items" ("order_id", "product_id", "quantity", "unit_price") VALUES (1, 1, 1, 699.99);
INSERT INTO "public"."order_items" ("order_id", "product_id", "quantity", "unit_price") VALUES (1, 3, 1, 45.00);
ALTER TABLE "public"."customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "public"."products" ADD COLUMN "manufacturer" VARCHAR(255);
ALTER TABLE "public"."orders" ADD COLUMN "payment_method" VARCHAR(50);
ALTER TABLE "public"."audit_logs" ADD COLUMN "details" TEXT;
ALTER TABLE "public"."categories" ADD COLUMN "is_visible" BOOLEAN DEFAULT TRUE;
ALTER TABLE "public"."order_items" ADD COLUMN "discount" NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE "public"."products" ADD COLUMN "weight" NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE "public"."customers" ADD COLUMN "birth_date" DATE;
ALTER TABLE "public"."orders" ADD COLUMN "tracking_number" VARCHAR(100);
ALTER TABLE "public"."categories" ADD COLUMN "parent_id" INTEGER;
ALTER TABLE "public"."customers" ADD COLUMN "registration_ip" VARCHAR(45);
ALTER TABLE "public"."products" ADD COLUMN "warranty_months" INTEGER DEFAULT 12;
ALTER TABLE "public"."orders" ADD COLUMN "tax_amount" NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE "public"."order_items" ADD COLUMN "returned" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."audit_logs" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "public"."categories" ADD COLUMN "display_order" INTEGER DEFAULT 0;
ALTER TABLE "public"."customers" ADD COLUMN "last_login" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "public"."products" ADD COLUMN "dimensions" VARCHAR(100);
ALTER TABLE "public"."orders" ADD COLUMN "customer_notes" TEXT;
ALTER TABLE "public"."order_items" ADD COLUMN "ship_date" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "public"."audit_logs" ADD COLUMN "session_id" VARCHAR(255);
ALTER TABLE "public"."categories" ADD COLUMN "meta_title" VARCHAR(255);
ALTER TABLE "public"."customers" ADD COLUMN "preferences" TEXT;
ALTER TABLE "public"."products" ADD COLUMN "material" VARCHAR(100);
ALTER TABLE "public"."orders" ADD COLUMN "coupon_code" VARCHAR(50);
ALTER TABLE "public"."order_items" ADD COLUMN "gift_message" TEXT;
ALTER TABLE "public"."audit_logs" ADD COLUMN "error_message" TEXT;
ALTER TABLE "public"."categories" ADD COLUMN "meta_description" TEXT;
ALTER TABLE "public"."customers" ADD COLUMN "account_manager_id" INTEGER;
ALTER TABLE "public"."products" ADD COLUMN "is_featured" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."orders" ADD COLUMN "is_gift" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."order_items" ADD COLUMN "reorder_level" INTEGER DEFAULT 1;
ALTER TABLE "public"."audit_logs" ADD COLUMN "severity" VARCHAR(20);
ALTER TABLE "public"."categories" ADD COLUMN "icon_url" VARCHAR(500);
ALTER TABLE "public"."customers" ADD COLUMN "email_verified" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."products" ADD COLUMN "rating" NUMERIC(3, 2) DEFAULT 0.00;
ALTER TABLE "public"."orders" ADD COLUMN "discount_total" NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE "public"."order_items" ADD COLUMN "tax_rate" NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE "public"."audit_logs" ADD COLUMN "event_type" VARCHAR(100);
ALTER TABLE "public"."categories" ADD COLUMN "banner_url" VARCHAR(500);
ALTER TABLE "public"."customers" ADD COLUMN "mobile_number" VARCHAR(50);
ALTER TABLE "public"."products" ADD COLUMN "min_purchase_qty" INTEGER DEFAULT 1;
ALTER TABLE "public"."orders" ADD COLUMN "invoice_number" VARCHAR(100);
ALTER TABLE "public"."order_items" ADD COLUMN "tax_included" BOOLEAN DEFAULT TRUE;
ALTER TABLE "public"."audit_logs" ADD COLUMN "priority" INTEGER DEFAULT 0;
ALTER TABLE "public"."categories" ADD COLUMN "theme_color" VARCHAR(20);
ALTER TABLE "public"."customers" ADD COLUMN "address_line1" VARCHAR(255);
ALTER TABLE "public"."products" ADD COLUMN "supplier_id" INTEGER;
ALTER TABLE "public"."orders" ADD COLUMN "expected_delivery_date" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "public"."order_items" ADD COLUMN "warehouse_location" VARCHAR(100);
ALTER TABLE "public"."audit_logs" ADD COLUMN "browser_agent" TEXT;
ALTER TABLE "public"."categories" ADD COLUMN "featured_image_url" VARCHAR(500);
ALTER TABLE "public"."customers" ADD COLUMN "address_line2" VARCHAR(255);
ALTER TABLE "public"."products" ADD COLUMN "base_price" NUMERIC(12, 2);
ALTER TABLE "public"."orders" ADD COLUMN "processing_time" INTERVAL;
ALTER TABLE "public"."order_items" ADD COLUMN "batch_number" VARCHAR(100);
ALTER TABLE "public"."audit_logs" ADD COLUMN "system_status" VARCHAR(50);
ALTER TABLE "public"."categories" ADD COLUMN "keywords" TEXT;
ALTER TABLE "public"."customers" ADD COLUMN "city" VARCHAR(100);
ALTER TABLE "public"."products" ADD COLUMN "max_purchase_qty" INTEGER;
ALTER TABLE "public"."orders" ADD COLUMN "cancellation_reason" TEXT;
ALTER TABLE "public"."order_items" ADD COLUMN "handling_fee" NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE "public"."audit_logs" ADD COLUMN "request_url" TEXT;
ALTER TABLE "public"."categories" ADD COLUMN "language_code" VARCHAR(10);
ALTER TABLE "public"."customers" ADD COLUMN "state" VARCHAR(100);
ALTER TABLE "public"."products" ADD COLUMN "country_of_origin" VARCHAR(100);
ALTER TABLE "public"."orders" ADD COLUMN "is_priority" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."order_items" ADD COLUMN "is_backordered" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."audit_logs" ADD COLUMN "response_time_ms" INTEGER;
ALTER TABLE "public"."categories" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "public"."customers" ADD COLUMN "zip_code" VARCHAR(20);
ALTER TABLE "public"."products" ADD COLUMN "is_digital" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."orders" ADD COLUMN "currency" VARCHAR(10) DEFAULT 'USD';
ALTER TABLE "public"."order_items" ADD COLUMN "serial_number" VARCHAR(255);
ALTER TABLE "public"."audit_logs" ADD COLUMN "log_group" VARCHAR(100);
ALTER TABLE "public"."categories" ADD COLUMN "parent_category_id" INTEGER;
ALTER TABLE "public"."customers" ADD COLUMN "country" VARCHAR(100);
ALTER TABLE "public"."products" ADD COLUMN "reorder_point" INTEGER;
ALTER TABLE "public"."orders" ADD COLUMN "is_draft" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."order_items" ADD COLUMN "bin_location" VARCHAR(100);
ALTER TABLE "public"."audit_logs" ADD COLUMN "is_resolved" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."categories" ADD COLUMN "sort_order" INTEGER DEFAULT 0;
ALTER TABLE "public"."customers" ADD COLUMN "profile_image_url" VARCHAR(500);
ALTER TABLE "public"."products" ADD COLUMN "color" VARCHAR(50);
ALTER TABLE "public"."orders" ADD COLUMN "last_modified_at" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "public"."order_items" ADD COLUMN "notes" TEXT;
ALTER TABLE "public"."audit_logs" ADD COLUMN "archived" BOOLEAN DEFAULT FALSE;