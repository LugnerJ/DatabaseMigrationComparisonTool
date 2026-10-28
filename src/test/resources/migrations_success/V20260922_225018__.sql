-- ==========================================================================
-- COMPLEX MIGRATION SCRIPT: E-COMMERCE PLATFORM SCHEMA, ROLES & PERMISSIONS
-- Target: PostgreSQL 16
-- Purpose: Creates a full relational schema for a store management system,
--          creates dedicated database roles/users, and configures granular
--          permissions for each role across all created tables.
-- ==========================================================================

-- --------------------------------------------------------------------------
-- STEP 1: CLEAN UP EXISTING OBJECTS (IDEMPOTENT MIGRATION)
-- --------------------------------------------------------------------------

DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS categories;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS migration_user;

-- --------------------------------------------------------------------------
-- STEP 2: CREATE DATABASE ROLES AND USERS
-- --------------------------------------------------------------------------

CREATE ROLE app_admin
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB
    NOSUPERUSER
    INHERIT;

CREATE ROLE app_readwrite
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    INHERIT;

CREATE ROLE app_readonly
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    INHERIT;

CREATE ROLE reporting_user
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    INHERIT;

CREATE ROLE migration_user
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    INHERIT;

-- --------------------------------------------------------------------------
-- STEP 3: CREATE CORE TABLES
-- --------------------------------------------------------------------------

CREATE TABLE categories (
    category_id            BIGSERIAL PRIMARY KEY,
    category_name          VARCHAR(150) NOT NULL,
    category_description   TEXT,
    parent_category_id     BIGINT REFERENCES categories(category_id),
    is_active              BOOLEAN NOT NULL DEFAULT TRUE,
    created_at             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE suppliers (
    supplier_id            BIGSERIAL PRIMARY KEY,
    supplier_name          VARCHAR(200) NOT NULL,
    contact_person         VARCHAR(150),
    contact_email          VARCHAR(200) NOT NULL,
    contact_phone          VARCHAR(50),
    address_line_1         VARCHAR(255),
    address_line_2         VARCHAR(255),
    city                   VARCHAR(100),
    postal_code            VARCHAR(20),
    country                VARCHAR(100),
    is_preferred_supplier  BOOLEAN NOT NULL DEFAULT FALSE,
    created_at             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE products (
    product_id             BIGSERIAL PRIMARY KEY,
    product_sku            VARCHAR(64) NOT NULL UNIQUE,
    product_name           VARCHAR(255) NOT NULL,
    product_description    TEXT,
    category_id            BIGINT NOT NULL REFERENCES categories(category_id),
    supplier_id            BIGINT REFERENCES suppliers(supplier_id),
    unit_price             NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    stock_quantity         INTEGER NOT NULL DEFAULT 0,
    reorder_threshold      INTEGER NOT NULL DEFAULT 10,
    is_discontinued        BOOLEAN NOT NULL DEFAULT FALSE,
    created_at             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    updated_at             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE customers (
    customer_id            BIGSERIAL PRIMARY KEY,
    first_name             VARCHAR(100) NOT NULL,
    last_name              VARCHAR(100) NOT NULL,
    email_address          VARCHAR(200) NOT NULL UNIQUE,
    phone_number           VARCHAR(50),
    date_of_birth          DATE,
    loyalty_points         INTEGER NOT NULL DEFAULT 0,
    marketing_opt_in       BOOLEAN NOT NULL DEFAULT FALSE,
    registration_date      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    last_login_date        TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE employees (
    employee_id            BIGSERIAL PRIMARY KEY,
    first_name             VARCHAR(100) NOT NULL,
    last_name              VARCHAR(100) NOT NULL,
    job_title               VARCHAR(150) NOT NULL,
    department             VARCHAR(150),
    manager_id             BIGINT REFERENCES employees(employee_id),
    hire_date              DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                 NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    is_active              BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE orders (
    order_id               BIGSERIAL PRIMARY KEY,
    customer_id            BIGINT NOT NULL REFERENCES customers(customer_id),
    employee_id            BIGINT REFERENCES employees(employee_id),
    order_status           VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    order_date             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    shipped_date           TIMESTAMP WITHOUT TIME ZONE,
    shipping_address       VARCHAR(255) NOT NULL,
    shipping_city          VARCHAR(100) NOT NULL,
    shipping_postal_code   VARCHAR(20),
    shipping_country       VARCHAR(100) NOT NULL,
    total_amount           NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id          BIGSERIAL PRIMARY KEY,
    order_id               BIGINT NOT NULL REFERENCES orders(order_id),
    product_id             BIGINT NOT NULL REFERENCES products(product_id),
    quantity_ordered       INTEGER NOT NULL DEFAULT 1,
    unit_price_at_order    NUMERIC(12,2) NOT NULL,
    discount_percentage    NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    line_total             NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE payments (
    payment_id             BIGSERIAL PRIMARY KEY,
    order_id               BIGINT NOT NULL REFERENCES orders(order_id),
    payment_method         VARCHAR(50) NOT NULL,
    payment_amount         NUMERIC(14,2) NOT NULL,
    payment_status         VARCHAR(50) NOT NULL DEFAULT 'PROCESSING',
    transaction_reference  VARCHAR(150),
    payment_date           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE reviews (
    review_id              BIGSERIAL PRIMARY KEY,
    product_id             BIGINT NOT NULL REFERENCES products(product_id),
    customer_id            BIGINT NOT NULL REFERENCES customers(customer_id),
    rating_value           INTEGER NOT NULL,
    review_title           VARCHAR(200),
    review_body            TEXT,
    is_verified_purchase   BOOLEAN NOT NULL DEFAULT FALSE,
    review_date            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW()
);

CREATE TABLE audit_log (
    audit_id               BIGSERIAL PRIMARY KEY,
    table_name             VARCHAR(150) NOT NULL,
    operation_type         VARCHAR(20) NOT NULL,
    changed_by             VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    changed_at             TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT NOW(),
    old_data               TEXT,
    new_data               TEXT
);

-- --------------------------------------------------------------------------
-- STEP 4: SCHEMA-LEVEL PERMISSIONS
-- --------------------------------------------------------------------------

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readwrite;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO migration_user;

-- --------------------------------------------------------------------------
-- STEP 5: TABLE-LEVEL PERMISSIONS FOR app_admin (FULL CONTROL)
-- --------------------------------------------------------------------------

GRANT ALL PRIVILEGES ON TABLE categories TO app_admin;
GRANT ALL PRIVILEGES ON TABLE suppliers TO app_admin;
GRANT ALL PRIVILEGES ON TABLE products TO app_admin;
GRANT ALL PRIVILEGES ON TABLE customers TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO app_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_admin;
GRANT ALL PRIVILEGES ON TABLE payments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE reviews TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_log TO app_admin;

-- --------------------------------------------------------------------------
-- STEP 6: TABLE-LEVEL PERMISSIONS FOR app_readwrite (DML ONLY)
-- --------------------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE suppliers TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE payments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE reviews TO app_readwrite;
GRANT SELECT, INSERT ON TABLE audit_log TO app_readwrite;

-- --------------------------------------------------------------------------
-- STEP 7: TABLE-LEVEL PERMISSIONS FOR app_readonly (SELECT ONLY)
-- --------------------------------------------------------------------------

GRANT SELECT ON TABLE categories TO app_readonly;
GRANT SELECT ON TABLE suppliers TO app_readonly;
GRANT SELECT ON TABLE products TO app_readonly;
GRANT SELECT ON TABLE customers TO app_readonly;
GRANT SELECT ON TABLE employees TO app_readonly;
GRANT SELECT ON TABLE orders TO app_readonly;
GRANT SELECT ON TABLE order_items TO app_readonly;
GRANT SELECT ON TABLE payments TO app_readonly;
GRANT SELECT ON TABLE reviews TO app_readonly;
GRANT SELECT ON TABLE audit_log TO app_readonly;

-- --------------------------------------------------------------------------
-- STEP 8: TABLE-LEVEL PERMISSIONS FOR reporting_user (ANALYTICS ONLY)
-- --------------------------------------------------------------------------

GRANT SELECT ON TABLE products TO reporting_user;
GRANT SELECT ON TABLE orders TO reporting_user;
GRANT SELECT ON TABLE order_items TO reporting_user;
GRANT SELECT ON TABLE payments TO reporting_user;
GRANT SELECT ON TABLE customers TO reporting_user;
GRANT SELECT ON TABLE reviews TO reporting_user;

-- --------------------------------------------------------------------------
-- STEP 9: TABLE-LEVEL PERMISSIONS FOR migration_user (STRUCTURAL TASKS)
-- --------------------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE suppliers TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE payments TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE reviews TO migration_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_log TO migration_user;

-- --------------------------------------------------------------------------
-- STEP 10: SEQUENCE PERMISSIONS (REQUIRED FOR BIGSERIAL INSERTS)
-- --------------------------------------------------------------------------

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_user;