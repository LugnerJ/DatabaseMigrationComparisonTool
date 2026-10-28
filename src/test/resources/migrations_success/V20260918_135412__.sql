DROP TABLE IF EXISTS "orders_audit_logs";
DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "categories";
DROP TABLE IF EXISTS "customers";
DROP USER IF EXISTS "app_service_user";
DROP USER IF EXISTS "app_admin_user";

CREATE TABLE "customers" (
    "customer_id" INTEGER PRIMARY KEY,
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "email" VARCHAR(255) UNIQUE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "membership_level" INTEGER DEFAULT 1,
    "phone_number" VARCHAR(20),
    "address_line1" VARCHAR(255),
    "city" VARCHAR(100),
    "postal_code" VARCHAR(20)
);

CREATE TABLE "categories" (
    "category_id" INTEGER PRIMARY KEY,
    "name" VARCHAR(100),
    "description" TEXT,
    "parent_id" INTEGER
);

CREATE TABLE "products" (
    "product_id" INTEGER PRIMARY KEY,
    "category_id" INTEGER REFERENCES "categories"("category_id"),
    "sku" VARCHAR(50) UNIQUE,
    "name" VARCHAR(255),
    "base_price" NUMERIC(12, 2),
    "stock_quantity" INTEGER,
    "is_discontinued" BOOLEAN DEFAULT FALSE,
    "supplier_name" VARCHAR(255),
    "weight_grams" INTEGER,
    "dimensions" VARCHAR(50),
    "warranty_period_months" INTEGER
);

CREATE TABLE "orders" (
    "order_id" INTEGER PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers"("customer_id"),
    "order_date" TIMESTAMP WITH TIME ZONE,
    "status" VARCHAR(50),
    "total_amount" NUMERIC(15, 2),
    "shipping_address" TEXT,
    "payment_method" VARCHAR(50),
    "is_gift" BOOLEAN DEFAULT FALSE,
    "tracking_number" VARCHAR(100),
    "tax_amount" NUMERIC(12, 2),
    "discount_code" VARCHAR(50)
);

CREATE TABLE "order_items" (
    "order_item_id" INTEGER PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders"("order_id"),
    "product_id" INTEGER REFERENCES "products"("product_id"),
    "quantity" INTEGER,
    "unit_price" NUMERIC(12, 2),
    "line_total" NUMERIC(12, 2),
    "discount_applied" NUMERIC(10, 2)
);

CREATE TABLE "orders_audit_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "order_id" INTEGER,
    "action" VARCHAR(50),
    "changed_by" VARCHAR(100),
    "change_timestamp" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "old_status" VARCHAR(50),
    "new_status" VARCHAR(50),
    "ip_address" VARCHAR(45)
);

CREATE USER "app_service_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "app_admin_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';

ALTER TABLE "customers" OWNER TO "app_admin_user";
ALTER TABLE "categories" OWNER TO "app_admin_user";
ALTER TABLE "products" OWNER TO "app_admin_user";
ALTER TABLE "orders" OWNER TO "app_admin_user";
ALTER TABLE "order_items" OWNER TO "app_admin_user";
ALTER TABLE "orders_audit_logs" OWNER TO "app_admin_user";

GRANT SELECT, INSERT, UPDATE ON "customers" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE ON "orders" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE ON "order_items" TO "app_service_user";
GRANT SELECT, INSERT ON "orders_audit_logs" TO "app_service_user";
GRANT SELECT ON "products" TO "app_service_user";
GRANT SELECT ON "categories" TO "app_service_user";

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO "app_admin_user";

CREATE INDEX idx_orders_customer_date ON "orders" ("customer_id", "order_date");
CREATE INDEX idx_products_sku ON "products" ("sku");
CREATE INDEX idx_order_items_order ON "order_items" ("order_id");
CREATE INDEX idx_customers_email ON "customers" ("email");
CREATE INDEX idx_audit_log_order ON "orders_audit_logs" ("order_id");

INSERT INTO "categories" ("category_id", "name", "description") VALUES (1, 'Electronics', 'Electronic devices and gadgets');
INSERT INTO "categories" ("category_id", "name", "description") VALUES (2, 'Books', 'Hardcover and paperback books');
INSERT INTO "products" ("product_id", "category_id", "sku", "name", "base_price", "stock_quantity") VALUES (1, 1, 'ELEC-001', 'Smart Phone', 699.99, 100);
INSERT INTO "products" ("product_id", "category_id", "sku", "name", "base_price", "stock_quantity") VALUES (2, 2, 'BOOK-001', 'PostgreSQL Mastery', 45.00, 500);

ALTER TABLE "customers" ADD COLUMN "last_login_date" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "products" ADD COLUMN "is_promotional" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "priority_shipping" BOOLEAN DEFAULT FALSE;
ALTER TABLE "order_items" ADD COLUMN "return_reason" TEXT;
ALTER TABLE "orders_audit_logs" ADD COLUMN "comments" TEXT;
ALTER TABLE "categories" ADD COLUMN "is_visible" BOOLEAN DEFAULT TRUE;
ALTER TABLE "customers" ADD COLUMN "preferred_language" VARCHAR(10);
ALTER TABLE "products" ADD COLUMN "manufacturer_id" INTEGER;
ALTER TABLE "orders" ADD COLUMN "warehouse_id" INTEGER;
ALTER TABLE "order_items" ADD COLUMN "is_replacement" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders_audit_logs" ADD COLUMN "session_id" VARCHAR(255);
ALTER TABLE "categories" ADD COLUMN "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "products" ADD COLUMN "reorder_level" INTEGER;
ALTER TABLE "orders" ADD COLUMN "delivery_date" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "order_items" ADD COLUMN "tax_rate" NUMERIC(5, 4);
ALTER TABLE "customers" ADD COLUMN "subscription_expiry" DATE;
ALTER TABLE "products" ADD COLUMN "image_url" VARCHAR(512);
ALTER TABLE "orders" ADD COLUMN "payment_transaction_id" VARCHAR(255);
ALTER TABLE "order_items" ADD COLUMN "shipping_weight" NUMERIC(10, 3)