-- ============================================================
-- COMPLEX MULTI-TABLE / MULTI-USER MIGRATION SCRIPT
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- 1. Create a fresh analytics database (occasional new database)
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS analytics_reporting_db;
CREATE DATABASE analytics_reporting_db;

-- ------------------------------------------------------------
-- 2. Recreate application roles / users
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_role;
CREATE ROLE hr_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS sales_manager_role;
CREATE ROLE sales_manager_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS readonly_analyst_role;
CREATE ROLE readonly_analyst_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS etl_service_role;
CREATE ROLE etl_service_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- 3. Drop existing tables in correct dependency order (children first)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory_transactions;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

BEGIN;

-- ------------------------------------------------------------
-- 4. Core organizational tables
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id      SERIAL PRIMARY KEY,
    department_name    VARCHAR(100) NOT NULL UNIQUE,
    department_budget  NUMERIC(14,2) DEFAULT 0,
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id     SERIAL PRIMARY KEY,
    first_name      VARCHAR(50) NOT NULL,
    last_name       VARCHAR(50) NOT NULL,
    email           VARCHAR(100) UNIQUE NOT NULL,
    department_id   INTEGER REFERENCES departments(department_id),
    hire_date       DATE NOT NULL DEFAULT CURRENT_DATE,
    salary          NUMERIC(10,2) NOT NULL DEFAULT 0,
    manager_id      INTEGER,
    is_active       BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id      SERIAL PRIMARY KEY,
    project_name    VARCHAR(150) NOT NULL,
    start_date      DATE,
    end_date        DATE,
    budget          NUMERIC(12,2) DEFAULT 0,
    status          VARCHAR(30) DEFAULT 'planned'
);

CREATE TABLE employee_projects (
    employee_id     INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id      INTEGER NOT NULL REFERENCES projects(project_id),
    role_on_project VARCHAR(60),
    assigned_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

-- ------------------------------------------------------------
-- 5. Sales / commerce related tables
-- ------------------------------------------------------------
CREATE TABLE customers (
    customer_id     SERIAL PRIMARY KEY,
    customer_name   VARCHAR(150) NOT NULL,
    email           VARCHAR(120) UNIQUE,
    phone_number    VARCHAR(30),
    shipping_address TEXT,
    registered_on   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id      SERIAL PRIMARY KEY,
    product_name    VARCHAR(150) NOT NULL,
    unit_price      NUMERIC(10,2) NOT NULL DEFAULT 0,
    stock_quantity  INTEGER DEFAULT 0,
    category        VARCHAR(80)
);

CREATE TABLE orders (
    order_id        SERIAL PRIMARY KEY,
    customer_id     INTEGER REFERENCES customers(customer_id),
    order_date      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    order_status    VARCHAR(20) DEFAULT 'pending',
    total_amount    NUMERIC(12,2) DEFAULT 0
);

CREATE TABLE order_items (
    order_item_id   SERIAL PRIMARY KEY,
    order_id        INTEGER REFERENCES orders(order_id),
    product_id      INTEGER REFERENCES products(product_id),
    quantity        INTEGER NOT NULL DEFAULT 1,
    line_unit_price NUMERIC(10,2) NOT NULL DEFAULT 0
);

CREATE TABLE inventory_transactions (
    transaction_id   BIGSERIAL PRIMARY KEY,
    product_id       INTEGER REFERENCES products(product_id),
    transaction_type VARCHAR(20) NOT NULL,
    quantity_changed INTEGER NOT NULL,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 6. Auditing table
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    log_id          BIGSERIAL PRIMARY KEY,
    affected_table  VARCHAR(100) NOT NULL,
    operation_type  VARCHAR(20) NOT NULL,
    changed_by_user VARCHAR(100),
    changed_at      TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_row_data    TEXT,
    new_row_data    TEXT
);

COMMIT;

-- ------------------------------------------------------------
-- 7. ALTER TABLE statements (autocommit, not on views, no new check constraints)
-- ------------------------------------------------------------
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;

BEGIN;

-- ------------------------------------------------------------
-- 8. Grant schema level privileges
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO hr_admin_role;
GRANT USAGE ON SCHEMA public TO sales_manager_role;
GRANT USAGE ON SCHEMA public TO readonly_analyst_role;
GRANT USAGE ON SCHEMA public TO etl_service_role;

-- ------------------------------------------------------------
-- 9. HR admin permissions (full control over HR-related tables)
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO hr_admin_role;
GRANT SELECT ON audit_log TO hr_admin_role;

-- ------------------------------------------------------------
-- 10. Sales manager permissions (full control over sales tables)
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO sales_manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO sales_manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO sales_manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO sales_manager_role;
GRANT SELECT, INSERT ON inventory_transactions TO sales_manager_role;

-- ------------------------------------------------------------
-- 11. Read-only analyst permissions (select everywhere)
-- ------------------------------------------------------------
GRANT SELECT ON departments TO readonly_analyst_role;
GRANT SELECT ON employees TO readonly_analyst_role;
GRANT SELECT ON projects TO readonly_analyst_role;
GRANT SELECT ON employee_projects TO readonly_analyst_role;
GRANT SELECT ON customers TO readonly_analyst_role;
GRANT SELECT ON products TO readonly_analyst_role;
GRANT SELECT ON orders TO readonly_analyst_role;
GRANT SELECT ON order_items TO readonly_analyst_role;
GRANT SELECT ON inventory_transactions TO readonly_analyst_role;
GRANT SELECT ON audit_log TO readonly_analyst_role;

-- ------------------------------------------------------------
-- 12. ETL service permissions (write access for loading pipelines)
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON departments TO etl_service_role;
GRANT SELECT, INSERT, UPDATE ON employees TO etl_service_role;
GRANT SELECT, INSERT, UPDATE ON customers TO etl_service_role;
GRANT SELECT, INSERT, UPDATE ON products TO etl_service_role;
GRANT SELECT, INSERT, UPDATE ON orders TO etl_service_role;
GRANT SELECT, INSERT, UPDATE ON order_items TO etl_service_role;
GRANT SELECT, INSERT ON audit_log TO etl_service_role;
GRANT SELECT, INSERT ON inventory_transactions TO etl_service_role;

-- ------------------------------------------------------------
-- 13. Revoke overly broad public privileges for hardened security
-- ------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON inventory_transactions FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

COMMIT;

-- ------------------------------------------------------------
-- 14. Grant sequence usage so serial columns work for the roles
-- ------------------------------------------------------------
BEGIN;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO sales_manager_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO etl_service_role;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO readonly_analyst_role;

COMMIT;