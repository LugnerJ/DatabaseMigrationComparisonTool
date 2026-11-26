DROP TABLE IF EXISTS "invoice_line_items";
DROP TABLE IF EXISTS "invoices";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "audit_logs";
DROP TABLE IF EXISTS "profiles";
DROP TABLE IF EXISTS "settings";
DROP USER IF EXISTS "web_app_user";
DROP USER IF EXISTS "reporting_user";

CREATE USER "web_app_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "reporting_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE "customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(255) NOT NULL,
    "last_name" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "active" BOOLEAN DEFAULT TRUE,
    "internal_code" VARCHAR(50),
    "metadata_text" TEXT
);

CREATE TABLE "products" (
    "id" SERIAL PRIMARY KEY,
    "sku" VARCHAR(100) UNIQUE NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "price" DECIMAL(12, 2) NOT NULL,
    "stock_quantity" INTEGER DEFAULT 0,
    "is_active" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "category" VARCHAR(100),
    "supplier_name" VARCHAR(255)
);

CREATE TABLE "orders" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers"("id"),
    "order_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "total_amount" DECIMAL(12, 2) DEFAULT 0.00,
    "status" VARCHAR(50) DEFAULT 'pending',
    "shipping_address" TEXT,
    "billing_address" TEXT,
    "notes" TEXT,
    "processed_by" VARCHAR(100)
);

CREATE TABLE "invoices" (
    "id" SERIAL PRIMARY KEY,
    "order_id" INTEGER REFERENCES "orders"("id"),
    "issued_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "due_date" DATE,
    "amount_due" DECIMAL(12, 2) NOT NULL,
    "is_paid" BOOLEAN DEFAULT FALSE,
    "payment_method" VARCHAR(50)
);

CREATE TABLE "invoice_line_items" (
    "id" SERIAL PRIMARY KEY,
    "invoice_id" INTEGER REFERENCES "invoices"("id"),
    "product_id" INTEGER REFERENCES "products"("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" DECIMAL(12, 2) NOT NULL,
    "total_price" DECIMAL(12, 2) NOT NULL
);

CREATE TABLE "audit_logs" (
    "id" SERIAL PRIMARY KEY,
    "event_type" VARCHAR(100),
    "performed_by" VARCHAR(100),
    "details" TEXT,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "profiles" (
    "user_id" INTEGER PRIMARY KEY,
    "bio" TEXT,
    "avatar_url" VARCHAR(500),
    "theme_preference" VARCHAR(50),
    "notification_enabled" BOOLEAN DEFAULT TRUE
);

CREATE TABLE "settings" (
    "key" VARCHAR(255) PRIMARY KEY,
    "value" VARCHAR(255),
    "description" TEXT,
    "is_public" BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "customers" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "products" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "orders" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "invoices" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE "invoice_line_items" TO "web_app_user";
GRANT SELECT, INSERT ON TABLE "audit_logs" TO "web_app_user";
GRANT SELECT, INSERT, UPDATE ON TABLE "profiles" TO "web_app_user";
GRANT SELECT ON TABLE "settings" TO "web_app_user";

GRANT SELECT ON TABLE "customers" TO "reporting_user";
GRANT SELECT ON TABLE "products" TO "reporting_user";
GRANT SELECT ON TABLE "orders" TO "reporting_user";
GRANT SELECT ON TABLE "invoices" TO "reporting_user";
GRANT SELECT ON TABLE "invoice_line_items" TO "reporting_user";
GRANT SELECT ON TABLE "audit_logs" TO "reporting_user";

ALTER TABLE "customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "customers" ADD COLUMN "membership_level" VARCHAR(20) DEFAULT 'standard';
ALTER TABLE "products" ADD COLUMN "weight_grams" DECIMAL(10, 2);
ALTER TABLE "products" ADD COLUMN "dimensions" VARCHAR(50);
ALTER TABLE "orders" ADD COLUMN "tracking_number" VARCHAR(100);
ALTER TABLE "orders" ADD COLUMN "courier" VARCHAR(100);
ALTER TABLE "invoices" ADD COLUMN "tax_amount" DECIMAL(12, 2);
ALTER TABLE "invoices" ADD COLUMN "discount_amount" DECIMAL(12, 2);
ALTER TABLE "invoice_line_items" ADD COLUMN "tax_rate" DECIMAL(5, 2);
ALTER TABLE "invoice_line_items" ADD COLUMN "discount_percent" DECIMAL(5, 2);
ALTER TABLE "audit_logs" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "audit_logs" ADD COLUMN "session_id" VARCHAR(255);
ALTER TABLE "profiles" ADD COLUMN "language" VARCHAR(10);
ALTER TABLE "profiles" ADD COLUMN "timezone" VARCHAR(100);
ALTER TABLE "settings" ADD COLUMN "updated_by" VARCHAR(100);
ALTER TABLE "settings" ADD COLUMN "version" INTEGER DEFAULT 1;

INSERT INTO "settings" ("key", "value", "description") VALUES ('app_version', '1.0.0', 'Current application version');
INSERT INTO "settings" ("key", "value", "description") VALUES ('maintenance_mode', 'false', 'Enable or disable maintenance');
INSERT INTO "settings" ("key", "value", "description") VALUES ('max_upload_size', '10MB', 'Limit for file uploads');
INSERT INTO "settings" ("key", "value", "description") VALUES ('support_email', 'support@example.com', 'Email for customer support');
INSERT INTO "settings" ("key", "value", "description") VALUES ('currency_code', 'USD', 'Default currency for financial operations');

INSERT INTO "products" ("sku", "name", "price", "stock_quantity", "category") VALUES ('PRD-001', 'Widget A', 19.99, 100, 'Tools');
INSERT INTO "products" ("sku", "name", "price", "stock_quantity", "category") VALUES ('PRD-002', 'Gadget B', 49.99, 50, 'Electronics');
INSERT INTO "products" ("sku", "name", "price", "stock_quantity", "category") VALUES ('PRD-003', 'Device C', 99.99, 25, 'Electronics');
INSERT INTO "products" ("sku", "name", "price", "stock_quantity", "category") VALUES ('PRD-004', 'Tool D', 5.99, 500, 'Tools');
INSERT INTO "products" ("sku", "name", "price", "stock_quantity", "category") VALUES ('PRD-005', 'Part E', 1.99, 1000, 'Components');

INSERT INTO "customers" ("first_name", "last_name", "email", "internal_code") VALUES ('John', 'Doe', 'john.doe@example.com', 'CUS-001');
INSERT INTO "customers" ("first_name", "last_name", "email", "internal_code") VALUES ('Jane', 'Smith', 'jane.smith@example.com', 'CUS-002');
INSERT INTO "customers" ("first_name", "last_name", "email", "internal_code") VALUES ('Alice', 'Brown', 'alice.brown@example.com', 'CUS-003');
INSERT INTO "customers" ("first_name", "last_name", "email", "internal_code") VALUES ('Bob', 'White', 'bob.white@example.com', 'CUS-004');
INSERT INTO "customers" ("first_name", "last_name", "email", "internal_code") VALUES ('Charlie', 'Green', 'charlie.green@example.com', 'CUS-005');