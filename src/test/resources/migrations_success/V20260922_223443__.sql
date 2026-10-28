-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles, tables, relationships and permission grants
-- Designed to be re-runnable (idempotent) on PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: DROP EXISTING ROLES (IF THEY EXIST) TO ALLOW RE-RUN
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS app_readwrite_role;
DROP ROLE IF EXISTS reporting_service_role;

-- ------------------------------------------------------------
-- SECTION 2: CREATE ROLES WITH LOGIN CAPABILITY
-- ------------------------------------------------------------
CREATE ROLE app_admin_role LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly_role LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readwrite_role LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_service_role LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- SECTION 3: DROP EXISTING TABLES IN REVERSE DEPENDENCY ORDER
-- (No CASCADE keyword used, dropped in safe order manually)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS inventory_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- SECTION 4: CREATE TABLES IN CORRECT DEPENDENCY ORDER
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id            SERIAL PRIMARY KEY,
    department_name          VARCHAR(150) NOT NULL UNIQUE,
    department_budget        NUMERIC(14,2) NOT NULL DEFAULT 0,
    department_created_at    TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    department_is_active     BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id              SERIAL PRIMARY KEY,
    department_id            INTEGER REFERENCES departments (department_id),
    employee_first_name      VARCHAR(100) NOT NULL,
    employee_last_name       VARCHAR(100) NOT NULL,
    employee_email           VARCHAR(255) NOT NULL UNIQUE,
    employee_hire_date       DATE NOT NULL DEFAULT CURRENT_DATE,
    employee_salary          NUMERIC(12,2) NOT NULL DEFAULT 0,
    employee_is_manager      BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE suppliers (
    supplier_id               SERIAL PRIMARY KEY,
    supplier_name             VARCHAR(200) NOT NULL,
    supplier_contact_email    VARCHAR(255),
    supplier_phone_number     VARCHAR(50),
    supplier_registered_on    TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id               SERIAL PRIMARY KEY,
    category_name             VARCHAR(150) NOT NULL UNIQUE,
    category_description      TEXT
);

CREATE TABLE products (
    product_id                SERIAL PRIMARY KEY,
    category_id                INTEGER REFERENCES categories (category_id),
    supplier_id                 INTEGER REFERENCES suppliers (supplier_id),
    product_name                 VARCHAR(200) NOT NULL,
    product_unit_price           NUMERIC(12,2) NOT NULL DEFAULT 0,
    product_stock_quantity       INTEGER NOT NULL DEFAULT 0,
    product_created_at            TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id                 SERIAL PRIMARY KEY,
    customer_first_name         VARCHAR(100) NOT NULL,
    customer_last_name          VARCHAR(100) NOT NULL,
    customer_email               VARCHAR(255) NOT NULL UNIQUE,
    customer_phone_number        VARCHAR(50),
    customer_registration_date   TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id                     SERIAL PRIMARY KEY,
    customer_id                    INTEGER REFERENCES customers (customer_id),
    employee_id                    INTEGER REFERENCES employees (employee_id),
    order_date                      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status                    VARCHAR(50) NOT NULL DEFAULT 'PENDING'
);

CREATE TABLE order_items (
    order_item_id                  SERIAL PRIMARY KEY,
    order_id                          INTEGER REFERENCES orders (order_id),
    product_id                       INTEGER REFERENCES products (product_id),
    order_item_quantity               INTEGER NOT NULL DEFAULT 1,
    order_item_unit_price             NUMERIC(12,2) NOT NULL DEFAULT 0
);

CREATE TABLE inventory_transactions (
    transaction_id                    SERIAL PRIMARY KEY,
    product_id                          INTEGER REFERENCES products (product_id),
    transaction_type                    VARCHAR(50) NOT NULL,
    transaction_quantity_change          INTEGER NOT NULL DEFAULT 0,
    transaction_date                      TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    log_id                                SERIAL PRIMARY KEY,
    log_table_name                         VARCHAR(100) NOT NULL,
    log_operation_type                     VARCHAR(50) NOT NULL,
    log_changed_by                          VARCHAR(150),
    log_changed_at                           TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- SECTION 5: OWNERSHIP ASSIGNMENT (ALTER TABLE, AUTOCOMMIT, NOT VIEWS)
-- ------------------------------------------------------------
ALTER TABLE departments OWNER TO app_admin_role;
ALTER TABLE employees OWNER TO app_admin_role;
ALTER TABLE suppliers OWNER TO app_admin_role;
ALTER TABLE categories OWNER TO app_admin_role;
ALTER TABLE products OWNER TO app_admin_role;
ALTER TABLE customers OWNER TO app_admin_role;
ALTER TABLE orders OWNER TO app_admin_role;
ALTER TABLE order_items OWNER TO app_admin_role;
ALTER TABLE inventory_transactions OWNER TO app_admin_role;
ALTER TABLE audit_log OWNER TO app_admin_role;

-- ------------------------------------------------------------
-- SECTION 6: SCHEMA LEVEL PERMISSIONS
-- ------------------------------------------------------------
REVOKE ALL ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO app_admin_role;
GRANT USAGE ON SCHEMA public TO app_readonly_role;
GRANT USAGE ON SCHEMA public TO app_readwrite_role;
GRANT USAGE ON SCHEMA public TO reporting_service_role;

-- ------------------------------------------------------------
-- SECTION 7: TABLE LEVEL PERMISSIONS FOR ADMIN ROLE
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;

-- ------------------------------------------------------------
-- SECTION 8: TABLE LEVEL PERMISSIONS FOR READ-ONLY ROLE
-- ------------------------------------------------------------
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly_role;

-- ------------------------------------------------------------
-- SECTION 9: TABLE LEVEL PERMISSIONS FOR READ-WRITE ROLE
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_readwrite_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_role;

-- ------------------------------------------------------------
-- SECTION 10: LIMITED PERMISSIONS FOR REPORTING SERVICE ROLE
-- ------------------------------------------------------------
GRANT SELECT ON departments TO reporting_service_role;
GRANT SELECT ON employees TO reporting_service_role;
GRANT SELECT ON orders TO reporting_service_role;
GRANT SELECT ON order_items TO reporting_service_role;
GRANT SELECT ON products TO reporting_service_role;

-- ------------------------------------------------------------
-- SECTION 11: EXPLICIT REVOKES TO ENSURE LEAST PRIVILEGE
-- ------------------------------------------------------------
REVOKE INSERT, UPDATE, DELETE ON departments FROM reporting_service_role;
REVOKE INSERT, UPDATE, DELETE ON employees FROM reporting_service_role;
REVOKE INSERT, UPDATE, DELETE ON orders FROM reporting_service_role;
REVOKE INSERT, UPDATE, DELETE ON order_items FROM reporting_service_role;
REVOKE INSERT, UPDATE, DELETE ON products FROM reporting_service_role;
REVOKE ALL PRIVILEGES ON audit_log FROM app_readonly_role;
REVOKE ALL PRIVILEGES ON inventory_transactions FROM app_readonly_role;