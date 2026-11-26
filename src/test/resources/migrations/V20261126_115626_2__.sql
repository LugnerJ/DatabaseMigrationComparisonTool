DROP TABLE IF EXISTS "invoice_line_items";
DROP TABLE IF EXISTS "invoices";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "products";
DROP TABLE IF EXISTS "categories";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "reporting_user";
DROP USER IF EXISTS "data_entry_user";

CREATE TABLE "departments" (
    "department_id" SERIAL PRIMARY KEY,
    "name" TEXT NOT NULL,
    "manager_name" TEXT,
    "created_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE
);

CREATE TABLE "categories" (
    "category_id" SERIAL PRIMARY KEY,
    "name" TEXT NOT NULL,
    "description" TEXT,
    "department_id" INTEGER REFERENCES "departments"("department_id"),
    "priority_level" INTEGER
);

CREATE TABLE "products" (
    "product_id" SERIAL PRIMARY KEY,
    "sku" TEXT UNIQUE NOT NULL,
    "name" TEXT NOT NULL,
    "category_id" INTEGER REFERENCES "categories"("category_id"),
    "unit_price" DECIMAL(12, 2) NOT NULL,
    "stock_quantity" INTEGER DEFAULT 0,
    "last_restock_date" TIMESTAMP
);

CREATE TABLE "customers" (
    "customer_id" SERIAL PRIMARY KEY,
    "first_name" TEXT NOT NULL,
    "last_name" TEXT NOT NULL,
    "email" TEXT UNIQUE NOT NULL,
    "phone_number" TEXT,
    "registered_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "invoices" (
    "invoice_id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers"("customer_id"),
    "issued_at" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "due_date" TIMESTAMP WITH TIME ZONE,
    "total_amount" DECIMAL(15, 2) DEFAULT 0.00,
    "is_paid" BOOLEAN DEFAULT FALSE,
    "status" TEXT
);

CREATE TABLE "invoice_line_items" (
    "line_item_id" SERIAL PRIMARY KEY,
    "invoice_id" INTEGER REFERENCES "invoices"("invoice_id"),
    "product_id" INTEGER REFERENCES "products"("product_id"),
    "quantity" INTEGER NOT NULL,
    "unit_price_at_sale" DECIMAL(12, 2) NOT NULL,
    "line_total" DECIMAL(15, 2)
);

CREATE USER "reporting_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "data_entry_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO "reporting_user";
GRANT SELECT, INSERT, UPDATE ON "customers", "invoices", "invoice_line_items" TO "data_entry_user";

INSERT INTO "departments" ("name", "manager_name") VALUES ('Sales', 'Alice Smith');
INSERT INTO "departments" ("name", "manager_name") VALUES ('Logistics', 'Bob Jones');
INSERT INTO "categories" ("name", "department_id") VALUES ('Electronics', 1);
INSERT INTO "categories" ("name", "department_id") VALUES ('Office Supplies', 2);
INSERT INTO "products" ("sku", "name", "category_id", "unit_price") VALUES ('EL-001', 'Laptop', 1, 1200.00);
INSERT INTO "products" ("sku", "name", "category_id", "unit_price") VALUES ('EL-002', 'Monitor', 1, 300.00);
INSERT INTO "products" ("sku", "name", "category_id", "unit_price") VALUES ('OS-001', 'Paper', 2, 5.00);

ALTER TABLE "customers" ADD COLUMN "loyalty_points" INTEGER DEFAULT 0;
ALTER TABLE "customers" ADD COLUMN "segment" TEXT;
ALTER TABLE "invoices" ADD COLUMN "tax_amount" DECIMAL(15, 2) DEFAULT 0.00;
ALTER TABLE "invoices" ADD COLUMN "discount_code" TEXT;
ALTER TABLE "products" ADD COLUMN "weight" DECIMAL(10, 2);
ALTER TABLE "products" ADD COLUMN "dimensions" TEXT;
ALTER TABLE "invoice_line_items" ADD COLUMN "tax_rate" DECIMAL(5, 2);
ALTER TABLE "departments" ADD COLUMN "location" TEXT;
ALTER TABLE "categories" ADD COLUMN "color_code" TEXT;
ALTER TABLE "customers" ADD COLUMN "date_of_birth" DATE;
ALTER TABLE "invoices" ADD COLUMN "payment_method" TEXT;
ALTER TABLE "products" ADD COLUMN "manufacturer" TEXT;
ALTER TABLE "invoice_line_items" ADD COLUMN "note" TEXT;
ALTER TABLE "departments" ADD COLUMN "budget" DECIMAL(18, 2);
ALTER TABLE "categories" ADD COLUMN "archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "account_status" TEXT DEFAULT 'active';
ALTER TABLE "invoices" ADD COLUMN "shipping_address" TEXT;
ALTER TABLE "products" ADD COLUMN "warranty_period_months" INTEGER;
ALTER TABLE "invoice_line_items" ADD COLUMN "discount_applied" DECIMAL(10, 2);
ALTER TABLE "departments" ADD COLUMN "regional_code" TEXT;
ALTER TABLE "categories" ADD COLUMN "parent_category_id" INTEGER;
ALTER TABLE "customers" ADD COLUMN "preferred_language" TEXT;
ALTER TABLE "invoices" ADD COLUMN "currency_code" CHAR(3) DEFAULT 'USD';
ALTER TABLE "products" ADD COLUMN "is_serialized" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoice_line_items" ADD COLUMN "serial_number" TEXT;
ALTER TABLE "departments" ADD COLUMN "is_remote_friendly" BOOLEAN DEFAULT TRUE;
ALTER TABLE "categories" ADD COLUMN "display_order" INTEGER;
ALTER TABLE "customers" ADD COLUMN "last_login" TIMESTAMP;
ALTER TABLE "invoices" ADD COLUMN "tracking_number" TEXT;
ALTER TABLE "products" ADD COLUMN "supplier_contact" TEXT;
ALTER TABLE "invoice_line_items" ADD COLUMN "is_returned" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "floor_number" INTEGER;
ALTER TABLE "categories" ADD COLUMN "icon_path" TEXT;
ALTER TABLE "customers" ADD COLUMN "mailing_address" TEXT;
ALTER TABLE "invoices" ADD COLUMN "approval_status" TEXT;
ALTER TABLE "products" ADD COLUMN "reorder_point" INTEGER;
ALTER TABLE "invoice_line_items" ADD COLUMN "tax_description" TEXT;
ALTER TABLE "departments" ADD COLUMN "cost_center_id" TEXT;
ALTER TABLE "categories" ADD COLUMN "tag_list" TEXT;
ALTER TABLE "customers" ADD COLUMN "newsletter_subscribed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoices" ADD COLUMN "internal_memo" TEXT;
ALTER TABLE "products" ADD COLUMN "warehouse_location" TEXT;
ALTER TABLE "invoice_line_items" ADD COLUMN "is_promotional" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "is_operational" BOOLEAN DEFAULT TRUE;
ALTER TABLE "categories" ADD COLUMN "is_visible" BOOLEAN DEFAULT TRUE;
ALTER TABLE "customers" ADD COLUMN "credit_limit" DECIMAL(15, 2);
ALTER TABLE "invoices" ADD COLUMN "processed_by" TEXT;
ALTER TABLE "products" ADD COLUMN "hazard_class" TEXT;
ALTER TABLE "invoice_line_items" ADD COLUMN "batch_number" TEXT;
ALTER TABLE "departments" ADD COLUMN "audit_flag" BOOLEAN DEFAULT FALSE;
ALTER TABLE "categories" ADD COLUMN "seo_slug" TEXT;
ALTER TABLE "customers" ADD COLUMN "marketing_consent" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoices" ADD COLUMN "billing_cycle" TEXT;
ALTER TABLE "products" ADD COLUMN "minimum_order_qty" INTEGER;
ALTER TABLE "invoice_line_items" ADD COLUMN "unit_cost" DECIMAL(12, 2) DEFAULT 0.00;
ALTER TABLE "departments" ADD COLUMN "headcount" INTEGER;
ALTER TABLE "categories" ADD COLUMN "meta_description" TEXT;
ALTER TABLE "customers" ADD COLUMN "source_channel" TEXT;
ALTER TABLE "invoices" ADD COLUMN "late_fee" DECIMAL(10, 2) DEFAULT 0.00;
ALTER TABLE "products" ADD COLUMN "hazard_instructions" TEXT;
ALTER TABLE "invoice_line_items" ADD COLUMN "fulfillment_date" TIMESTAMP;
ALTER TABLE "departments" ADD COLUMN "is_public" BOOLEAN DEFAULT FALSE;
ALTER TABLE "categories" ADD COLUMN "is_featured" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "ip_address" TEXT;
ALTER TABLE "invoices" ADD COLUMN "is_voided" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "storage_temperature" TEXT;
ALTER TABLE "invoice_line_items" ADD COLUMN "return_reason" TEXT;
ALTER TABLE "departments" ADD COLUMN "website_url" TEXT;
ALTER TABLE "categories" ADD COLUMN "translation_key" TEXT;
ALTER TABLE "customers" ADD COLUMN "profile_image_url" TEXT;
ALTER TABLE "invoices" ADD COLUMN "tax_id_number" TEXT;
ALTER TABLE "products" ADD COLUMN "is_hazardous" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoice_line_items" ADD COLUMN "is_damaged" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "notes" TEXT;
ALTER TABLE "categories" ADD COLUMN "last_updated_by" TEXT;
ALTER TABLE "customers" ADD COLUMN "membership_tier" TEXT;
ALTER TABLE "invoices" ADD COLUMN "source_system" TEXT;
ALTER TABLE "products" ADD COLUMN "country_of_origin" TEXT;
ALTER TABLE "invoice_line_items" ADD COLUMN "tax_authority" TEXT;
ALTER TABLE "departments" ADD COLUMN "compliance_level" INTEGER;
ALTER TABLE "categories" ADD COLUMN "is_internal" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "customer_type" TEXT;
ALTER TABLE "invoices" ADD COLUMN "transaction_id" TEXT;
ALTER TABLE "products" ADD COLUMN "shelf_life_days" INTEGER;
ALTER TABLE "invoice_line_items" ADD COLUMN "warehouse_zone" TEXT;
ALTER TABLE "departments" ADD COLUMN "business_unit" TEXT;
ALTER TABLE "categories" ADD COLUMN "external_id" TEXT;
ALTER TABLE "customers" ADD COLUMN "last_updated_at" TIMESTAMP;
ALTER TABLE "invoices" ADD COLUMN "signature_required" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "tax_category" TEXT;
ALTER TABLE "invoice_line_items" ADD COLUMN "shipping_cost" DECIMAL(10, 2);
ALTER TABLE "departments" ADD COLUMN "emergency_contact" TEXT;
ALTER TABLE "categories" ADD COLUMN "is_deprecated" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "notes" TEXT;
ALTER TABLE "invoices" ADD COLUMN "delivery_date" TIMESTAMP;
ALTER TABLE "products" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "invoice_line_items" ADD COLUMN "package_type" TEXT;
ALTER TABLE "departments" ADD COLUMN "operational_hours" TEXT;
ALTER TABLE "categories" ADD COLUMN "template_id" INTEGER;
ALTER TABLE "customers" ADD COLUMN "referred_by" TEXT;
ALTER TABLE "invoices" ADD COLUMN "is_disputed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "is_backorder_allowed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoice_line_items" ADD COLUMN "is_fragile" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "is_test" BOOLEAN DEFAULT FALSE;
ALTER TABLE "categories" ADD COLUMN "is_system" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "is_verified" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoices" ADD COLUMN "is_exported" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "is_service" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoice_line_items" ADD COLUMN "is_free_sample" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "parent_department_id" INTEGER;
ALTER TABLE "categories" ADD COLUMN "is_restricted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "customers" ADD COLUMN "is_blacklisted" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoices" ADD COLUMN "is_archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "is_managed_inventory" BOOLEAN DEFAULT TRUE;
ALTER TABLE "invoice_line_items" ADD COLUMN "is_gift" BOOLEAN DEFAULT FALSE;
ALTER TABLE "departments" ADD COLUMN "last_audit_date" TIMESTAMP;
ALTER TABLE "categories" ADD COLUMN "created_by" TEXT;
ALTER TABLE "customers" ADD COLUMN "is_tax_exempt" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoices" ADD COLUMN "is_draft" BOOLEAN DEFAULT FALSE;
ALTER TABLE "products" ADD COLUMN "is_featured" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoice_line_items" ADD COLUMN "is_taxable" BOOLEAN DEFAULT TRUE;