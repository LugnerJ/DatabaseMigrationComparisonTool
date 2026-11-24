DROP TABLE IF EXISTS "public"."audit_logs";
DROP TABLE IF EXISTS "public"."order_items";
DROP TABLE IF EXISTS "public"."orders";
DROP TABLE IF EXISTS "public"."products";
DROP TABLE IF EXISTS "public"."categories";
DROP TABLE IF EXISTS "public"."customers";
DROP USER IF EXISTS "app_service_user";
CREATE USER "app_service_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "public"."customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "email" VARCHAR(255) UNIQUE,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "phone" VARCHAR(20),
    "address_line1" VARCHAR(255),
    "city" VARCHAR(100),
    "postal_code" VARCHAR(20)
);
CREATE TABLE "public"."categories" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(100) NOT NULL,
    "description" TEXT,
    "slug" VARCHAR(100)
);
CREATE TABLE "public"."products" (
    "id" SERIAL PRIMARY KEY,
    "category_id" INTEGER REFERENCES "public"."categories"("id"),
    "name" VARCHAR(255) NOT NULL,
    "sku" VARCHAR(50) UNIQUE,
    "price" NUMERIC(12, 2),
    "stock_quantity" INTEGER DEFAULT 0,
    "last_updated" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE "public"."orders" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "public"."customers"("id"),
    "order_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "status" VARCHAR(50),
    "total_amount" NUMERIC(14, 2),
    "shipping_address" TEXT
);
CREATE TABLE "public"."order_items" (
    "id" SERIAL PRIMARY KEY,
    "order_id" INTEGER REFERENCES "public"."orders"("id"),
    "product_id" INTEGER REFERENCES "public"."products"("id"),
    "quantity" INTEGER,
    "unit_price" NUMERIC(12, 2)
);
CREATE TABLE "public"."audit_logs" (
    "id" SERIAL PRIMARY KEY,
    "action_type" VARCHAR(50),
    "table_name" VARCHAR(50),
    "record_id" INTEGER,
    "changed_by" VARCHAR(100),
    "timestamp" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
ALTER TABLE "public"."customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "public"."products" ADD COLUMN "is_discontinued" BOOLEAN DEFAULT FALSE;
GRANT SELECT, INSERT, UPDATE ON "public"."customers" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE ON "public"."orders" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE ON "public"."order_items" TO "app_service_user";
GRANT SELECT ON "public"."products" TO "app_service_user";
GRANT SELECT ON "public"."categories" TO "app_service_user";
GRANT INSERT ON "public"."audit_logs" TO "app_service_user";
INSERT INTO "public"."categories" ("name", "description", "slug") VALUES ('Electronics', 'Devices and gadgets', 'electronics');
INSERT INTO "public"."categories" ("name", "description", "slug") VALUES ('Books', 'Paperback and hardcover', 'books');
INSERT INTO "public"."products" ("category_id", "name", "sku", "price", "stock_quantity") VALUES (1, 'Smartphone', 'PH-001', 699.99, 50);
INSERT INTO "public"."products" ("category_id", "name", "sku", "price", "stock_quantity") VALUES (1, 'Laptop', 'LT-002', 1200.00, 20);
INSERT INTO "public"."products" ("category_id", "name", "sku", "price", "stock_quantity") VALUES (2, 'SQL Guide', 'BK-003', 45.00, 100);
INSERT INTO "public"."customers" ("first_name", "last_name", "email", "phone") VALUES ('John', 'Doe', 'john.doe@example.com', '555-0101');
INSERT INTO "public"."orders" ("customer_id", "status", "total_amount") VALUES (1, 'PENDING', 744.99);
INSERT INTO "public"."order_items" ("order_id", "product_id", "quantity", "unit_price") VALUES (1, 1, 1, 699.99);
INSERT INTO "public"."order_items" ("order_id", "product_id", "quantity", "unit_price") VALUES (1, 3, 1, 45.00);
INSERT INTO "public"."audit_logs" ("action_type", "table_name", "record_id", "changed_by") VALUES ('INSERT', 'customers', 1, 'system');
INSERT INTO "public"."audit_logs" ("action_type", "table_name", "record_id", "changed_by") VALUES ('INSERT', 'orders', 1, 'system');