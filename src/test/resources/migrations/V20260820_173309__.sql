DROP VIEW IF EXISTS migration_customer_summary;
DROP TABLE IF EXISTS migration_audit_log;
DROP TABLE IF EXISTS migration_invoice_items;
DROP TABLE IF EXISTS migration_invoices;
DROP TABLE IF EXISTS migration_products;
DROP TABLE IF EXISTS migration_customers;
DROP TABLE IF EXISTS migration_departments;
DROP TABLE IF EXISTS migration_employees;
DROP SEQUENCE IF EXISTS migration_audit_log_id_seq;
DROP SEQUENCE IF EXISTS migration_invoice_items_id_seq;
DROP SEQUENCE IF EXISTS migration_invoices_id_seq;
DROP SEQUENCE IF EXISTS migration_products_id_seq;
DROP SEQUENCE IF EXISTS migration_customers_id_seq;
DROP SEQUENCE IF EXISTS migration_departments_id_seq;
DROP SEQUENCE IF EXISTS migration_employees_id_seq;
DROP ROLE IF EXISTS migration_app;
DROP ROLE IF EXISTS migration_reporting;
DROP ROLE IF EXISTS migration_auditor;
CREATE ROLE migration_app LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_reporting LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_auditor LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SEQUENCE migration_employees_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    CACHE 20;
CREATE SEQUENCE migration_departments_id_seq
    AS bigint
    START WITH 100
    INCREMENT BY 1
    MINVALUE 1
    CACHE 20;
CREATE SEQUENCE migration_customers_id_seq
    AS bigint
    START WITH 10000
    INCREMENT BY 1
    MINVALUE 1
    CACHE 50;
CREATE SEQUENCE migration_products_id_seq
    AS bigint
    START WITH 50000
    INCREMENT BY 1
    MINVALUE 1
    CACHE 50;
CREATE SEQUENCE migration_invoices_id_seq
    AS bigint
    START WITH 90000
    INCREMENT BY 1
    MINVALUE 1
    CACHE 50;
CREATE SEQUENCE migration_invoice_items_id_seq
    AS bigint
    START WITH 120000
    INCREMENT BY 1
    MINVALUE 1
    CACHE 50;
CREATE SEQUENCE migration_audit_log_id_seq
    AS bigint
    START WITH 200000
    INCREMENT BY 1
    MINVALUE 1
    CACHE 100;
CREATE TABLE migration_departments (
    department_id bigint NOT NULL DEFAULT nextval('migration_departments_id_seq'),
    department_code varchar(30) NOT NULL,
    department_name varchar(150) NOT NULL,
    parent_department_id bigint,
    cost_center numeric(12,2) NOT NULL DEFAULT 0,
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_departments_pk PRIMARY KEY (department_id),
    CONSTRAINT migration_departments_code_uq UNIQUE (department_code),
    CONSTRAINT migration_departments_name_uq UNIQUE (department_name),
    CONSTRAINT migration_departments_cost_ck CHECK (cost_center >= 0)
);
CREATE TABLE migration_employees (
    employee_id bigint NOT NULL DEFAULT nextval('migration_employees_id_seq'),
    department_id bigint NOT NULL,
    employee_number varchar(40) NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL,
    employment_status varchar(30) NOT NULL DEFAULT 'active',
    annual_salary numeric(14,2) NOT NULL DEFAULT 0,
    hired_on date NOT NULL DEFAULT CURRENT_DATE,
    terminated_on date,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_employees_pk PRIMARY KEY (employee_id),
    CONSTRAINT migration_employees_number_uq UNIQUE (employee_number),
    CONSTRAINT migration_employees_email_uq UNIQUE (email),
    CONSTRAINT migration_employees_salary_ck CHECK (annual_salary >= 0),
    CONSTRAINT migration_employees_status_ck CHECK (employment_status IN ('active','leave','terminated')),
    CONSTRAINT migration_employees_dates_ck CHECK (terminated_on IS NULL OR terminated_on >= hired_on),
    CONSTRAINT migration_employees_department_fk FOREIGN KEY (department_id)
        REFERENCES migration_departments (department_id)
);
CREATE TABLE migration_customers (
    customer_id bigint NOT NULL DEFAULT nextval('migration_customers_id_seq'),
    external_reference varchar(80) NOT NULL,
    legal_name varchar(220) NOT NULL,
    trading_name varchar(220),
    email varchar(320),
    phone varchar(60),
    billing_address jsonb NOT NULL DEFAULT '{}'::jsonb,
    customer_status varchar(25) NOT NULL DEFAULT 'prospect',
    credit_limit numeric(14,2) NOT NULL DEFAULT 0,
    registered_on date NOT NULL DEFAULT CURRENT_DATE,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    tags text[] NOT NULL DEFAULT ARRAY[]::text[],
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_customers_pk PRIMARY KEY (customer_id),
    CONSTRAINT migration_customers_reference_uq UNIQUE (external_reference),
    CONSTRAINT migration_customers_credit_ck CHECK (credit_limit >= 0),
    CONSTRAINT migration_customers_status_ck CHECK (customer_status IN ('prospect','active','suspended','closed')),
    CONSTRAINT migration_customers_currency_ck CHECK (preferred_currency ~ '^[A-Z]{3}$')
);
CREATE TABLE migration_products (
    product_id bigint NOT NULL DEFAULT nextval('migration_products_id_seq'),
    sku varchar(80) NOT NULL,
    product_name varchar(220) NOT NULL,
    product_description text,
    category varchar(100) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(6,3) NOT NULL DEFAULT 0,
    inventory_quantity numeric(14,3) NOT NULL DEFAULT 0,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_products_pk PRIMARY KEY (product_id),
    CONSTRAINT migration_products_sku_uq UNIQUE (sku),
    CONSTRAINT migration_products_price_ck CHECK (unit_price >= 0),
    CONSTRAINT migration_products_tax_ck CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT migration_products_inventory_ck CHECK (inventory_quantity >= 0)
);
CREATE TABLE migration_invoices (
    invoice_id bigint NOT NULL DEFAULT nextval('migration_invoices_id_seq'),
    customer_id bigint NOT NULL,
    invoice_number varchar(60) NOT NULL,
    invoice_status varchar(25) NOT NULL DEFAULT 'draft',
    issue_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date NOT NULL DEFAULT CURRENT_DATE,
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    tax_total numeric(14,2) NOT NULL DEFAULT 0,
    discount_total numeric(14,2) NOT NULL DEFAULT 0,
    grand_total numeric(14,2) NOT NULL DEFAULT 0,
    currency char(3) NOT NULL DEFAULT 'USD',
    notes text,
    created_by bigint,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_invoices_pk PRIMARY KEY (invoice_id),
    CONSTRAINT migration_invoices_number_uq UNIQUE (invoice_number),
    CONSTRAINT migration_invoices_customer_fk FOREIGN KEY (customer_id)
        REFERENCES migration_customers (customer_id),
    CONSTRAINT migration_invoices_creator_fk FOREIGN KEY (created_by)
        REFERENCES migration_employees (employee_id),
    CONSTRAINT migration_invoices_status_ck CHECK (invoice_status IN ('draft','issued','partially_paid','paid','void')),
    CONSTRAINT migration_invoices_dates_ck CHECK (due_date >= issue_date),
    CONSTRAINT migration_invoices_amounts_ck CHECK (subtotal >= 0 AND tax_total >= 0 AND discount_total >= 0 AND grand_total >= 0),
    CONSTRAINT migration_invoices_currency_ck CHECK (currency ~ '^[A-Z]{3}$')
);
CREATE TABLE migration_invoice_items (
    invoice_item_id bigint NOT NULL DEFAULT nextval('migration_invoice_items_id_seq'),
    invoice_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    description varchar(500) NOT NULL,
    quantity numeric(14,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(6,3) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_invoice_items_pk PRIMARY KEY (invoice_item_id),
    CONSTRAINT migration_invoice_items_line_uq UNIQUE (invoice_id, line_number),
    CONSTRAINT migration_invoice_items_invoice_fk FOREIGN KEY (invoice_id)
        REFERENCES migration_invoices (invoice_id),
    CONSTRAINT migration_invoice_items_product_fk FOREIGN KEY (product_id)
        REFERENCES migration_products (product_id),
    CONSTRAINT migration_invoice_items_quantity_ck CHECK (quantity > 0),
    CONSTRAINT migration_invoice_items_price_ck CHECK (unit_price >= 0),
    CONSTRAINT migration_invoice_items_tax_ck CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT migration_invoice_items_discount_ck CHECK (discount_amount >= 0),
    CONSTRAINT migration_invoice_items_total_ck CHECK (line_total >= 0)
);
CREATE TABLE migration_audit_log (
    audit_id bigint NOT NULL DEFAULT nextval('migration_audit_log_id_seq'),
    actor_employee_id bigint,
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(180) NOT NULL,
    action_name varchar(40) NOT NULL,
    previous_values jsonb NOT NULL DEFAULT '{}'::jsonb,
    new_values jsonb NOT NULL DEFAULT '{}'::jsonb,
    request_context jsonb NOT NULL DEFAULT '{}'::jsonb,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT migration_audit_log_pk PRIMARY KEY (audit_id),
    CONSTRAINT migration_audit_log_actor_fk FOREIGN KEY (actor_employee_id)
        REFERENCES migration_employees (employee_id),
    CONSTRAINT migration_audit_log_action_ck CHECK (action_name IN ('insert','update','delete','login','export'))
);
CREATE INDEX migration_departments_parent_idx
    ON migration_departments (parent_department_id);
CREATE INDEX migration_employees_department_status_idx
    ON migration_employees (department_id, employment_status);
CREATE INDEX migration_employees_name_idx
    ON migration_employees (last_name, first_name);
CREATE INDEX migration_customers_status_created_idx
    ON migration_customers (customer_status, created_at DESC);
CREATE INDEX migration_customers_email_lower_idx
    ON migration_customers (lower(email));
CREATE INDEX migration_products_category_active_idx
    ON migration_products (category, is_active);
CREATE INDEX migration_products_attributes_idx
    ON migration_products USING gin (attributes);
CREATE INDEX migration_invoices_customer_date_idx
    ON migration_invoices (customer_id, issue_date DESC);
CREATE INDEX migration_invoices_status_due_idx
    ON migration_invoices (invoice_status, due_date);
CREATE INDEX migration_invoice_items_invoice_idx
    ON migration_invoice_items (invoice_id);
CREATE INDEX migration_audit_log_entity_time_idx
    ON migration_audit_log (entity_name, entity_identifier, occurred_at DESC);
CREATE VIEW migration_customer_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.legal_name,
    c.customer_status,
    COUNT(DISTINCT i.invoice_id) AS invoice_count,
    COALESCE(SUM(i.grand_total), 0::numeric) AS invoiced_total,
    COALESCE(SUM(CASE WHEN i.invoice_status IN ('issued','partially_paid') THEN i.grand_total ELSE 0::numeric END), 0::numeric) AS outstanding_total,
    MAX(i.issue_date) AS latest_invoice_date
FROM migration_customers AS c
LEFT JOIN migration_invoices AS i
    ON i.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.legal_name,
    c.customer_status;
REVOKE ALL ON TABLE migration_departments FROM PUBLIC;
REVOKE ALL ON TABLE migration_employees FROM PUBLIC;
REVOKE ALL ON TABLE migration_customers FROM PUBLIC;
REVOKE ALL ON TABLE migration_products FROM PUBLIC;
REVOKE ALL ON TABLE migration_invoices FROM PUBLIC;
REVOKE ALL ON TABLE migration_invoice_items FROM PUBLIC;
REVOKE ALL ON TABLE migration_audit_log FROM PUBLIC;
REVOKE ALL ON TABLE migration_customer_summary FROM PUBLIC;
GRANT USAGE ON SEQUENCE migration_customers_id_seq TO migration_app;
GRANT USAGE ON SEQUENCE migration_products_id_seq TO migration_app;
GRANT USAGE ON SEQUENCE migration_invoices_id_seq TO migration_app;
GRANT USAGE ON SEQUENCE migration_invoice_items_id_seq TO migration_app;
GRANT SELECT, INSERT, UPDATE ON migration_customers TO migration_app;
GRANT SELECT, INSERT, UPDATE ON migration_products TO migration_app;
GRANT SELECT, INSERT, UPDATE ON migration_invoices TO migration_app;
GRANT SELECT, INSERT, UPDATE ON migration_invoice_items TO migration_app;
GRANT SELECT ON migration_departments TO migration_app;
GRANT SELECT ON migration_employees TO migration_app;
GRANT INSERT ON migration_audit_log TO migration_app;
GRANT SELECT ON migration_customer_summary TO migration_reporting;
GRANT SELECT ON migration_departments TO migration_reporting;
GRANT SELECT ON migration_employees TO migration_reporting;
GRANT SELECT ON migration_customers TO migration_reporting;
GRANT SELECT ON migration_products TO migration_reporting;
GRANT SELECT ON migration_invoices TO migration_reporting;
GRANT SELECT ON migration_invoice_items TO migration_reporting;
GRANT SELECT ON migration_audit_log TO migration_auditor;
GRANT SELECT ON migration_customer_summary TO migration_auditor;
GRANT SELECT ON migration_invoices TO migration_auditor;
GRANT SELECT ON migration_invoice_items TO migration_auditor;
GRANT USAGE, SELECT ON SEQUENCE migration_audit_log_id_seq TO migration_app;
GRANT USAGE ON SCHEMA public TO migration_app;
GRANT USAGE ON SCHEMA public TO migration_reporting;
GRANT USAGE ON SCHEMA public TO migration_auditor;