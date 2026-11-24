DROP TABLE IF EXISTS "public"."order_items";
DROP TABLE IF EXISTS "public"."orders";
DROP TABLE IF EXISTS "public"."products";
DROP TABLE IF EXISTS "public"."customers";
DROP TABLE IF EXISTS "public"."audit_logs";
DROP USER IF EXISTS "web_app_user";
CREATE USER "web_app_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "public"."customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(255) NOT NULL,
    "last_name" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "phone" VARCHAR(50),
    "loyalty_points" INTEGER DEFAULT 0
);
CREATE TABLE "public"."products" (
    "id" SERIAL PRIMARY KEY,
    "sku" VARCHAR(100) UNIQUE NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "price" NUMERIC(12, 2) NOT NULL,
    "stock_quantity" INTEGER DEFAULT 0,
    "category" VARCHAR(100),
    "description" TEXT,
    "last_updated" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "public"."orders" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "public"."customers"("id"),
    "order_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "total_amount" NUMERIC(12, 2) DEFAULT 0.00,
    "status" VARCHAR(50) DEFAULT 'pending',
    "shipping_address" TEXT,
    "billing_address" TEXT,
    "tracking_number" VARCHAR(100)
);
CREATE TABLE "public"."order_items" (
    "id" SERIAL PRIMARY KEY,
    "order_id" INTEGER REFERENCES "public"."orders"("id"),
    "product_id" INTEGER REFERENCES "public"."products"("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" NUMERIC(12, 2) NOT NULL,
    "subtotal" NUMERIC(12, 2)
);
CREATE TABLE "public"."audit_logs" (
    "log_id" SERIAL PRIMARY KEY,
    "table_name" VARCHAR(50),
    "action" VARCHAR(20),
    "changed_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "user_info" VARCHAR(255)
);
INSERT INTO "public"."customers" ("first_name", "last_name", "email", "phone") VALUES ('Alice', 'Smith', 'alice.smith@example.com', '555-0101');
INSERT INTO "public"."customers" ("first_name", "last_name", "email", "phone") VALUES ('Bob', 'Jones', 'bob.jones@example.com', '555-0102');
INSERT INTO "public"."customers" ("first_name", "last_name", "email", "phone") VALUES ('Charlie', 'Brown', 'charlie.b@example.com', '555-0103');
INSERT INTO "public"."customers" ("first_name", "last_name", "email", "phone") VALUES ('Diana', 'Prince', 'diana.p@example.com', '555-0104');
INSERT INTO "public"."customers" ("first_name", "last_name", "email", "phone") VALUES ('Edward', 'Norton', 'ed.norton@example.com', '555-0105');
INSERT INTO "public"."products" ("sku", "name", "price", "stock_quantity", "category") VALUES ('PROD-001', 'Laptop', 1200.00, 50, 'Electronics');
INSERT INTO "public"."products" ("sku", "name", "price", "stock_quantity", "category") VALUES ('PROD-002', 'Mouse', 25.00, 500, 'Accessories');
INSERT INTO "public"."products" ("sku", "name", "price", "stock_quantity", "category") VALUES ('PROD-003', 'Keyboard', 45.00, 200, 'Accessories');
INSERT INTO "public"."products" ("sku", "name", "price", "stock_quantity", "category") VALUES ('PROD-004', 'Monitor', 300.00, 80, 'Electronics');
INSERT INTO "public"."products" ("sku", "name", "price", "stock_quantity", "category") VALUES ('PROD-005', 'USB Cable', 10.00, 1000, 'Accessories');
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO "web_app_user";
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO "web_app_user";
ALTER TABLE "public"."customers" ADD COLUMN "middle_name" VARCHAR(255);
ALTER TABLE "public"."customers" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "public"."customers" ADD COLUMN "preferred_language" VARCHAR(10);
ALTER TABLE "public"."customers" ADD COLUMN "marketing_opt_in" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."customers" ADD COLUMN "account_tier" VARCHAR(20) DEFAULT 'bronze';
ALTER TABLE "public"."products" ADD COLUMN "weight" NUMERIC(10, 2);
ALTER TABLE "public"."products" ADD COLUMN "dimensions" VARCHAR(50);
ALTER TABLE "public"."products" ADD COLUMN "is_discontinued" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."products" ADD COLUMN "manufacturer" VARCHAR(255);
ALTER TABLE "public"."products" ADD COLUMN "warranty_period_months" INTEGER;
ALTER TABLE "public"."orders" ADD COLUMN "payment_method" VARCHAR(50);
ALTER TABLE "public"."orders" ADD COLUMN "is_gift" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."orders" ADD COLUMN "currency" VARCHAR(3) DEFAULT 'USD';
ALTER TABLE "public"."orders" ADD COLUMN "discount_code" VARCHAR(20);
ALTER TABLE "public"."orders" ADD COLUMN "tax_amount" NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE "public"."order_items" ADD COLUMN "return_reason" TEXT;
ALTER TABLE "public"."order_items" ADD COLUMN "is_returned" BOOLEAN DEFAULT FALSE;
ALTER TABLE "public"."order_items" ADD COLUMN "discount_applied" NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE "public"."order_items" ADD COLUMN "tax_applied" NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE "public"."order_items" ADD COLUMN "item_notes" TEXT;
ALTER TABLE "public"."audit_logs" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "public"."audit_logs" ADD COLUMN "session_id" VARCHAR(128);
ALTER TABLE "public"."audit_logs" ADD COLUMN "application_version" VARCHAR(20);
ALTER TABLE "public"."audit_logs" ADD COLUMN "request_id" VARCHAR(64);
ALTER TABLE "public"."audit_logs" ADD COLUMN "severity" VARCHAR(10);