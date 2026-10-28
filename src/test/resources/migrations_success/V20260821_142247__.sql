-- =====================================================================
-- COMPLEX MULTI-TABLE MIGRATION WITH USERS AND PERMISSIONS
-- Target: PostgreSQL 16
-- =====================================================================

-- -----------------------------------------------------------------
-- STEP 0: Create a dedicated database for analytical workloads
-- -----------------------------------------------------------------
DROP DATABASE IF EXISTS analytics_reporting_db;
CREATE DATABASE analytics_reporting_db;

COMMIT;

-- -----------------------------------------------------------------
-- STEP 1: Clean up existing objects (drop in dependency-safe order)
-- -----------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;

COMMIT;

-- -----------------------------------------------------------------
-- STEP 2: Core HR / Organizational structure tables
-- -----------------------------------------------------------------
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(120) NOT NULL,
    department_location  VARCHAR(200),
    department_budget    NUMERIC(14,2) DEFAULT 0,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(80)  NOT NULL,
    last_name            VARCHAR(80)  NOT NULL,
    email                VARCHAR(160) NOT NULL UNIQUE,
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id         INTEGER,
    manager_id            INTEGER,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_department
        FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE,
    CONSTRAINT fk_employees_manager
        FOREIGN KEY (manager_id) REFERENCES employees (employee_id) ON DELETE RESTRICT
);

CREATE TABLE projects (
    project_id            SERIAL PRIMARY KEY,
    project_name          VARCHAR(150) NOT NULL,
    department_id          INTEGER,
    start_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date               DATE,
    project_budget         NUMERIC(14,2) DEFAULT 0,
    CONSTRAINT fk_projects_department
        FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE
);

CREATE TABLE employee_projects (
    employee_project_id    SERIAL PRIMARY KEY,
    employee_id             INTEGER NOT NULL,
    project_id              INTEGER NOT NULL,
    role_on_project          VARCHAR(100),
    assigned_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    CONSTRAINT fk_ep_employee
        FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE,
    CONSTRAINT fk_ep_project
        FOREIGN KEY (project_id) REFERENCES projects (project_id) ON DELETE CASCADE
);

COMMIT;

-- -----------------------------------------------------------------
-- STEP 3: Catalog and sales tables
-- -----------------------------------------------------------------
CREATE TABLE categories (
    category_id           SERIAL PRIMARY KEY,
    category_name          VARCHAR(120) NOT NULL,
    category_description    TEXT
);

CREATE TABLE products (
    product_id             SERIAL PRIMARY KEY,
    product_name            VARCHAR(160) NOT NULL,
    category_id              INTEGER,
    unit_price                NUMERIC(10,2) NOT NULL DEFAULT 0,
    stock_quantity             INTEGER NOT NULL DEFAULT 0,
    CONSTRAINT fk_products_category
        FOREIGN KEY (category_id) REFERENCES categories (category_id) ON DELETE CASCADE
);

CREATE TABLE customers (
    customer_id             SERIAL PRIMARY KEY,
    first_name               VARCHAR(80) NOT NULL,
    last_name                VARCHAR(80) NOT NULL,
    email_address              VARCHAR(160) NOT NULL UNIQUE,
    phone_number                VARCHAR(40),
    shipping_address              TEXT,
    created_at                    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id                  SERIAL PRIMARY KEY,
    customer_id                 INTEGER NOT NULL,
    order_date                    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status                    VARCHAR(40) NOT NULL DEFAULT 'PENDING',
    total_amount                     NUMERIC(14,2) NOT NULL DEFAULT 0,
    CONSTRAINT fk_orders_customer
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE
);

CREATE TABLE order_items (
    order_item_id               SERIAL PRIMARY KEY,
    order_id                      INTEGER NOT NULL,
    product_id                      INTEGER NOT NULL,
    quantity                          INTEGER NOT NULL DEFAULT 1,
    unit_price_at_purchase              NUMERIC(10,2) NOT NULL DEFAULT 0,
    CONSTRAINT fk_orderitems_order
        FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE,
    CONSTRAINT fk_orderitems_product
        FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE RESTRICT
);

CREATE TABLE audit_log (
    audit_id                    SERIAL PRIMARY KEY,
    affected_table                 VARCHAR(100) NOT NULL,
    operation_type                    VARCHAR(20) NOT NULL,
    changed_by_user                     VARCHAR(100),
    changed_at                             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_row_data                             JSON,
    new_row_data                                JSON
);

COMMIT;

-- -----------------------------------------------------------------
-- STEP 4: Demonstrate ALTER TABLE usage (auto-commit DDL, no views)
-- -----------------------------------------------------------------
ALTER TABLE employees ADD COLUMN department_notes TEXT;
ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN NOT NULL DEFAULT false;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER NOT NULL DEFAULT 0;

COMMIT;

-- -----------------------------------------------------------------
-- STEP 5: Create application users (idempotent)
-- -----------------------------------------------------------------
DROP USER IF EXISTS admin_user;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS app_readwrite_user;
CREATE USER app_readwrite_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS app_readonly_user;
CREATE USER app_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS hr_manager_user;
CREATE USER hr_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS reporting_user;
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- -----------------------------------------------------------------
-- STEP 6: Create group roles (idempotent)
-- -----------------------------------------------------------------
DROP ROLE IF EXISTS hr_role;
CREATE ROLE hr_role;

DROP ROLE IF EXISTS sales_role;
CREATE ROLE sales_role;

DROP ROLE IF EXISTS readonly_role;
CREATE ROLE readonly_role;

DROP ROLE IF EXISTS reporting_role;
CREATE ROLE reporting_role;

COMMIT;

-- -----------------------------------------------------------------
-- STEP 7: Assign users to roles
-- -----------------------------------------------------------------
GRANT hr_role TO hr_manager_user;
GRANT sales_role TO app_readwrite_user;
GRANT readonly_role TO app_readonly_user;
GRANT readonly_role TO reporting_user;
GRANT reporting_role TO reporting_user;

COMMIT;

-- -----------------------------------------------------------------
-- STEP 8: Schema level access
-- -----------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO admin_user, app_readwrite_user, app_readonly_user, hr_manager_user, reporting_user;
GRANT USAGE ON SCHEMA public TO hr_role, sales_role, readonly_role, reporting_role;

-- -----------------------------------------------------------------
-- STEP 9: Table level privileges
-- -----------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON orders, order_items, customers, products, categories TO app_readwrite_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_readwrite_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_readwrite_user;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_readwrite_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly_user;
REVOKE ALL PRIVILEGES ON audit_log FROM app_readonly_user;

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, employee_projects TO hr_role;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_role;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_role;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO hr_role;

GRANT SELECT, INSERT, UPDATE ON orders, order_items, customers TO sales_role;

GRANT SELECT ON products, categories, orders, order_items, customers TO reporting_role;

COMMIT;

-- -----------------------------------------------------------------
-- STEP 10: Fine grained revoke examples
-- -----------------------------------------------------------------
REVOKE INSERT, UPDATE, DELETE ON employees FROM readonly_role;
REVOKE ALL PRIVILEGES ON audit_log FROM readonly_role;
REVOKE ALL PRIVILEGES ON audit_log FROM sales_role;
REVOKE ALL PRIVILEGES ON audit_log FROM reporting_role;

COMMIT;