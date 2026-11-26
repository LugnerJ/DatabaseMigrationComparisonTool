DROP TABLE IF EXISTS "invoice_line_items";
DROP TABLE IF EXISTS "invoices";
DROP TABLE IF EXISTS "customers";
DROP TABLE IF EXISTS "audit_logs";
DROP USER IF EXISTS "reporting_user";
DROP USER IF EXISTS "data_entry_user";

CREATE TABLE "customers" (
    "id" SERIAL PRIMARY KEY,
    "first_name" VARCHAR(100),
    "last_name" VARCHAR(100),
    "email" VARCHAR(255),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "is_active" BOOLEAN DEFAULT TRUE,
    "phone_number" VARCHAR(50),
    "address_line1" VARCHAR(255),
    "city" VARCHAR(100),
    "zip_code" VARCHAR(20),
    "country" VARCHAR(100),
    "tax_id" VARCHAR(50),
    "notes" TEXT
);

CREATE TABLE "invoices" (
    "id" SERIAL PRIMARY KEY,
    "customer_id" INTEGER REFERENCES "customers"("id"),
    "invoice_number" VARCHAR(50) UNIQUE,
    "total_amount" DECIMAL(19, 4),
    "tax_amount" DECIMAL(19, 4),
    "issue_date" DATE,
    "due_date" DATE,
    "status" VARCHAR(20),
    "currency" VARCHAR(3),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "modified_at" TIMESTAMP,
    "description" TEXT,
    "payment_method" VARCHAR(50),
    "billing_address" TEXT
);

CREATE TABLE "invoice_line_items" (
    "id" SERIAL PRIMARY KEY,
    "invoice_id" INTEGER REFERENCES "invoices"("id"),
    "description" TEXT,
    "quantity" INTEGER,
    "unit_price" DECIMAL(19, 4),
    "line_total" DECIMAL(19, 4),
    "product_code" VARCHAR(50),
    "discount" DECIMAL(10, 2),
    "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "audit_logs" (
    "id" SERIAL PRIMARY KEY,
    "table_name" VARCHAR(100),
    "record_id" INTEGER,
    "action" VARCHAR(50),
    "changed_by" VARCHAR(100),
    "timestamp" TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    "previous_value" TEXT,
    "new_value" TEXT,
    "ip_address" VARCHAR(45),
    "user_agent" TEXT,
    "session_id" VARCHAR(255),
    "request_id" VARCHAR(255),
    "log_level" VARCHAR(20),
    "module_name" VARCHAR(100),
    "comment" TEXT
);

CREATE USER "reporting_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "data_entry_user" WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON "customers" TO "reporting_user";
GRANT SELECT ON "invoices" TO "reporting_user";
GRANT SELECT ON "invoice_line_items" TO "reporting_user";
GRANT SELECT ON "audit_logs" TO "reporting_user";

GRANT SELECT, INSERT, UPDATE ON "customers" TO "data_entry_user";
GRANT SELECT, INSERT, UPDATE ON "invoices" TO "data_entry_user";
GRANT SELECT, INSERT, UPDATE ON "invoice_line_items" TO "data_entry_user";

ALTER TABLE "customers" ADD COLUMN "updated_at" TIMESTAMP;
ALTER TABLE "customers" ADD COLUMN "internal_rating" INTEGER;
ALTER TABLE "customers" ADD COLUMN "preferred_language" VARCHAR(10);
ALTER TABLE "customers" ADD COLUMN "last_login" TIMESTAMP;
ALTER TABLE "customers" ADD COLUMN "marketing_opt_in" BOOLEAN DEFAULT FALSE;

ALTER TABLE "invoices" ADD COLUMN "internal_reference" VARCHAR(100);
ALTER TABLE "invoices" ADD COLUMN "attachment_url" VARCHAR(500);
ALTER TABLE "invoices" ADD COLUMN "locked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoices" ADD COLUMN "sent_via" VARCHAR(50);
ALTER TABLE "invoices" ADD COLUMN "template_id" INTEGER;

ALTER TABLE "invoice_line_items" ADD COLUMN "tax_rate" DECIMAL(5, 2);
ALTER TABLE "invoice_line_items" ADD COLUMN "is_taxable" BOOLEAN DEFAULT TRUE;
ALTER TABLE "invoice_line_items" ADD COLUMN "warehouse_location" VARCHAR(100);
ALTER TABLE "invoice_line_items" ADD COLUMN "batch_number" VARCHAR(100);
ALTER TABLE "invoice_line_items" ADD COLUMN "expiry_date" DATE;

ALTER TABLE "audit_logs" ADD COLUMN "correlation_id" VARCHAR(255);
ALTER TABLE "audit_logs" ADD COLUMN "severity" INTEGER;
ALTER TABLE "audit_logs" ADD COLUMN "is_archived" BOOLEAN DEFAULT FALSE;
ALTER TABLE "audit_logs" ADD COLUMN "archived_at" TIMESTAMP;
ALTER TABLE "audit_logs" ADD COLUMN "environment" VARCHAR(50);

ALTER TABLE "customers" ADD COLUMN "region" VARCHAR(100);
ALTER TABLE "customers" ADD COLUMN "sales_rep_id" INTEGER;
ALTER TABLE "customers" ADD COLUMN "account_manager" VARCHAR(100);
ALTER TABLE "customers" ADD COLUMN "credit_limit" DECIMAL(19, 4);
ALTER TABLE "customers" ADD COLUMN "payment_terms" VARCHAR(50);

ALTER TABLE "invoices" ADD COLUMN "parent_invoice_id" INTEGER;
ALTER TABLE "invoices" ADD COLUMN "is_recurring" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoices" ADD COLUMN "recurrence_interval" VARCHAR(50);
ALTER TABLE "invoices" ADD COLUMN "next_occurrence" DATE;
ALTER TABLE "invoices" ADD COLUMN "end_date" DATE;

ALTER TABLE "invoice_line_items" ADD COLUMN "service_date" DATE;
ALTER TABLE "invoice_line_items" ADD COLUMN "project_id" INTEGER;
ALTER TABLE "invoice_line_items" ADD COLUMN "cost_center" VARCHAR(100);
ALTER TABLE "invoice_line_items" ADD COLUMN "gl_code" VARCHAR(100);
ALTER TABLE "invoice_line_items" ADD COLUMN "tax_code" VARCHAR(20);

ALTER TABLE "audit_logs" ADD COLUMN "origin" VARCHAR(100);
ALTER TABLE "audit_logs" ADD COLUMN "application_name" VARCHAR(100);
ALTER TABLE "audit_logs" ADD COLUMN "request_payload" TEXT;
ALTER TABLE "audit_logs" ADD COLUMN "response_payload" TEXT;
ALTER TABLE "audit_logs" ADD COLUMN "processing_time_ms" INTEGER;