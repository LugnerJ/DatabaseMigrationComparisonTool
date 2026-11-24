DROP VIEW IF EXISTS migration_sales_summary;
DROP VIEW IF EXISTS migration_customer_activity;
DROP TABLE IF EXISTS migration_invoice_items;
DROP TABLE IF EXISTS migration_invoices;
DROP TABLE IF EXISTS migration_payments;
DROP TABLE IF EXISTS migration_products;
DROP TABLE IF EXISTS migration_orders;
DROP TABLE IF EXISTS migration_customers;
DROP TABLE IF EXISTS migration_addresses;
DROP TABLE IF EXISTS migration_audit_events;
DROP TABLE IF EXISTS migration_departments;
DROP TABLE IF EXISTS migration_employees;
DROP ROLE IF EXISTS migration_reader;
DROP ROLE IF EXISTS migration_writer;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner NOLOGIN;
CREATE ROLE migration_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE migration_departments (
    department_id bigserial PRIMARY KEY,
    department_code varchar(32) NOT NULL UNIQUE,
    department_name varchar(160) NOT NULL,
    description text,
    budget numeric(18,2) NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE migration_employees (
    employee_id bigserial PRIMARY KEY,
    department_id bigint NOT NULL REFERENCES migration_departments(department_id),
    employee_number varchar(40) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    job_title varchar(160) NOT NULL,
    salary numeric(18,2) NOT NULL DEFAULT 0,
    hire_date date NOT NULL DEFAULT CURRENT_DATE,
    active boolean NOT NULL DEFAULT true,
    metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE migration_audit_events (
    audit_event_id bigserial PRIMARY KEY,
    employee_id bigint REFERENCES migration_employees(employee_id),
    event_type varchar(80) NOT NULL,
    entity_name varchar(160) NOT NULL,
    entity_identifier varchar(160),
    event_payload json,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_ip varchar(64),
    correlation_id uuid
);

CREATE TABLE migration_customers (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(100) NOT NULL UNIQUE,
    customer_name varchar(240) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone varchar(40),
    customer_status varchar(32) NOT NULL DEFAULT 'active',
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at timestamptz,
    notes text
);

CREATE TABLE migration_addresses (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES migration_customers(customer_id) ON DELETE CASCADE,
    address_type varchar(32) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_1 varchar(240) NOT NULL,
    address_line_2 varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE migration_products (
    product_id bigserial PRIMARY KEY,
    product_sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    discontinued boolean NOT NULL DEFAULT false,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE migration_orders (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES migration_customers(customer_id),
    billing_address_id bigint REFERENCES migration_addresses(address_id),
    shipping_address_id bigint REFERENCES migration_addresses(address_id),
    order_number varchar(80) NOT NULL UNIQUE,
    order_status varchar(40) NOT NULL DEFAULT 'pending',
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    placed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    order_notes text
);

CREATE TABLE migration_invoice_items (
    invoice_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES migration_orders(order_id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES migration_products(product_id),
    quantity integer NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    line_discount numeric(18,2) NOT NULL DEFAULT 0,
    line_tax numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    item_description varchar(300),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE migration_invoices (
    invoice_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES migration_orders(order_id),
    invoice_number varchar(80) NOT NULL UNIQUE,
    invoice_status varchar(40) NOT NULL DEFAULT 'issued',
    issue_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date NOT NULL,
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    tax_total numeric(18,2) NOT NULL DEFAULT 0,
    grand_total numeric(18,2) NOT NULL DEFAULT 0,
    amount_paid numeric(18,2) NOT NULL DEFAULT 0,
    balance_due numeric(18,2) NOT NULL DEFAULT 0,
    billing_email varchar(320) NOT NULL,
    invoice_notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE migration_payments (
    payment_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES migration_invoices(invoice_id),
    customer_id bigint NOT NULL REFERENCES migration_customers(customer_id),
    payment_reference varchar(120) NOT NULL UNIQUE,
    payment_method varchar(40) NOT NULL,
    payment_status varchar(40) NOT NULL DEFAULT 'received',
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    processed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    settled_at timestamptz,
    processor_response json,
    payment_notes text
);

CREATE INDEX migration_employees_department_idx
    ON migration_employees (department_id);

CREATE INDEX migration_employees_name_idx
    ON migration_employees (last_name, first_name);

CREATE INDEX migration_audit_events_employee_time_idx
    ON migration_audit_events (employee_id, occurred_at DESC);

CREATE INDEX migration_customers_status_idx
    ON migration_customers (customer_status);

CREATE INDEX migration_addresses_customer_type_idx
    ON migration_addresses (customer_id, address_type);

CREATE INDEX migration_products_category_idx
    ON migration_products (category_name, discontinued);

CREATE INDEX migration_orders_customer_date_idx
    ON migration_orders (customer_id, placed_at DESC);

CREATE INDEX migration_orders_status_date_idx
    ON migration_orders (order_status, placed_at DESC);

CREATE INDEX migration_invoice_items_order_idx
    ON migration_invoice_items (order_id);

CREATE INDEX migration_invoices_status_due_idx
    ON migration_invoices (invoice_status, due_date);

CREATE INDEX migration_payments_invoice_date_idx
    ON migration_payments (invoice_id, processed_at DESC);

CREATE INDEX migration_payments_customer_date_idx
    ON migration_payments (customer_id, processed_at DESC);

CREATE VIEW migration_customer_activity AS
SELECT
    c.customer_id,
    c.external_reference,
    c.customer_name,
    c.email,
    c.customer_status,
    COUNT(DISTINCT o.order_id) AS order_count,
    COALESCE(SUM(o.total_amount), 0::numeric) AS lifetime_order_value,
    MAX(o.placed_at) AS latest_order_at,
    COUNT(DISTINCT p.payment_id) AS payment_count,
    COALESCE(SUM(p.amount), 0::numeric) AS lifetime_payment_value,
    CASE
        WHEN COUNT(DISTINCT o.order_id) = 0 THEN 'inactive'
        WHEN MAX(o.placed_at) < CURRENT_TIMESTAMP - INTERVAL '365 days' THEN 'dormant'
        WHEN COALESCE(SUM(o.total_amount), 0::numeric) >= 10000 THEN 'premium'
        ELSE 'active'
    END AS activity_segment
FROM migration_customers AS c
LEFT JOIN migration_orders AS o
    ON o.customer_id = c.customer_id
LEFT JOIN migration_payments AS p
    ON p.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.external_reference,
    c.customer_name,
    c.email,
    c.customer_status;

CREATE VIEW migration_sales_summary AS
SELECT
    date_trunc('month', o.placed_at)::date AS sales_month,
    p.category_name,
    COUNT(DISTINCT o.order_id) AS order_count,
    COUNT(ii.invoice_item_id) AS item_count,
    SUM(ii.quantity) AS quantity_sold,
    SUM(ii.line_total) AS gross_line_revenue,
    SUM(ii.line_discount) AS total_discounts,
    SUM(ii.line_tax) AS total_tax,
    SUM(ii.line_total - ii.line_discount + ii.line_tax) AS net_revenue,
    AVG(ii.unit_price) AS average_unit_price
FROM migration_orders AS o
JOIN migration_invoice_items AS ii
    ON ii.order_id = o.order_id
JOIN migration_products AS p
    ON p.product_id = ii.product_id
WHERE o.order_status <> 'cancelled'
GROUP BY
    date_trunc('month', o.placed_at)::date,
    p.category_name;

ALTER TABLE migration_departments OWNER TO migration_owner;
ALTER TABLE migration_employees OWNER TO migration_owner;
ALTER TABLE migration_audit_events OWNER TO migration_owner;
ALTER TABLE migration_customers OWNER TO migration_owner;
ALTER TABLE migration_addresses OWNER TO migration_owner;
ALTER TABLE migration_products OWNER TO migration_owner;
ALTER TABLE migration_orders OWNER TO migration_owner;
ALTER TABLE migration_invoice_items OWNER TO migration_owner;
ALTER TABLE migration_invoices OWNER TO migration_owner;
ALTER TABLE migration_payments OWNER TO migration_owner;

GRANT USAGE ON SCHEMA public TO migration_reader;
GRANT USAGE ON SCHEMA public TO migration_writer;

GRANT SELECT ON migration_departments TO migration_reader;
GRANT SELECT ON migration_employees TO migration_reader;
GRANT SELECT ON migration_audit_events TO migration_reader;
GRANT SELECT ON migration_customers TO migration_reader;
GRANT SELECT ON migration_addresses TO migration_reader;
GRANT SELECT ON migration_products TO migration_reader;
GRANT SELECT ON migration_orders TO migration_reader;
GRANT SELECT ON migration_invoice_items TO migration_reader;
GRANT SELECT ON migration_invoices TO migration_reader;
GRANT SELECT ON migration_payments TO migration_reader;
GRANT SELECT ON migration_customer_activity TO migration_reader;
GRANT SELECT ON migration_sales_summary TO migration_reader;

GRANT SELECT, INSERT, UPDATE ON migration_departments TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON migration_employees TO migration_writer;
GRANT SELECT, INSERT ON migration_audit_events TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON migration_customers TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON migration_addresses TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON migration_products TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON migration_orders TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON migration_invoice_items TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON migration_invoices TO migration_writer;
GRANT SELECT, INSERT, UPDATE ON migration_payments TO migration_writer;
GRANT SELECT ON migration_customer_activity TO migration_writer;
GRANT SELECT ON migration_sales_summary TO migration_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_writer;
REVOKE ALL ON migration_audit_events FROM PUBLIC;
REVOKE ALL ON migration_payments FROM PUBLIC;
REVOKE ALL ON migration_invoices FROM PUBLIC;
REVOKE ALL ON migration_orders FROM PUBLIC;
REVOKE ALL ON migration_customers FROM PUBLIC;