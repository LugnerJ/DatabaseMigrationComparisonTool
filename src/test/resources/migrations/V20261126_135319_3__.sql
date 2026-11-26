DROP TABLE IF EXISTS "invoice_line_items";
DROP TABLE IF EXISTS "invoices";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "orders";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "categories";
DROP TABLE IF EXISTS "inventory";
DROP TABLE IF EXISTS "audit_logs";
DROP ROLE IF EXISTS "app_admin";
DROP ROLE IF EXISTS "app_reporter";

CREATE TABLE "categories" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "slug" VARCHAR(255) UNIQUE NOT NULL,
    "is_active" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "products" (
    "id" SERIAL PRIMARY KEY,
    "category_id" INTEGER NOT NULL REFERENCES "categories"("id"),
    "sku" VARCHAR(100) UNIQUE NOT NULL,
    "name" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "price" NUMERIC(19, 4) NOT NULL,
    "is_taxable" BOOLEAN DEFAULT TRUE,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "inventory" (
    "id" SERIAL PRIMARY KEY,
    "product_id" INTEGER NOT NULL UNIQUE REFERENCES "products"("id"),
    "quantity_on_hand" INTEGER DEFAULT 0,
    "location_code" VARCHAR(50),
    "last_restocked" TIMESTAMP WITH TIME ZONE
);

CREATE TABLE "customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "email" VARCHAR(255) UNIQUE NOT NULL,
    "phone" VARCHAR(20),
    "address_line1" VARCHAR(255),
    "city" VARCHAR(100),
    "postal_code" VARCHAR(20),
    "country_code" CHAR(2),
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "orders" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER NOT NULL REFERENCES "customers"("id"),
    "order_date" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "status" VARCHAR(50) DEFAULT 'PENDING',
    "total_amount" NUMERIC(19, 4) DEFAULT 0.00,
    "shipping_address" TEXT,
    "internal_notes" TEXT
);

CREATE TABLE "invoices" (
    "id" SERIAL PRIMARY KEY,
    "order_id" INTEGER NOT NULL UNIQUE REFERENCES "orders"("id"),
    "invoice_number" VARCHAR(50) UNIQUE NOT NULL,
    "issue_date" DATE NOT NULL,
    "due_date" DATE NOT NULL,
    "amount_due" NUMERIC(19, 4) NOT NULL,
    "is_paid" BOOLEAN DEFAULT FALSE
);

CREATE TABLE "invoice_line_items" (
    "id" SERIAL PRIMARY KEY,
    "invoice_id" INTEGER NOT NULL REFERENCES "invoices"("id"),
    "product_id" INTEGER NOT NULL REFERENCES "products"("id"),
    "quantity" INTEGER NOT NULL,
    "unit_price" NUMERIC(19, 4) NOT NULL,
    "subtotal" NUMERIC(19, 4) NOT NULL
);

CREATE TABLE "audit_logs" (
    "id" SERIAL PRIMARY KEY,
    "event_type" VARCHAR(50),
    "table_name" VARCHAR(100),
    "record_id" INTEGER,
    "changed_by" VARCHAR(100),
    "change_timestamp" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE "app_admin" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE "app_reporter" WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE "categories" TO "app_admin";
GRANT ALL PRIVILEGES ON TABLE "products" TO "app_admin";
GRANT ALL PRIVILEGES ON TABLE "inventory" TO "app_admin";
GRANT ALL PRIVILEGES ON TABLE "customers" TO "app_admin";
GRANT ALL PRIVILEGES ON TABLE "orders" TO "app_admin";
GRANT ALL PRIVILEGES ON TABLE "invoices" TO "app_admin";
GRANT ALL PRIVILEGES ON TABLE "invoice_line_items" TO "app_admin";
GRANT ALL PRIVILEGES ON TABLE "audit_logs" TO "app_admin";
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO "app_admin";

GRANT SELECT ON TABLE "categories" TO "app_reporter";
GRANT SELECT ON TABLE "products" TO "app_reporter";
GRANT SELECT ON TABLE "inventory" TO "app_reporter";
GRANT SELECT ON TABLE "customers" TO "app_reporter";
GRANT SELECT ON TABLE "orders" TO "app_reporter";
GRANT SELECT ON TABLE "invoices" TO "app_reporter";
GRANT SELECT ON TABLE "invoice_line_items" TO "app_reporter";

ALTER TABLE "customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "products" ADD COLUMN "weight_grams" INTEGER DEFAULT 0;
ALTER TABLE "orders" ADD COLUMN "tracking_number" VARCHAR(100);
ALTER TABLE "invoices" ADD COLUMN "tax_amount" NUMERIC(19, 4) DEFAULT 0.00;
ALTER TABLE "categories" ADD COLUMN "display_order" INTEGER DEFAULT 0;
ALTER TABLE "products" ADD COLUMN "is_discontinued" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "is_newsletter_subscriber" BOOLEAN DEFAULT TRUE;
ALTER TABLE "inventory" ADD COLUMN "min_stock_level" INTEGER DEFAULT 10;
ALTER TABLE "audit_logs" ADD COLUMN "previous_value" TEXT;
ALTER TABLE "audit_logs" ADD COLUMN "new_value" TEXT;
ALTER TABLE "orders" ADD COLUMN "currency" VARCHAR(3) DEFAULT 'USD';
ALTER TABLE "invoices" ADD COLUMN "payment_method" VARCHAR(50);
ALTER TABLE "products" ADD COLUMN "brand" VARCHAR(100);
ALTER TABLE "customers" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "inventory" ADD COLUMN "last_audit_date" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "invoice_line_items" ADD COLUMN "discount_amount" NUMERIC(19, 4) DEFAULT 0.00;
ALTER TABLE "orders" ADD COLUMN "discount_code" VARCHAR(50);
ALTER TABLE "categories" ADD COLUMN "parent_category_id" INTEGER;
ALTER TABLE "products" ADD COLUMN "manufacturer_id" INTEGER;
ALTER TABLE "customers" ADD COLUMN "tax_id" VARCHAR(50);
ALTER TABLE "customers" ADD COLUMN "marketing_opt_in" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "warranty_period_months" INTEGER DEFAULT 12;
ALTER TABLE "orders" ADD COLUMN "gift_message" TEXT;
ALTER TABLE "invoices" ADD COLUMN "billing_address" TEXT;
ALTER TABLE "categories" ADD COLUMN "meta_description" TEXT;
ALTER TABLE "inventory" ADD COLUMN "warehouse_zone" VARCHAR(10);
ALTER TABLE "audit_logs" ADD COLUMN "ip_address" VARCHAR(45);
ALTER TABLE "products" ADD COLUMN "featured_status" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "last_login" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "orders" ADD COLUMN "delivery_date" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "invoices" ADD COLUMN "currency_code" VARCHAR(3) DEFAULT 'USD';
ALTER TABLE "invoice_line_items" ADD COLUMN "vat_rate" NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE "categories" ADD COLUMN "icon_url" VARCHAR(500);
ALTER TABLE "inventory" ADD COLUMN "reorder_point" INTEGER DEFAULT 5;
ALTER TABLE "audit_logs" ADD COLUMN "session_id" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "cost_price" NUMERIC(19, 4) DEFAULT 0.00;
ALTER TABLE "customers" ADD COLUMN "preferred_language" VARCHAR(10) DEFAULT 'en';
ALTER TABLE "orders" ADD COLUMN "is_gift" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoices" ADD COLUMN "is_void" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoice_line_items" ADD COLUMN "is_returned" BOOLEAN DEFAULT FALSE;
ALTER TABLE "categories" ADD COLUMN "is_featured" BOOLEAN DEFAULT FALSE;
ALTER TABLE "inventory" ADD COLUMN "batch_number" VARCHAR(100);
ALTER TABLE "audit_logs" ADD COLUMN "user_agent" TEXT;
ALTER TABLE "products" ADD COLUMN "dimensions" VARCHAR(100);
ALTER TABLE "customers" ADD COLUMN "profile_image_url" VARCHAR(500);
ALTER TABLE "orders" ADD COLUMN "shipping_method" VARCHAR(100);
ALTER TABLE "invoices" ADD COLUMN "sender_address" TEXT;
ALTER TABLE "invoice_line_items" ADD COLUMN "returned_quantity" INTEGER DEFAULT 0;
ALTER TABLE "categories" ADD COLUMN "category_type" VARCHAR(50) DEFAULT 'general';
ALTER TABLE "inventory" ADD COLUMN "expiry_date" DATE;
ALTER TABLE "audit_logs" ADD COLUMN "error_code" VARCHAR(50);
ALTER TABLE "products" ADD COLUMN "upc_code" VARCHAR(50);
ALTER TABLE "customers" ADD COLUMN "middle_name" VARCHAR(100);
ALTER TABLE "orders" ADD COLUMN "payment_reference" VARCHAR(255);
ALTER TABLE "invoices" ADD COLUMN "is_sent" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoice_line_items" ADD COLUMN "tax_percentage" NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE "categories" ADD COLUMN "sort_index" INTEGER DEFAULT 0;
ALTER TABLE "inventory" ADD COLUMN "is_reserved" BOOLEAN DEFAULT FALSE;
ALTER TABLE "audit_logs" ADD COLUMN "request_id" VARCHAR(255);
ALTER TABLE "products" ADD COLUMN "material" VARCHAR(100);
ALTER TABLE "customers" ADD COLUMN "account_status" VARCHAR(50) DEFAULT 'active';
ALTER TABLE "orders" ADD COLUMN "is_completed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoices" ADD COLUMN "notes" TEXT;
ALTER TABLE "invoice_line_items" ADD COLUMN "notes" TEXT;
ALTER TABLE "categories" ADD COLUMN "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "inventory" ADD COLUMN "updated_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "audit_logs" ADD COLUMN "severity_level" VARCHAR(20) DEFAULT 'info';
ALTER TABLE "products" ADD COLUMN "release_date" DATE;
ALTER TABLE "customers" ADD COLUMN "last_purchase_date" TIMESTAMP WITH TIME ZONE;
ALTER TABLE "orders" ADD COLUMN "tax_total" NUMERIC(19, 4) DEFAULT 0.00;
ALTER TABLE "invoices" ADD COLUMN "total_paid" NUMERIC(19, 4) DEFAULT 0.00;
ALTER TABLE "invoice_line_items" ADD COLUMN "tax_total" NUMERIC(19, 4) DEFAULT 0.00;
ALTER TABLE "categories" ADD COLUMN "depth_level" INTEGER DEFAULT 0;
ALTER TABLE "inventory" ADD COLUMN "supplier_id" INTEGER;
ALTER TABLE "audit_logs" ADD COLUMN "trace_id" VARCHAR(255)