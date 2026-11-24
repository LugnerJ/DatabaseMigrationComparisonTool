DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS product_reviews;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS migration_operator;

CREATE USER app_readonly
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE USER app_writer
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE USER app_admin
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    CREATEROLE
    INHERIT
    NOREPLICATION;

CREATE USER migration_operator
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    SUPERUSER
    CREATEDB
    CREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_code VARCHAR(30) NOT NULL UNIQUE,
    department_name VARCHAR(160) NOT NULL UNIQUE,
    description TEXT,
    annual_budget NUMERIC(16, 2) NOT NULL DEFAULT 0,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT NOT NULL
        REFERENCES departments(department_id)
        ON DELETE RESTRICT,
    employee_number VARCHAR(40) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    job_title VARCHAR(160) NOT NULL,
    salary NUMERIC(14, 2) NOT NULL DEFAULT 0,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    manager_id BIGINT
        REFERENCES employees(employee_id)
        ON DELETE RESTRICT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    metadata JSONB NOT NULL DEFAULT '{}'::JSONB,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    customer_number VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(240) NOT NULL,
    display_name VARCHAR(240) NOT NULL,
    email VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    tax_identifier VARCHAR(80),
    credit_limit NUMERIC(14, 2) NOT NULL DEFAULT 0,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    customer_attributes JSONB NOT NULL DEFAULT '{}'::JSONB,
    registered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL
        REFERENCES customers(customer_id)
        ON DELETE RESTRICT,
    address_type VARCHAR(30) NOT NULL,
    recipient_name VARCHAR(240) NOT NULL,
    address_line_one VARCHAR(240) NOT NULL,
    address_line_two VARCHAR(240),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(40) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT
        REFERENCES categories(category_id)
        ON DELETE RESTRICT,
    category_code VARCHAR(60) NOT NULL UNIQUE,
    category_name VARCHAR(160) NOT NULL,
    category_description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    category_metadata JSONB NOT NULL DEFAULT '{}'::JSONB,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL
        REFERENCES categories(category_id)
        ON DELETE RESTRICT,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14, 2) NOT NULL,
    cost_price NUMERIC(14, 2) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(7, 4) NOT NULL DEFAULT 0,
    inventory_quantity NUMERIC(14, 3) NOT NULL DEFAULT 0,
    reorder_threshold NUMERIC(14, 3) NOT NULL DEFAULT 0,
    weight_grams NUMERIC(12, 3),
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    product_attributes JSONB NOT NULL DEFAULT '{}'::JSONB,
    search_terms TEXT[],
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL
        REFERENCES products(product_id)
        ON DELETE RESTRICT,
    customer_id BIGINT NOT NULL
        REFERENCES customers(customer_id)
        ON DELETE RESTRICT,
    rating SMALLINT NOT NULL,
    review_title VARCHAR(240),
    review_body TEXT,
    verified_purchase BOOLEAN NOT NULL DEFAULT FALSE,
    review_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    submitted_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    moderated_at TIMESTAMPTZ,
    moderator_employee_id BIGINT
        REFERENCES employees(employee_id)
        ON DELETE RESTRICT,
    review_metadata JSONB NOT NULL DEFAULT '{}'::JSONB
);

CREATE TABLE invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL
        REFERENCES customers(customer_id)
        ON DELETE RESTRICT,
    issued_by_employee_id BIGINT
        REFERENCES employees(employee_id)
        ON DELETE RESTRICT,
    invoice_number VARCHAR(60) NOT NULL UNIQUE,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    issue_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    subtotal_amount NUMERIC(16, 2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(16, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(16, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(16, 2) NOT NULL DEFAULT 0,
    amount_paid NUMERIC(16, 2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    billing_snapshot JSONB NOT NULL DEFAULT '{}'::JSONB,
    notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE invoice_items (
    invoice_item_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL
        REFERENCES invoices(invoice_id)
        ON DELETE RESTRICT,
    product_id BIGINT NOT NULL
        REFERENCES products(product_id)
        ON DELETE RESTRICT,
    line_number INTEGER NOT NULL,
    description VARCHAR(500) NOT NULL,
    quantity NUMERIC(14, 3) NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    line_total NUMERIC(16, 2) NOT NULL,
    item_metadata JSONB NOT NULL DEFAULT '{}'::JSONB,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (invoice_id, line_number)
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL
        REFERENCES customers(customer_id)
        ON DELETE RESTRICT,
    invoice_id BIGINT
        REFERENCES invoices(invoice_id)
        ON DELETE RESTRICT,
    shipped_by_employee_id BIGINT
        REFERENCES employees(employee_id)
        ON DELETE RESTRICT,
    shipment_number VARCHAR(60) NOT NULL UNIQUE,
    shipment_status VARCHAR(30) NOT NULL DEFAULT 'created',
    carrier_name VARCHAR(160),
    tracking_number VARCHAR(160),
    shipping_address JSONB NOT NULL DEFAULT '{}'::JSONB,
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    shipment_notes TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipment_items (
    shipment_item_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL
        REFERENCES shipments(shipment_id)
        ON DELETE RESTRICT,
    product_id BIGINT NOT NULL
        REFERENCES products(product_id)
        ON DELETE RESTRICT,
    invoice_item_id BIGINT
        REFERENCES invoice_items(invoice_item_id)
        ON DELETE RESTRICT,
    quantity NUMERIC(14, 3) NOT NULL,
    lot_identifier VARCHAR(120),
    serial_identifiers TEXT[],
    item_metadata JSONB NOT NULL DEFAULT '{}'::JSONB,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    actor_employee_id BIGINT
        REFERENCES employees(employee_id)
        ON DELETE RESTRICT,
    actor_username VARCHAR(160) NOT NULL,
    entity_name VARCHAR(160) NOT NULL,
    entity_identifier VARCHAR(160) NOT NULL,
    action_name VARCHAR(80) NOT NULL,
    action_timestamp TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    previous_values JSONB NOT NULL DEFAULT '{}'::JSONB,
    new_values JSONB NOT NULL DEFAULT '{}'::JSONB,
    request_identifier UUID,
    client_address TEXT,
    action_description TEXT
);

CREATE INDEX employees_department_id_idx
    ON employees (department_id);

CREATE INDEX employees_manager_id_idx
    ON employees (manager_id);

CREATE INDEX customers_legal_name_idx
    ON customers (legal_name);

CREATE INDEX customer_addresses_customer_id_idx
    ON customer_addresses (customer_id);

CREATE INDEX categories_parent_category_id_idx
    ON categories (parent_category_id);

CREATE INDEX products_category_id_idx
    ON products (category_id);

CREATE INDEX products_active_catalog_idx
    ON products (category_id, is_discontinued, product_name);

CREATE INDEX product_reviews_product_id_idx
    ON product_reviews (product_id);

CREATE INDEX product_reviews_customer_id_idx
    ON product_reviews (customer_id);

CREATE INDEX invoices_customer_status_idx
    ON invoices (customer_id, invoice_status, issue_date);

CREATE INDEX invoice_items_invoice_id_idx
    ON invoice_items (invoice_id);

CREATE INDEX shipments_customer_status_idx
    ON shipments (customer_id, shipment_status, created_at);

CREATE INDEX shipment_items_shipment_id_idx
    ON shipment_items (shipment_id);

CREATE INDEX audit_log_entity_lookup_idx
    ON audit_log (entity_name, entity_identifier, action_timestamp);

CREATE INDEX audit_log_actor_timestamp_idx
    ON audit_log (actor_username, action_timestamp);

REVOKE ALL ON TABLE departments FROM PUBLIC;
REVOKE ALL ON TABLE employees FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE customer_addresses FROM PUBLIC;
REVOKE ALL ON TABLE categories FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE product_reviews FROM PUBLIC;
REVOKE ALL ON TABLE invoices FROM PUBLIC;
REVOKE ALL ON TABLE invoice_items FROM PUBLIC;
REVOKE ALL ON TABLE shipments FROM PUBLIC;
REVOKE ALL ON TABLE shipment_items FROM PUBLIC;
REVOKE ALL ON TABLE audit_log FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE employees TO app_readonly;
GRANT SELECT ON TABLE customers TO app_readonly;
GRANT SELECT ON TABLE customer_addresses TO app_readonly;
GRANT SELECT ON TABLE categories TO app_readonly;
GRANT SELECT ON TABLE products TO app_readonly;
GRANT SELECT ON TABLE product_reviews TO app_readonly;
GRANT SELECT ON TABLE invoices TO app_readonly;
GRANT SELECT ON TABLE invoice_items TO app_readonly;
GRANT SELECT ON TABLE shipments TO app_readonly;
GRANT SELECT ON TABLE shipment_items TO app_readonly;
GRANT SELECT ON TABLE audit_log TO app_readonly;

GRANT SELECT, INSERT, UPDATE
    ON TABLE departments TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE employees TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE customers TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE customer_addresses TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE categories TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE products TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE product_reviews TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE invoices TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE invoice_items TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE shipments TO app_writer;

GRANT SELECT, INSERT, UPDATE
    ON TABLE shipment_items TO app_writer;

GRANT SELECT, INSERT
    ON TABLE audit_log TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
    ON ALL TABLES IN SCHEMA public
    TO app_admin;

GRANT USAGE, SELECT, UPDATE
    ON ALL SEQUENCES IN SCHEMA public
    TO app_writer;

GRANT USAGE, SELECT, UPDATE
    ON ALL SEQUENCES IN SCHEMA public
    TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
    ON ALL TABLES IN SCHEMA public
    TO migration_operator;

GRANT USAGE, SELECT, UPDATE
    ON ALL SEQUENCES IN SCHEMA public
    TO migration_operator;

ALTER TABLE departments
    OWNER TO app_admin;

ALTER TABLE employees
    OWNER TO app_admin;

ALTER TABLE customers
    OWNER TO app_admin;

ALTER TABLE customer_addresses
    OWNER TO app_admin;

ALTER TABLE categories
    OWNER TO app_admin;

ALTER TABLE products
    OWNER TO app_admin;

ALTER TABLE product_reviews
    OWNER TO app_admin;

ALTER TABLE invoices
    OWNER TO app_admin;

ALTER TABLE invoice_items
    OWNER TO app_admin;

ALTER TABLE shipments
    OWNER TO app_admin;

ALTER TABLE shipment_items
    OWNER TO app_admin;

ALTER TABLE audit_log
    OWNER TO app_admin;