-- ============================================================
-- MIGRATION: Corporate Sales & Inventory Management System
-- Description: Creates core business tables, application roles,
--              and configures granular permission sets.
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Drop existing tables if they already exist
-- (dropped in reverse dependency order to avoid FK conflicts)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- STEP 2: Create core tables
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL UNIQUE,
    department_budget   NUMERIC(14,2) DEFAULT 0.00 CHECK (department_budget >= 0),
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                VARCHAR(150) NOT NULL UNIQUE,
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary               NUMERIC(12,2) NOT NULL CHECK (salary > 0),
    department_id        INTEGER REFERENCES departments(department_id),
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id          SERIAL PRIMARY KEY,
    supplier_name        VARCHAR(150) NOT NULL,
    contact_email        VARCHAR(150),
    phone_number         VARCHAR(30),
    supplier_rating      NUMERIC(3,2) DEFAULT 0.00 CHECK (supplier_rating BETWEEN 0 AND 5),
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id          SERIAL PRIMARY KEY,
    category_name        VARCHAR(120) NOT NULL UNIQUE,
    description          TEXT,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id           SERIAL PRIMARY KEY,
    product_name         VARCHAR(200) NOT NULL,
    category_id          INTEGER REFERENCES categories(category_id),
    supplier_id          INTEGER REFERENCES suppliers(supplier_id),
    unit_price           NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    units_in_stock       INTEGER NOT NULL DEFAULT 0 CHECK (units_in_stock >= 0),
    is_discontinued      BOOLEAN NOT NULL DEFAULT FALSE,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                VARCHAR(150) NOT NULL UNIQUE,
    phone_number         VARCHAR(30),
    address              TEXT,
    loyalty_points       INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0),
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id             SERIAL PRIMARY KEY,
    customer_id          INTEGER NOT NULL REFERENCES customers(customer_id),
    employee_id          INTEGER REFERENCES employees(employee_id),
    order_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    status               VARCHAR(30) NOT NULL DEFAULT 'PENDING'
                          CHECK (status IN ('PENDING','PROCESSING','SHIPPED','DELIVERED','CANCELLED')),
    total_amount         NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (total_amount >= 0),
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id        SERIAL PRIMARY KEY,
    order_id             INTEGER NOT NULL REFERENCES orders(order_id),
    product_id           INTEGER NOT NULL REFERENCES products(product_id),
    quantity             INTEGER NOT NULL CHECK (quantity > 0),
    unit_price           NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    line_total           NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (line_total >= 0)
);

CREATE TABLE inventory_logs (
    log_id               SERIAL PRIMARY KEY,
    product_id           INTEGER NOT NULL REFERENCES products(product_id),
    change_quantity      INTEGER NOT NULL,
    change_reason        TEXT,
    changed_by           VARCHAR(100),
    changed_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id             SERIAL PRIMARY KEY,
    table_name           VARCHAR(100) NOT NULL,
    operation_type       VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    changed_by           VARCHAR(100) NOT NULL,
    changed_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data             TEXT,
    new_data             TEXT
);

-- ------------------------------------------------------------
-- STEP 3: Drop existing roles/users if they already exist
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS sales_app;
DROP ROLE IF EXISTS readonly_analyst;
DROP ROLE IF EXISTS inventory_manager;

-- ------------------------------------------------------------
-- STEP 4: Create application roles/users
-- ------------------------------------------------------------
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE sales_app WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE readonly_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE inventory_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 5: Configure table ownership
-- ------------------------------------------------------------
ALTER TABLE departments OWNER TO hr_admin;
ALTER TABLE employees OWNER TO hr_admin;
ALTER TABLE suppliers OWNER TO inventory_manager;
ALTER TABLE categories OWNER TO inventory_manager;
ALTER TABLE products OWNER TO inventory_manager;
ALTER TABLE customers OWNER TO sales_app;
ALTER TABLE orders OWNER TO sales_app;
ALTER TABLE order_items OWNER TO sales_app;
ALTER TABLE inventory_logs OWNER TO inventory_manager;
ALTER TABLE audit_log OWNER TO hr_admin;

-- ------------------------------------------------------------
-- STEP 6: Revoke default public privileges for security hardening
-- ------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON suppliers FROM PUBLIC;
REVOKE ALL ON categories FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON inventory_logs FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

-- ------------------------------------------------------------
-- STEP 7: Grant HR admin full access to HR-related tables
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_log TO hr_admin;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_admin;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_admin;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_id_seq TO hr_admin;

-- ------------------------------------------------------------
-- STEP 8: Grant sales application access to sales-related tables
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON customers TO sales_app;
GRANT SELECT, INSERT, UPDATE ON orders TO sales_app;
GRANT SELECT, INSERT, UPDATE ON order_items TO sales_app;
GRANT SELECT ON products TO sales_app;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO sales_app;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO sales_app;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO sales_app;

-- ------------------------------------------------------------
-- STEP 9: Grant inventory manager access to product & supply chain
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON products TO inventory_manager;
GRANT SELECT, INSERT, UPDATE ON suppliers TO inventory_manager;
GRANT SELECT, INSERT, UPDATE ON categories TO inventory_manager;
GRANT SELECT, INSERT, UPDATE ON inventory_logs TO inventory_manager;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO inventory_manager;
GRANT USAGE, SELECT ON SEQUENCE suppliers_supplier_id_seq TO inventory_manager;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO inventory_manager;
GRANT USAGE, SELECT ON SEQUENCE inventory_logs_log_id_seq TO inventory_manager;

-- ------------------------------------------------------------
-- STEP 10: Grant read-only analyst SELECT access across all tables
-- ------------------------------------------------------------
GRANT SELECT ON departments TO readonly_analyst;
GRANT SELECT ON employees TO readonly_analyst;
GRANT SELECT ON suppliers TO readonly_analyst;
GRANT SELECT ON categories TO readonly_analyst;
GRANT SELECT ON products TO readonly_analyst;
GRANT SELECT ON customers TO readonly_analyst;
GRANT SELECT ON orders TO readonly_analyst;
GRANT SELECT ON order_items TO readonly_analyst;
GRANT SELECT ON inventory_logs TO readonly_analyst;
GRANT SELECT ON audit_log TO readonly_analyst;