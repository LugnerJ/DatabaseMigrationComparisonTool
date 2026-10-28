DROP TABLE IF EXISTS "public"."log_entries";
DROP TABLE IF EXISTS "public"."order_items";
DROP TABLE IF EXISTS "public"."orders";
DROP TABLE IF EXISTS "public"."products";
DROP TABLE IF EXISTS "public"."categories";
DROP TABLE IF EXISTS "public"."customers";
DROP USER IF EXISTS "app_service_user";
DROP USER IF EXISTS "reporting_user";
CREATE USER "app_service_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "reporting_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "public"."customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) NOT NULL UNIQUE,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "phone" VARCHAR(50)
);
CREATE TABLE "public"."categories" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(100) NOT NULL,
    "parent_id" INTEGER,
    "description" TEXT
);
CREATE TABLE "public"."products" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "sku" VARCHAR(50) NOT NULL UNIQUE,
    "price" NUMERIC(12, 2) NOT NULL,
    "category_id" INTEGER REFERENCES "public"."categories"("id"),
    "stock_quantity" INTEGER DEFAULT 0,
    "last_updated" TIMESTAMP
);
CREATE TABLE "public"."orders" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER NOT NULL REFERENCES "public"."customers"("id"),
    "order_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "total_amount" NUMERIC(12, 2) DEFAULT 0.00,
    "status" VARCHAR(50) DEFAULT 'pending',
    "shipping_address" TEXT
);
CREATE TABLE "public"."order_items" (
    "id" SERIAL PRIMARY KEY,
    "order_id" INTEGER NOT NULL REFERENCES "public"."orders"("id"),
    "product_id" INTEGER NOT NULL REFERENCES "public"."products"("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" NUMERIC(12, 2) NOT NULL
);
CREATE TABLE "public"."log_entries" (
    "id" SERIAL PRIMARY KEY,
    "log_level" VARCHAR(10),
    "message" TEXT,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "entity_type" VARCHAR(50),
    "entity_id" INTEGER
);
CREATE INDEX idx_orders_customer ON "public"."orders"("customer_id");
CREATE INDEX idx_products_category ON "public"."products"("category_id");
CREATE INDEX idx_order_items_order ON "public"."order_items"("order_id");
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO "app_service_user";
GRANT SELECT ON ALL TABLES IN SCHEMA public TO "reporting_user";
INSERT INTO "public"."categories" ("name", "description") VALUES ('Electronics', 'Devices and gadgets');
INSERT INTO "public"."categories" ("name", "description") VALUES ('Books', 'Hardcover and softcover books');
INSERT INTO "public"."customers" ("first_name", "last_name", "email") VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO "public"."customers" ("first_name", "last_name", "email") VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO "public"."products" ("name", "sku", "price", "category_id", "stock_quantity") VALUES ('Laptop', 'LAP-001', 999.99, 1, 50);
INSERT INTO "public"."products" ("name", "sku", "price", "category_id", "stock_quantity") VALUES ('Smartphone', 'PHN-002', 499.99, 1, 100);
INSERT INTO "public"."orders" ("customer_id", "total_amount", "status") VALUES (1, 1499.98, 'completed');
INSERT INTO "public"."order_items" ("order_id", "product_id", "quantity", "unit_price") VALUES (1, 1, 1, 999.99);
INSERT INTO "public"."order_items" ("order_id", "product_id", "quantity", "unit_price") VALUES (1, 2, 1, 499.99);
INSERT INTO "public"."log_entries" ("log_level", "message", "entity_type", "entity_id") VALUES ('INFO', 'Order created', 'ORDER', 1);
ALTER TABLE "public"."customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "public"."orders" ADD COLUMN "tracking_number" VARCHAR(100);
ALTER TABLE "public"."products" ADD COLUMN "is_discontinued" BOOLEAN DEFAULT FALSE;
INSERT INTO "public"."log_entries" ("log_level", "message") VALUES ('SYSTEM', 'Schema upgrade completed');
INSERT INTO "public"."log_entries" ("log_level", "message") VALUES ('SYSTEM', 'Users configured');
INSERT INTO "public"."log_entries" ("log_level", "message") VALUES ('SYSTEM', 'Initial data seeded');
INSERT INTO "public"."log_entries" ("log_level", "message") VALUES ('SYSTEM', 'Migration 001 finished');
INSERT INTO "public"."log_entries" ("log_level", "message") VALUES ('INFO', 'Audit log operational');
INSERT INTO "public"."log_entries" ("log_level", "message") VALUES ('INFO', 'Foreign keys validated');
INSERT INTO "public"."log_entries" ("log_level", "message") VALUES ('INFO', 'Indexes optimized');
INSERT INTO "public"."log_entries" ("log_level", "message") VALUES ('INFO', 'Table structures locked');
INSERT INTO "public"."log_entries" ("log_level", "message") VALUES ('INFO', 'Primary keys identified');
INSERT INTO "public"."log_entries" ("log_level", "message") VALUES ('INFO', 'Schema constraints active');
INSERT INTO "public"."log_entries" ("log_level", "message") VALUES ('INFO', 'Database connection ready');
INSERT INTO "public"."log_entries" ("log_level", "message") VALUES ('INFO', 'All systems go');
INSERT INTO "public"."log_entries" ("log_level", "message") VALUES ('INFO', 'Environment validated');
INSERT INTO "public"."log_entries" ("log_level", "message") VALUES ('INFO', 'Security policies applied');
INSERT INTO "public"."log_entries" ("log_level", "message") VALUES ('INFO', 'Access control verified');
INSERT INTO "public"."log_entries" ("log_level", "message") VALUES ('INFO', 'Finalizing migration');
INSERT INTO "public"."log_entries" ("log_level", "message") VALUES ('INFO', 'Cleanup temporary objects');
INSERT INTO "public"."log_entries" ("log_level", "message") VALUES ('INFO', 'Performing final commit');
INSERT INTO "public"."log_entries" ("log_level", "message") VALUES ('INFO', 'Operation successful');