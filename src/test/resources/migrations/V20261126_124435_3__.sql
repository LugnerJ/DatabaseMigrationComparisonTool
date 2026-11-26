DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "categories";
DROP USER IF EXISTS "app_user";
CREATE USER "app_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "categories" (
    "id" INTEGER PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "created_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "display_order" INTEGER DEFAULT 0,
    "parent_id" INTEGER,
    "slug" VARCHAR(255) UNIQUE,
    "meta_title" VARCHAR(255),
    "meta_description" VARCHAR(255),
    "icon_path" VARCHAR(512),
    "internal_notes" TEXT
);
CREATE TABLE "products" (
    "id" INTEGER PRIMARY KEY,
    "category_id" INTEGER REFERENCES "categories"("id"),
    "sku" VARCHAR(100) UNIQUE NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "price" NUMERIC(12, 2) NOT NULL,
    "stock_quantity" INTEGER DEFAULT 0,
    "description" TEXT,
    "is_published" BOOLEAN DEFAULT FALSE,
    "weight_grams" INTEGER,
    "dimensions_cm" VARCHAR(100),
    "manufacturer" VARCHAR(255),
    "created_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "version" INTEGER DEFAULT 1,
    "tags" TEXT[],
    "image_url" VARCHAR(512),
    "cost_price" NUMERIC(12, 2)
);
CREATE TABLE "customers" (
    "id" INTEGER PRIMARY KEY,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "phone_number" VARCHAR(50),
    "address_line1" VARCHAR(255),
    "city" VARCHAR(100),
    "postal_code" VARCHAR(20),
    "country_code" CHAR(2),
    "registered_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "last_login" TIMESTAMP,
    "is_subscribed" BOOLEAN DEFAULT TRUE,
    "loyalty_points" INTEGER DEFAULT 0,
    "status" VARCHAR(50),
    "preferred_language" VARCHAR(10),
    "birth_date" DATE
);
CREATE TABLE "orders" (
    "id" INTEGER PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers"("id"),
    "order_date" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "total_amount" NUMERIC(15, 2) NOT NULL,
    "tax_amount" NUMERIC(15, 2),
    "shipping_amount" NUMERIC(15, 2),
    "status" VARCHAR(50) NOT NULL,
    "payment_method" VARCHAR(50),
    "shipping_address" TEXT,
    "billing_address" TEXT,
    "tracking_number" VARCHAR(255),
    "estimated_delivery" DATE,
    "notes" TEXT,
    "is_gift" BOOLEAN DEFAULT FALSE,
    "discount_code" VARCHAR(50),
    "currency" VARCHAR(3) DEFAULT 'USD',
    "processed_at" TIMESTAMP
);
CREATE TABLE "order_items" (
    "id" INTEGER PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders"("id"),
    "product_id" INTEGER REFERENCES "products"("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" NUMERIC(12, 2) NOT NULL,
    "discount_applied" NUMERIC(12, 2) DEFAULT 0,
    "tax_rate" NUMERIC(5, 4),
    "created_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "line_total" NUMERIC(15, 2),
    "is_returned" BOOLEAN DEFAULT FALSE,
    "return_reason" TEXT
);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "categories" TO "app_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "products" TO "app_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "customers" TO "app_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "orders" TO "app_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "order_items" TO "app_user";
CREATE INDEX "idx_products_category" ON "products"("category_id");
CREATE INDEX "idx_orders_customer" ON "orders"("customer_id");
CREATE INDEX "idx_order_items_order" ON "order_items"("order_id");
CREATE INDEX "idx_order_items_product" ON "order_items"("product_id");
CREATE INDEX "idx_customers_email" ON "customers"("email");
CREATE INDEX "idx_orders_status" ON "orders"("status");
ALTER TABLE "products" ADD COLUMN "search_vector" TEXT;
ALTER TABLE "categories" ADD COLUMN "is_featured" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "is_cancelled" BOOLEAN DEFAULT FALSE;
ALTER TABLE "order_items" ADD COLUMN "comment" TEXT;
COMMENT ON TABLE "products" IS 'Store core inventory items';
COMMENT ON COLUMN "products"."sku" IS 'Stock keeping unit for tracking';
COMMENT ON TABLE "orders" IS 'Transaction history';
COMMENT ON COLUMN "orders"."total_amount" IS 'Final amount including taxes';
INSERT INTO "categories" ("id", "name", "slug") VALUES (1, 'Electronics', 'electronics');
INSERT INTO "categories" ("id", "name", "slug") VALUES (2, 'Books', 'books');
INSERT INTO "products" ("id", "category_id", "sku", "name", "price") VALUES (1, 1, 'ELEC-001', 'Laptop', 999.99);
INSERT INTO "products" ("id", "category_id", "sku", "name", "price") VALUES (2, 1, 'ELEC-002', 'Mouse', 25.00);
INSERT INTO "customers" ("id", "email", "first_name") VALUES (1, 'test@example.com', 'John');
INSERT INTO "orders" ("id", "customer_id", "total_amount", "status") VALUES (1, 1, 1024.99, 'PENDING');
INSERT INTO "order_items" ("id", "order_id", "product_id", "quantity", "unit_price") VALUES (1, 1, 1, 1, 999.99);
INSERT INTO "order_items" ("id", "order_id", "product_id", "quantity", "unit_price") VALUES (2, 1, 2, 1, 25.00);
UPDATE "products" SET "stock_quantity" = 50 WHERE "id" = 1;
UPDATE "products" SET "stock_quantity" = 100 WHERE "id" = 2;
DELETE FROM "order_items" WHERE "id" = 2;
DELETE FROM "products" WHERE "id" = 2;
ALTER TABLE "customers" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "products" ADD COLUMN "supplier_id" INTEGER;
ALTER TABLE "orders" ADD COLUMN "discount_percentage" NUMERIC(5, 2);
ALTER TABLE "order_items" ADD COLUMN "tax_amount" NUMERIC(12, 2);
ALTER TABLE "categories" ADD COLUMN "display_name" VARCHAR(255);
ALTER TABLE "customers" ADD COLUMN "is_verified" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "is_discontinued" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "payment_reference" VARCHAR(255);
ALTER TABLE "order_items" ADD COLUMN "fulfilled_at" TIMESTAMP;
ALTER TABLE "categories" ADD COLUMN "priority" INTEGER DEFAULT 1;
ALTER TABLE "customers" ADD COLUMN "account_balance" NUMERIC(15, 2) DEFAULT 0;
ALTER TABLE "products" ADD COLUMN "barcode" VARCHAR(100);
ALTER TABLE "orders" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "order_items" ADD COLUMN "sequence_number" INTEGER;
ALTER TABLE "categories" ADD COLUMN "is_hidden" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "notes" TEXT;
ALTER TABLE "products" ADD COLUMN "warranty_period_months" INTEGER;
ALTER TABLE "orders" ADD COLUMN "tax_exempt" BOOLEAN DEFAULT FALSE;
ALTER TABLE "order_items" ADD COLUMN "is_shippable" BOOLEAN DEFAULT TRUE;
ALTER TABLE "categories" ADD COLUMN "color_code" VARCHAR(7);
ALTER TABLE "customers" ADD COLUMN "last_password_change" TIMESTAMP;
ALTER TABLE "products" ADD COLUMN "min_stock_level" INTEGER;
ALTER TABLE "orders" ADD COLUMN "source_channel" VARCHAR(50);
ALTER TABLE "order_items" ADD COLUMN "warehouse_location" VARCHAR(100);
ALTER TABLE "categories" ADD COLUMN "image_path" VARCHAR(512);
ALTER TABLE "customers" ADD COLUMN "failed_login_attempts" INTEGER DEFAULT 0;
ALTER TABLE "products" ADD COLUMN "is_virtual" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "promo_applied" BOOLEAN DEFAULT FALSE;
ALTER TABLE "order_items" ADD COLUMN "shipping_status" VARCHAR(50);
ALTER TABLE "categories" ADD COLUMN "keyword_seo" VARCHAR(255);
ALTER TABLE "customers" ADD COLUMN "is_blocked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "dimension_unit" VARCHAR(10);
ALTER TABLE "orders" ADD COLUMN "shipping_company" VARCHAR(100);
ALTER TABLE "order_items" ADD COLUMN "is_taxed" BOOLEAN DEFAULT TRUE;
ALTER TABLE "categories" ADD COLUMN "redirect_url" VARCHAR(512);
ALTER TABLE "customers" ADD COLUMN "email_verified_at" TIMESTAMP;
ALTER TABLE "products" ADD COLUMN "is_fragile" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "is_locked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "order_items" ADD COLUMN "batch_number" VARCHAR(100);
ALTER TABLE "categories" ADD COLUMN "layout_style" VARCHAR(50);
ALTER TABLE "customers" ADD COLUMN "phone_verified" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "is_featured" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "original_order_id" INTEGER;
ALTER TABLE "order_items" ADD COLUMN "discount_type" VARCHAR(20);
ALTER TABLE "categories" ADD COLUMN "template_id" INTEGER;
ALTER TABLE "customers" ADD COLUMN "marketing_consent" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "is_subscription_based" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "last_status_change" TIMESTAMP;
ALTER TABLE "order_items" ADD COLUMN "warehouse_id" INTEGER;
ALTER TABLE "categories" ADD COLUMN "created_by_user" VARCHAR(100);
ALTER TABLE "customers" ADD COLUMN "last_updated_by" VARCHAR(100);
ALTER TABLE "products" ADD COLUMN "last_updated_by" VARCHAR(100);
ALTER TABLE "orders" ADD COLUMN "last_updated_by" VARCHAR(100);
ALTER TABLE "order_items" ADD COLUMN "last_updated_by" VARCHAR(100)