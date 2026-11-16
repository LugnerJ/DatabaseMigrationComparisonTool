DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS invoice_line;
DROP TABLE IF EXISTS invoice;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS department;
DROP INDEX IF EXISTS idx_audit_event_created_at;
DROP INDEX IF EXISTS idx_invoice_customer_status;
DROP INDEX IF EXISTS idx_invoice_line_invoice_product;
DROP INDEX IF EXISTS idx_product_department_active;
DROP INDEX IF EXISTS idx_customer_email_lower;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE department (
    department_id bigserial PRIMARY KEY,
    department_code varchar(32) NOT NULL,
    department_name varchar(160) NOT NULL,
    description text,
    budget_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_department_code UNIQUE (department_code),
    CONSTRAINT uq_department_name UNIQUE (department_name),
    CONSTRAINT ck_department_budget_nonnegative CHECK (budget_amount >= 0.00)
);

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(80) NOT NULL,
    email varchar(320) NOT NULL,
    display_name varchar(240) NOT NULL,
    phone_number varchar(40),
    billing_address text,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    account_status varchar(24) NOT NULL DEFAULT 'active',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0.00,
    marketing_consent boolean NOT NULL DEFAULT false,
    registered_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at timestamp with time zone,
    CONSTRAINT uq_customer_external_reference UNIQUE (external_reference),
    CONSTRAINT ck_customer_email_not_blank CHECK (length(btrim(email)) > 3),
    CONSTRAINT ck_customer_display_name_not_blank CHECK (length(btrim(display_name)) > 0),
    CONSTRAINT ck_customer_credit_limit_nonnegative CHECK (credit_limit >= 0.00),
    CONSTRAINT ck_customer_status CHECK (account_status IN ('active', 'inactive', 'suspended', 'prospect')),
    CONSTRAINT ck_customer_currency CHECK (preferred_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    department_id bigint NOT NULL,
    sku varchar(64) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(18,2) NOT NULL,
    cost_price numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    available_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    launched_at date,
    discontinued_at date,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_product_department
        FOREIGN KEY (department_id)
        REFERENCES department (department_id)
        ON UPDATE CASCADE,
    CONSTRAINT uq_product_sku UNIQUE (sku),
    CONSTRAINT ck_product_name_not_blank CHECK (length(btrim(product_name)) > 0),
    CONSTRAINT ck_product_unit_price_positive CHECK (unit_price >= 0.00),
    CONSTRAINT ck_product_cost_price_nonnegative CHECK (cost_price >= 0.00),
    CONSTRAINT ck_product_tax_rate_range CHECK (tax_rate >= 0.0000 AND tax_rate <= 100.0000),
    CONSTRAINT ck_product_available_quantity_nonnegative CHECK (available_quantity >= 0),
    CONSTRAINT ck_product_reorder_threshold_nonnegative CHECK (reorder_threshold >= 0),
    CONSTRAINT ck_product_dates_ordered CHECK (discontinued_at IS NULL OR launched_at IS NULL OR discontinued_at >= launched_at)
);

CREATE TABLE invoice (
    invoice_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    invoice_number varchar(48) NOT NULL,
    invoice_status varchar(24) NOT NULL DEFAULT 'draft',
    issued_at timestamp with time zone,
    due_at timestamp with time zone,
    paid_at timestamp with time zone,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    notes text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_invoice_customer
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id)
        ON UPDATE CASCADE,
    CONSTRAINT uq_invoice_number UNIQUE (invoice_number),
    CONSTRAINT ck_invoice_status CHECK (invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue')),
    CONSTRAINT ck_invoice_currency CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT ck_invoice_subtotal_nonnegative CHECK (subtotal_amount >= 0.00),
    CONSTRAINT ck_invoice_discount_nonnegative CHECK (discount_amount >= 0.00),
    CONSTRAINT ck_invoice_tax_nonnegative CHECK (tax_amount >= 0.00),
    CONSTRAINT ck_invoice_total_nonnegative CHECK (total_amount >= 0.00),
    CONSTRAINT ck_invoice_due_after_issue CHECK (due_at IS NULL OR issued_at IS NULL OR due_at >= issued_at),
    CONSTRAINT ck_invoice_paid_after_issue CHECK (paid_at IS NULL OR issued_at IS NULL OR paid_at >= issued_at)
);

CREATE TABLE invoice_line (
    invoice_line_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    quantity numeric(14,3) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    line_subtotal numeric(18,2) NOT NULL,
    line_discount numeric(18,2) NOT NULL DEFAULT 0.00,
    line_tax numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL,
    description text,
    CONSTRAINT fk_invoice_line_invoice
        FOREIGN KEY (invoice_id)
        REFERENCES invoice (invoice_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT fk_invoice_line_product
        FOREIGN KEY (product_id)
        REFERENCES product (product_id)
        ON UPDATE CASCADE,
    CONSTRAINT uq_invoice_line_number UNIQUE (invoice_id, line_number),
    CONSTRAINT ck_invoice_line_number_positive CHECK (line_number > 0),
    CONSTRAINT ck_invoice_line_quantity_positive CHECK (quantity > 0.000),
    CONSTRAINT ck_invoice_line_unit_price_nonnegative CHECK (unit_price >= 0.00),
    CONSTRAINT ck_invoice_line_discount_rate_range CHECK (discount_rate >= 0.0000 AND discount_rate <= 100.0000),
    CONSTRAINT ck_invoice_line_tax_rate_range CHECK (tax_rate >= 0.0000 AND tax_rate <= 100.0000),
    CONSTRAINT ck_invoice_line_subtotal_nonnegative CHECK (line_subtotal >= 0.00),
    CONSTRAINT ck_invoice_line_discount_nonnegative CHECK (line_discount >= 0.00),
    CONSTRAINT ck_invoice_line_tax_nonnegative CHECK (line_tax >= 0.00),
    CONSTRAINT ck_invoice_line_total_nonnegative CHECK (line_total >= 0.00)
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    event_identifier uuid NOT NULL DEFAULT uuid_in(md5(random()::text || clock_timestamp()::text)::cstring),
    entity_name varchar(128) NOT NULL,
    entity_identifier varchar(128) NOT NULL,
    action_name varchar(64) NOT NULL,
    actor_name varchar(128) NOT NULL DEFAULT CURRENT_USER,
    event_payload text,
    source_ip_address varchar(64),
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_audit_event_identifier UNIQUE (event_identifier),
    CONSTRAINT ck_audit_entity_name_not_blank CHECK (length(btrim(entity_name)) > 0),
    CONSTRAINT ck_audit_action_name_not_blank CHECK (length(btrim(action_name)) > 0)
);

CREATE INDEX idx_customer_email_lower
    ON customer (lower(email));

CREATE INDEX idx_product_department_active
    ON product (department_id, active, product_name);

CREATE INDEX idx_invoice_customer_status
    ON invoice (customer_id, invoice_status, due_at);

CREATE INDEX idx_invoice_line_invoice_product
    ON invoice_line (invoice_id, product_id);

CREATE INDEX idx_audit_event_created_at
    ON audit_event (created_at DESC);

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_owner;

GRANT SELECT ON department TO app_reader;
GRANT SELECT ON customer TO app_reader;
GRANT SELECT ON product TO app_reader;
GRANT SELECT ON invoice TO app_reader;
GRANT SELECT ON invoice_line TO app_reader;
GRANT SELECT ON audit_event TO app_reader;

GRANT SELECT, INSERT, UPDATE ON department TO app_writer;
GRANT SELECT, INSERT, UPDATE ON customer TO app_writer;
GRANT SELECT, INSERT, UPDATE ON product TO app_writer;
GRANT SELECT, INSERT, UPDATE ON invoice TO app_writer;
GRANT SELECT, INSERT, UPDATE ON invoice_line TO app_writer;
GRANT SELECT, INSERT ON audit_event TO app_writer;

GRANT ALL PRIVILEGES ON department TO app_owner;
GRANT ALL PRIVILEGES ON customer TO app_owner;
GRANT ALL PRIVILEGES ON product TO app_owner;
GRANT ALL PRIVILEGES ON invoice TO app_owner;
GRANT ALL PRIVILEGES ON invoice_line TO app_owner;
GRANT ALL PRIVILEGES ON audit_event TO app_owner;

GRANT USAGE, SELECT ON SEQUENCE department_department_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE product_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE invoice_invoice_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE invoice_line_invoice_line_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_event_audit_event_id_seq TO app_writer;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE department_department_id_seq TO app_owner;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE customer_customer_id_seq TO app_owner;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE product_product_id_seq TO app_owner;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE invoice_invoice_id_seq TO app_owner;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE invoice_line_invoice_line_id_seq TO app_owner;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_event_audit_event_id_seq TO app_owner;

REVOKE DELETE ON department FROM app_writer;
REVOKE DELETE ON customer FROM app_writer;
REVOKE DELETE ON product FROM app_writer;
REVOKE DELETE ON invoice FROM app_writer;
REVOKE DELETE ON invoice_line FROM app_writer;
REVOKE DELETE ON audit_event FROM app_writer;

REVOKE ALL PRIVILEGES ON audit_event FROM app_reader;
GRANT SELECT (audit_event_id, entity_name, entity_identifier, action_name, actor_name, created_at)
    ON audit_event TO app_reader;

INSERT INTO department
    (department_code, department_name, description, budget_amount)
VALUES
    ('OPS', 'Operations', 'Core operational functions and internal service delivery.', 250000.00),
    ('SALES', 'Sales', 'Commercial activity, account development, and customer growth.', 400000.00),
    ('TECH', 'Technology', 'Engineering, infrastructure, security, and technical research.', 750000.00);

INSERT INTO customer
    (external_reference, email, display_name, preferred_currency, account_status, credit_limit)
VALUES
    ('CUST-000001', 'operations@example.com', 'Example Operations Company', 'USD', 'active', 50000.00),
    ('CUST-000002', 'finance@example.com', 'Example Finance Group', 'USD', 'active', 125000.00);

INSERT INTO product
    (department_id, sku, product_name, product_description, unit_price, cost_price, tax_rate, available_quantity, reorder_threshold, launched_at)
SELECT
    d.department_id,
    p.sku,
    p.product_name,
    p.product_description,
    p.unit_price,
    p.cost_price,
    p.tax_rate,
    p.available_quantity,
    p.reorder_threshold,
    p.launched_at
FROM department AS d
JOIN (
    VALUES
        ('OPS', 'OPS-SVC-001', 'Operational Support Package', 'Recurring operational support and service coordination.', 1250.00::numeric, 700.00::numeric, 8.2500::numeric, 100, 10, DATE '2024-01-01'),
        ('SALES', 'SAL-ANA-001', 'Revenue Analytics Package', 'Periodic commercial reporting, forecasting, and account analysis.', 2400.00::numeric, 900.00::numeric, 8.2500::numeric, 75, 8, DATE '2024-02-15'),
        ('TECH', 'TEC-PLT-001', 'Platform Engineering Package', 'Technical platform design, implementation, and maintenance services.', 4800.00::numeric, 1800.00::numeric, 8.2500::numeric, 40, 5, DATE '2024-03-01')
) AS p(
    department_code,
    sku,
    product_name,
    product_description,
    unit_price,
    cost_price,
    tax_rate,
    available_quantity,
    reorder_threshold,
    launched_at
)
    ON p.department_code = d.department_code;