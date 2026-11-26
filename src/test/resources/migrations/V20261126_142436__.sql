DROP TABLE IF EXISTS "invoice_line_items";
DROP TABLE IF EXISTS "invoices";
DROP TABLE IF EXISTS "clients";
DROP TABLE IF EXISTS "projects";
DROP TABLE IF EXISTS "employees";
DROP TABLE IF EXISTS "departments";
DROP USER IF EXISTS "app_user_read";
DROP USER IF EXISTS "app_user_write";

CREATE TABLE "departments" (
    "id" SERIAL PRIMARY KEY,
    "name" VARCHAR(255) NOT NULL,
    "location" VARCHAR(255),
    "created_at" TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE "employees" (
    "id" SERIAL PRIMARY KEY,
    "department_id" INTEGER REFERENCES "departments" ("id"),
    "first_name" VARCHAR(255) NOT NULL,
    "last_name" VARCHAR(255) NOT NULL,
    "email" VARCHAR(255) NOT NULL,
    "salary" NUMERIC(15, 2),
    "hire_date" DATE DEFAULT CURRENT_DATE
);

CREATE TABLE "projects" (
    "id" SERIAL PRIMARY KEY,
    "title" VARCHAR(255) NOT NULL,
    "description" TEXT,
    "budget" NUMERIC(15, 2),
    "start_date" DATE,
    "end_date" DATE
);

CREATE TABLE "clients" (
    "id" SERIAL PRIMARY KEY,
    "company_name" VARCHAR(255) NOT NULL,
    "contact_email" VARCHAR(255),
    "tax_id" VARCHAR(50),
    "address_street" VARCHAR(255),
    "address_city" VARCHAR(100),
    "address_zip" VARCHAR(20)
);

CREATE TABLE "invoices" (
    "id" SERIAL PRIMARY KEY,
    "client_id" INTEGER REFERENCES "clients" ("id"),
    "issue_date" DATE NOT NULL,
    "due_date" DATE NOT NULL,
    "total_amount" NUMERIC(15, 2) NOT NULL,
    "status" VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE "invoice_line_items" (
    "id" SERIAL PRIMARY KEY,
    "invoice_id" INTEGER REFERENCES "invoices" ("id"),
    "description" TEXT NOT NULL,
    "quantity" INTEGER NOT NULL,
    "unit_price" NUMERIC(15, 2) NOT NULL,
    "total_price" NUMERIC(15, 2) NOT NULL
);

CREATE USER "app_user_read" WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER "app_user_write" WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO "app_user_read";
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO "app_user_write";
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO "app_user_write";

INSERT INTO "departments" ("name", "location") VALUES ('Engineering', 'Building A'), ('Human Resources', 'Building B'), ('Sales', 'Building C'), ('Marketing', 'Building D'), ('Legal', 'Building E');

INSERT INTO "employees" ("department_id", "first_name", "last_name", "email", "salary") VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000.00), (1, 'Bob', 'Johnson', 'bob@company.com', 88000.00), (2, 'Charlie', 'Davis', 'charlie@company.com', 75000.00), (3, 'Diana', 'Evans', 'diana@company.com', 82000.00), (4, 'Edward', 'Miller', 'edward@company.com', 70000.00);

INSERT INTO "projects" ("title", "description", "budget") VALUES ('Migration Project', 'Database migration to PostgreSQL 16', 50000.00), ('UI Overhaul', 'Modernizing the internal portal', 30000.00), ('Security Audit', 'Comprehensive audit of systems', 25000.00);

INSERT INTO "clients" ("company_name", "contact_email", "address_city") VALUES ('TechCorp', 'contact@techcorp.com', 'New York'), ('DataSystems', 'info@datasystems.io', 'San Francisco'), ('BuildIt', 'support@buildit.com', 'Chicago');

INSERT INTO "invoices" ("client_id", "issue_date", "due_date", "total_amount") VALUES (1, '2023-10-01', '2023-11-01', 5000.00), (2, '2023-10-05', '2023-11-05', 1200.50), (3, '2023-10-10', '2023-11-10', 8900.00);

INSERT INTO "invoice_line_items" ("invoice_id", "description", "quantity", "unit_price", "total_price") VALUES (1, 'Server Hosting', 1, 5000.00, 5000.00), (2, 'Domain Registration', 2, 600.25, 1200.50), (3, 'Software Consulting', 10, 890.00, 8900.00);

ALTER TABLE "employees" ADD COLUMN "phone_number" VARCHAR(20);
ALTER TABLE "projects" ADD COLUMN "priority" INTEGER DEFAULT 1;
ALTER TABLE "clients" ADD COLUMN "active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "invoices" ADD COLUMN "internal_notes" TEXT;
ALTER TABLE "departments" ADD COLUMN "manager_id" INTEGER;
ALTER TABLE "invoice_line_items" ADD COLUMN "tax_rate" NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE "employees" ADD COLUMN "office_room" VARCHAR(10);
ALTER TABLE "projects" ADD COLUMN "owner_id" INTEGER;
ALTER TABLE "clients" ADD COLUMN "created_at" TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE "invoices" ADD COLUMN "currency" VARCHAR(3) DEFAULT 'USD';
ALTER TABLE "invoice_line_items" ADD COLUMN "discount" NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE "employees" ADD COLUMN "is_remote" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "tags" VARCHAR(100);
ALTER TABLE "clients" ADD COLUMN "website" VARCHAR(255);
ALTER TABLE "invoices" ADD COLUMN "payment_method" VARCHAR(50);
ALTER TABLE "invoice_line_items" ADD COLUMN "category" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "emergency_contact" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "is_completed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "clients" ADD COLUMN "rating" INTEGER DEFAULT 3;
ALTER TABLE "invoices" ADD COLUMN "sent_at" TIMESTAMP;
ALTER TABLE "invoice_line_items" ADD COLUMN "is_taxable" BOOLEAN DEFAULT TRUE;
ALTER TABLE "employees" ADD COLUMN "job_title" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "milestones" TEXT;
ALTER TABLE "clients" ADD COLUMN "industry" VARCHAR(100);
ALTER TABLE "invoices" ADD COLUMN "reminder_sent" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoice_line_items" ADD COLUMN "sku" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "vacation_days" INTEGER DEFAULT 20;
ALTER TABLE "projects" ADD COLUMN "risk_level" VARCHAR(20);
ALTER TABLE "clients" ADD COLUMN "notes" TEXT;
ALTER TABLE "invoices" ADD COLUMN "paid_at" TIMESTAMP;
ALTER TABLE "invoice_line_items" ADD COLUMN "weight" NUMERIC(10, 2);
ALTER TABLE "employees" ADD COLUMN "last_performance_review" DATE;
ALTER TABLE "projects" ADD COLUMN "documentation_url" VARCHAR(500);
ALTER TABLE "clients" ADD COLUMN "annual_revenue" NUMERIC(20, 2);
ALTER TABLE "invoices" ADD COLUMN "is_void" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoice_line_items" ADD COLUMN "expiry_date" DATE;
ALTER TABLE "employees" ADD COLUMN "secondary_email" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "version" VARCHAR(20);
ALTER TABLE "clients" ADD COLUMN "shipping_address" TEXT;
ALTER TABLE "invoices" ADD COLUMN "late_fee" NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE "invoice_line_items" ADD COLUMN "warehouse_location" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "is_contractor" BOOLEAN DEFAULT FALSE;
ALTER TABLE "projects" ADD COLUMN "client_representative" VARCHAR(255);
ALTER TABLE "clients" ADD COLUMN "account_manager_id" INTEGER;
ALTER TABLE "invoices" ADD COLUMN "terms_and_conditions" TEXT;
ALTER TABLE "invoice_line_items" ADD COLUMN "return_policy" TEXT;
ALTER TABLE "employees" ADD COLUMN "bank_account" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "external_id" VARCHAR(100);
ALTER TABLE "clients" ADD COLUMN "parent_company" VARCHAR(255);
ALTER TABLE "invoices" ADD COLUMN "is_recurring" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoice_line_items" ADD COLUMN "batch_number" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "certifications" TEXT;
ALTER TABLE "projects" ADD COLUMN "phase" VARCHAR(50);
ALTER TABLE "clients" ADD COLUMN "logo_url" VARCHAR(500);
ALTER TABLE "invoices" ADD COLUMN "tax_id_snapshot" VARCHAR(50);
ALTER TABLE "invoice_line_items" ADD COLUMN "assembly_required" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "github_handle" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "budget_status" VARCHAR(20);
ALTER TABLE "clients" ADD COLUMN "is_prospect" BOOLEAN DEFAULT TRUE;
ALTER TABLE "invoices" ADD COLUMN "invoice_template_id" INTEGER;
ALTER TABLE "invoice_line_items" ADD COLUMN "warranty_period_months" INTEGER;
ALTER TABLE "employees" ADD COLUMN "linkedin_profile" VARCHAR(500);
ALTER TABLE "projects" ADD COLUMN "jira_board_id" VARCHAR(100);
ALTER TABLE "clients" ADD COLUMN "timezone" VARCHAR(50);
ALTER TABLE "invoices" ADD COLUMN "discount_code" VARCHAR(50);
ALTER TABLE "invoice_line_items" ADD COLUMN "custom_attributes" TEXT;
ALTER TABLE "employees" ADD COLUMN "slack_id" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "slack_channel" VARCHAR(100);
ALTER TABLE "clients" ADD COLUMN "billing_cycle" VARCHAR(50);
ALTER TABLE "invoices" ADD COLUMN "reference_number" VARCHAR(100);
ALTER TABLE "invoice_line_items" ADD COLUMN "priority_sequence" INTEGER;
ALTER TABLE "employees" ADD COLUMN "avatar_url" VARCHAR(500);
ALTER TABLE "projects" ADD COLUMN "is_confidential" BOOLEAN DEFAULT FALSE;
ALTER TABLE "clients" ADD COLUMN "language_code" VARCHAR(10);
ALTER TABLE "invoices" ADD COLUMN "sent_via_email" BOOLEAN DEFAULT TRUE;
ALTER TABLE "invoice_line_items" ADD COLUMN "original_id" INTEGER;
ALTER TABLE "employees" ADD COLUMN "is_active" BOOLEAN DEFAULT TRUE;
ALTER TABLE "projects" ADD COLUMN "kpi_target" VARCHAR(255);
ALTER TABLE "clients" ADD COLUMN "partner_level" VARCHAR(50);
ALTER TABLE "invoices" ADD COLUMN "auto_pay_enabled" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoice_line_items" ADD COLUMN "is_promotional" BOOLEAN DEFAULT FALSE;
ALTER TABLE "employees" ADD COLUMN "timezone" VARCHAR(50);
ALTER TABLE "projects" ADD COLUMN "sprint_duration_days" INTEGER;
ALTER TABLE "clients" ADD COLUMN "data_processing_agreement" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoices" ADD COLUMN "last_modified_at" TIMESTAMP;
ALTER TABLE "invoice_line_items" ADD COLUMN "measurement_unit" VARCHAR(20);
ALTER TABLE "employees" ADD COLUMN "clearance_level" INTEGER DEFAULT 0;
ALTER TABLE "projects" ADD COLUMN "is_internal" BOOLEAN DEFAULT TRUE;
ALTER TABLE "clients" ADD COLUMN "lead_source" VARCHAR(100);
ALTER TABLE "invoices" ADD COLUMN "payment_gateway" VARCHAR(100);
ALTER TABLE "invoice_line_items" ADD COLUMN "inventory_trackable" BOOLEAN DEFAULT TRUE;
ALTER TABLE "employees" ADD COLUMN "work_laptop_serial" VARCHAR(100);
ALTER TABLE "projects" ADD COLUMN "status_report_url" VARCHAR(500);
ALTER TABLE "clients" ADD COLUMN "vat_number" VARCHAR(50);
ALTER TABLE "invoices" ADD COLUMN "partial_payment_allowed" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoice_line_items" ADD COLUMN "tax_exemption_code" VARCHAR(50);
ALTER TABLE "employees" ADD COLUMN "emergency_email" VARCHAR(255);
ALTER TABLE "projects" ADD COLUMN "estimated_hours" NUMERIC(10, 2);
ALTER TABLE "clients" ADD COLUMN "client_type" VARCHAR(50);
ALTER TABLE "invoices" ADD COLUMN "is_corrected" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoice_line_items" ADD COLUMN "bundle_id" INTEGER;
ALTER TABLE "employees" ADD COLUMN "exit_date" DATE;
ALTER TABLE "projects" ADD COLUMN "quality_assurance_lead" VARCHAR(255);
ALTER TABLE "clients" ADD COLUMN "is_blocked" BOOLEAN DEFAULT FALSE;
ALTER TABLE "invoices" ADD COLUMN "export_format" VARCHAR(10);
ALTER TABLE "invoice_line_items" ADD COLUMN "is_manual_entry" BOOLEAN DEFAULT TRUE