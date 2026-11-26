DROP TABLE IF EXISTS "log_entries";
DROP TABLE IF EXISTS "order_items";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "customers";
DROP USER IF EXISTS "app_service_user";
DROP USER IF EXISTS "reporting_analyst";
CREATE USER "app_service_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "reporting_analyst" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE "customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100) NOT NULL,
    "last_name" VARCHAR(100) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "rating" INTEGER DEFAULT 0,
    "metadata" JSON
);
CREATE TABLE "products" (
    "id" SERIAL PRIMARY KEY,
    "sku" VARCHAR(50) UNIQUE NOT NULL,
    "name" VARCHAR(200) NOT NULL,
    "description" TEXT,
    "base_price" NUMERIC(12, 2) NOT NULL,
    "stock_quantity" INTEGER NOT NULL DEFAULT 0,
    "category" VARCHAR(50),
    "updated_at" TIMESTAMP
);
CREATE TABLE "orders" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER NOT NULL,
    "order_date" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "status" VARCHAR(20) DEFAULT 'pending',
    "total_amount" NUMERIC(12, 2) DEFAULT 0,
    "shipping_address" TEXT,
    CONSTRAINT fk_customer FOREIGN KEY ("customer_id") REFERENCES "customers"("id")
);
CREATE TABLE "order_items" (
    "id" SERIAL PRIMARY KEY,
    "order_id" INTEGER NOT NULL,
    "product_id" INTEGER NOT NULL,
    "quantity" INTEGER NOT NULL,
    "price_at_purchase" NUMERIC(12, 2) NOT NULL,
    CONSTRAINT fk_order FOREIGN KEY ("order_id") REFERENCES "orders"("id"),
    CONSTRAINT fk_product FOREIGN KEY ("product_id") REFERENCES "products"("id")
);
CREATE TABLE "log_entries" (
    "id" SERIAL PRIMARY KEY,
    "severity" VARCHAR(10),
    "message" TEXT,
    "event_time" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "source_system" VARCHAR(50)
);
CREATE INDEX idx_customer_email ON "customers" ("email");
CREATE INDEX idx_order_customer ON "orders" ("customer_id");
CREATE INDEX idx_order_items_order ON "order_items" ("order_id");
CREATE INDEX idx_products_sku ON "products" ("sku");
CREATE INDEX idx_log_severity ON "log_entries" ("severity");
GRANT SELECT, INSERT, UPDATE ON TABLE "customers" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE ON TABLE "products" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE ON TABLE "orders" TO "app_service_user";
GRANT SELECT, INSERT, UPDATE ON TABLE "order_items" TO "app_service_user";
GRANT SELECT, INSERT ON TABLE "log_entries" TO "app_service_user";
GRANT SELECT ON TABLE "customers" TO "reporting_analyst";
GRANT SELECT ON TABLE "products" TO "reporting_analyst";
GRANT SELECT ON TABLE "orders" TO "reporting_analyst";
GRANT SELECT ON TABLE "order_items" TO "reporting_analyst";
GRANT SELECT ON TABLE "log_entries" TO "reporting_analyst";
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('John', 'Doe', 'john.doe@example.com');
INSERT INTO "customers" ("first_name", "last_name", "email") VALUES ('Jane', 'Smith', 'jane.smith@example.com');
INSERT INTO "products" ("sku", "name", "base_price", "stock_quantity") VALUES ('A-001', 'Widget Alpha', 19.99, 100);
INSERT INTO "products" ("sku", "name", "base_price", "stock_quantity") VALUES ('A-002', 'Widget Beta', 29.99, 50);
INSERT INTO "orders" ("customer_id", "total_amount") VALUES (1, 39.98);
INSERT INTO "order_items" ("order_id", "product_id", "quantity", "price_at_purchase") VALUES (1, 1, 2, 19.99);
INSERT INTO "log_entries" ("severity", "message", "source_system") VALUES ('INFO', 'System initialization complete', 'AUTH_SERVICE');
INSERT INTO "log_entries" ("severity", "message", "source_system") VALUES ('DEBUG', 'Migration script applied successfully', 'DB_MIGRATOR');
ALTER TABLE "customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "products" ADD COLUMN "is_discontinued" BOOLEAN DEFAULT FALSE;
ALTER TABLE "orders" ADD COLUMN "tracking_number" VARCHAR(100);
ALTER TABLE "log_entries" ADD COLUMN "user_agent" VARCHAR(500);
ALTER TABLE "customers" ADD COLUMN "preferred_language" VARCHAR(5);
ALTER TABLE "products" ADD COLUMN "warehouse_location" VARCHAR(50);
ALTER TABLE "orders" ADD COLUMN "payment_method" VARCHAR(50);
ALTER TABLE "order_items" ADD COLUMN "discount_applied" NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE "customers" ADD COLUMN "last_login" TIMESTAMP;
ALTER TABLE "products" ADD COLUMN "min_stock_level" INTEGER DEFAULT 5;
ALTER TABLE "orders" ADD COLUMN "processed_by" VARCHAR(100);
ALTER TABLE "log_entries" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "customers" ADD COLUMN "marketing_opt_in" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "manufacturer" VARCHAR(200);
ALTER TABLE "orders" ADD COLUMN "notes" TEXT;
ALTER TABLE "order_items" ADD COLUMN "is_returned" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "products" ADD COLUMN "weight" NUMERIC(8, 2);
ALTER TABLE "orders" ADD COLUMN "delivery_estimate" DATE;
ALTER TABLE "log_entries" ADD COLUMN "request_id" VARCHAR(100);
ALTER TABLE "customers" ADD COLUMN "account_balance" NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE "products" ADD COLUMN "image_url" VARCHAR(1000);
ALTER TABLE "orders" ADD COLUMN "is_gift" BOOLEAN DEFAULT FALSE;
ALTER TABLE "order_items" ADD COLUMN "return_reason" TEXT;
ALTER TABLE "customers" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "products" ADD COLUMN "color" VARCHAR(30);
ALTER TABLE "orders" ADD COLUMN "priority" INTEGER DEFAULT 1;
ALTER TABLE "log_entries" ADD COLUMN "session_id" VARCHAR(100);
ALTER TABLE "customers" ADD COLUMN "referred_by" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "material" VARCHAR(100);
ALTER TABLE "orders" ADD COLUMN "tax_amount" NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE "order_items" ADD COLUMN "warranty_period_months" INTEGER;
ALTER TABLE "customers" ADD COLUMN "billing_address" TEXT;
ALTER TABLE "products" ADD COLUMN "size" VARCHAR(20);
ALTER TABLE "orders" ADD COLUMN "currency" VARCHAR(3) DEFAULT 'USD';
ALTER TABLE "log_entries" ADD COLUMN "error_code" VARCHAR(20)