-- =========================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates a full application schema with multiple related tables,
-- application roles/users and appropriate grants/permissions.
-- Idempotent: existing objects with the same name are dropped first.
-- =========================================================================

-- -------------------------------------------------------------------------
-- STEP 1: Clean up existing tables (children first to respect FK order)
-- -------------------------------------------------------------------------
DROP TABLE IF EXISTS app.order_items;
DROP TABLE IF EXISTS app.orders;
DROP TABLE IF EXISTS app.audit_log;
DROP TABLE IF EXISTS app.products;
DROP TABLE IF EXISTS app.categories;
DROP TABLE IF EXISTS app.suppliers;
DROP TABLE IF EXISTS app.customers;
DROP TABLE IF EXISTS app.employees;
DROP TABLE IF EXISTS app.departments;

-- -------------------------------------------------------------------------
-- STEP 2: Clean up and recreate the schema itself
-- -------------------------------------------------------------------------
DROP SCHEMA IF EXISTS app;
CREATE SCHEMA app;

-- -------------------------------------------------------------------------
-- STEP 3: Core organizational tables
-- -------------------------------------------------------------------------
CREATE TABLE app.departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(120) NOT NULL UNIQUE,
    department_budget    NUMERIC(14,2) NOT NULL DEFAULT 0,
    department_location  VARCHAR(200),
    created_at           TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at           TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE app.employees (
    employee_id          SERIAL PRIMARY KEY,
    department_id         INTEGER NOT NULL REFERENCES app.departments (department_id),
    first_name            VARCHAR(80) NOT NULL,
    last_name             VARCHAR(80) NOT NULL,
    email_address         VARCHAR(180) NOT NULL UNIQUE,
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title             VARCHAR(120) NOT NULL,
    annual_salary         NUMERIC(12,2) NOT NULL CHECK (annual_salary >= 0),
    is_active_employee    BOOLEAN NOT NULL DEFAULT TRUE,
    created_at            TIMESTAMP NOT NULL DEFAULT NOW()
);

-- -------------------------------------------------------------------------
-- STEP 4: Catalog related tables
-- -------------------------------------------------------------------------
CREATE TABLE app.suppliers (
    supplier_id           SERIAL PRIMARY KEY,
    supplier_name          VARCHAR(150) NOT NULL,
    contact_person         VARCHAR(120),
    contact_email          VARCHAR(180),
    contact_phone_number   VARCHAR(40),
    supplier_rating        SMALLINT NOT NULL DEFAULT 5 CHECK (supplier_rating BETWEEN 1 AND 5),
    created_at             TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE app.categories (
    category_id           SERIAL PRIMARY KEY,
    category_name          VARCHAR(120) NOT NULL UNIQUE,
    parent_category_id      INTEGER REFERENCES app.categories (category_id),
    category_description    TEXT,
    created_at              TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE app.products (
    product_id             SERIAL PRIMARY KEY,
    product_sku              VARCHAR(64) NOT NULL UNIQUE,
    product_name             VARCHAR(200) NOT NULL,
    product_description      TEXT,
    category_id              INTEGER NOT NULL REFERENCES app.categories (category_id),
    supplier_id               INTEGER NOT NULL REFERENCES app.suppliers (supplier_id),
    unit_price                NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    quantity_in_stock          INTEGER NOT NULL DEFAULT 0 CHECK (quantity_in_stock >= 0),
    is_discontinued            BOOLEAN NOT NULL DEFAULT FALSE,
    created_at                 TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at                 TIMESTAMP NOT NULL DEFAULT NOW()
);

-- -------------------------------------------------------------------------
-- STEP 5: Customer and order related tables
-- -------------------------------------------------------------------------
CREATE TABLE app.customers (
    customer_id             SERIAL PRIMARY KEY,
    full_name                 VARCHAR(160) NOT NULL,
    email_address              VARCHAR(180) NOT NULL UNIQUE,
    phone_number               VARCHAR(40),
    shipping_address            VARCHAR(300),
    billing_address             VARCHAR(300),
    customer_since               DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_points_balance        INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points_balance >= 0),
    created_at                    TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE app.orders (
    order_id                  SERIAL PRIMARY KEY,
    customer_id                 INTEGER NOT NULL REFERENCES app.customers (customer_id),
    employee_id                 INTEGER NOT NULL REFERENCES app.employees (employee_id),
    order_date                   TIMESTAMP NOT NULL DEFAULT NOW(),
    order_status                  VARCHAR(40) NOT NULL DEFAULT 'PENDING' CHECK (order_status IN ('PENDING','PROCESSING','SHIPPED','DELIVERED','CANCELLED')),
    total_order_amount             NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (total_order_amount >= 0),
    shipping_cost                   NUMERIC(10,2) NOT NULL DEFAULT 0,
    created_at                      TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at                      TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE app.order_items (
    order_item_id               SERIAL PRIMARY KEY,
    order_id                      INTEGER NOT NULL REFERENCES app.orders (order_id),
    product_id                     INTEGER NOT NULL REFERENCES app.products (product_id),
    quantity_ordered                 INTEGER NOT NULL CHECK (quantity_ordered > 0),
    unit_price_at_purchase            NUMERIC(12,2) NOT NULL CHECK (unit_price_at_purchase >= 0),
    line_item_discount_percentage      NUMERIC(5,2) NOT NULL DEFAULT 0 CHECK (line_item_discount_percentage BETWEEN 0 AND 100),
    created_at                          TIMESTAMP NOT NULL DEFAULT NOW()
);

-- -------------------------------------------------------------------------
-- STEP 6: Auditing table
-- -------------------------------------------------------------------------
CREATE TABLE app.audit_log (
    audit_log_id                SERIAL PRIMARY KEY,
    performed_by_employee_id       INTEGER REFERENCES app.employees (employee_id),
    affected_table_name              VARCHAR(120) NOT NULL,
    affected_record_id                INTEGER,
    action_performed                   VARCHAR(40) NOT NULL CHECK (action_performed IN ('INSERT','UPDATE','DELETE')),
    action_timestamp                    TIMESTAMP NOT NULL DEFAULT NOW(),
    additional_details                   TEXT
);

-- -------------------------------------------------------------------------
-- STEP 7: Helpful indexes for common query patterns
-- -------------------------------------------------------------------------
DROP INDEX IF EXISTS app.idx_employees_department_id;
CREATE INDEX idx_employees_department_id ON app.employees (department_id);

DROP INDEX IF EXISTS app.idx_products_category_id;
CREATE INDEX idx_products_category_id ON app.products (category_id);

DROP INDEX IF EXISTS app.idx_products_supplier_id;
CREATE INDEX idx_products_supplier_id ON app.products (supplier_id);

DROP INDEX IF EXISTS app.idx_orders_customer_id;
CREATE INDEX idx_orders_customer_id ON app.orders (customer_id);

DROP INDEX IF EXISTS app.idx_orders_employee_id;
CREATE INDEX idx_orders_employee_id ON app.orders (employee_id);

DROP INDEX IF EXISTS app.idx_order_items_order_id;
CREATE INDEX idx_order_items_order_id ON app.order_items (order_id);

DROP INDEX IF EXISTS app.idx_order_items_product_id;
CREATE INDEX idx_order_items_product_id ON app.order_items (product_id);

DROP INDEX IF EXISTS app.idx_audit_log_table_name;
CREATE INDEX idx_audit_log_table_name ON app.audit_log (affected_table_name);

-- -------------------------------------------------------------------------
-- STEP 8: Application roles / users creation (idempotent)
-- -------------------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_user;
CREATE ROLE app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;

DROP ROLE IF EXISTS app_readwrite_user;
CREATE ROLE app_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly_user;
CREATE ROLE app_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_auditor_user;
CREATE ROLE app_auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- -------------------------------------------------------------------------
-- STEP 9: Grant schema level usage
-- -------------------------------------------------------------------------
GRANT USAGE ON SCHEMA app TO app_admin_user;
GRANT USAGE ON SCHEMA app TO app_readwrite_user;
GRANT USAGE ON SCHEMA app TO app_readonly_user;
GRANT USAGE ON SCHEMA app TO app_auditor_user;

-- -------------------------------------------------------------------------
-- STEP 10: Grant full privileges to the administrator role
-- -------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app TO app_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app TO app_admin_user;

-- -------------------------------------------------------------------------
-- STEP 11: Grant read/write privileges to the read-write role
-- -------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON app.departments TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.employees TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.suppliers TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.categories TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.products TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.customers TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.orders TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app.order_items TO app_readwrite_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO app_readwrite_user;

-- -------------------------------------------------------------------------
-- STEP 12: Grant read-only privileges to the reporting role
-- -------------------------------------------------------------------------
GRANT SELECT ON app.departments TO app_readonly_user;
GRANT SELECT ON app.employees TO app_readonly_user;
GRANT SELECT ON app.suppliers TO app_readonly_user;
GRANT SELECT ON app.categories TO app_readonly_user;
GRANT SELECT ON app.products TO app_readonly_user;
GRANT SELECT ON app.customers TO app_readonly_user;
GRANT SELECT ON app.orders TO app_readonly_user;
GRANT SELECT ON app.order_items TO app_readonly_user;

-- -------------------------------------------------------------------------
-- STEP 13: Grant auditor role access exclusively to the audit log
-- -------------------------------------------------------------------------
GRANT SELECT, INSERT ON app.audit_log TO app_auditor_user;
GRANT USAGE, SELECT ON SEQUENCE app.audit_log_audit_log_id_seq TO app_auditor_user;

-- -------------------------------------------------------------------------
-- STEP 14: Revoke default public access for security hardening
-- -------------------------------------------------------------------------
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA app FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SCHEMA app FROM PUBLIC;