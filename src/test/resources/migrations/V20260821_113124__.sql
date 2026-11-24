-- ============================================================
-- COMPLEX MULTI-STEP MIGRATION SCRIPT
-- Creates a new database, roles/users, schemas, tables,
-- constraints, indexes and grants permissions.
-- ============================================================

-- ------------------------------------------------------------
-- STEP 1: Create a dedicated database for analytics workloads
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS company_analytics_db;
CREATE DATABASE company_analytics_db;

-- ------------------------------------------------------------
-- STEP 2: Create roles / users with proper privileges
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_role;
CREATE ROLE app_admin_role LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readwrite_role;
CREATE ROLE app_readwrite_role LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly_role;
CREATE ROLE app_readonly_role LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_reporting_user;
CREATE ROLE app_reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 3: Drop existing tables (child tables first) to allow
-- re-running this migration safely
-- ------------------------------------------------------------
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

-- ------------------------------------------------------------
-- STEP 4: Create core organizational tables
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    department_code     VARCHAR(20) NOT NULL,
    created_at          TIMESTAMP NOT NULL DEFAULT NOW(),
    updated_at          TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name          VARCHAR(100) NOT NULL,
    last_name           VARCHAR(100) NOT NULL,
    email               VARCHAR(255) NOT NULL,
    hire_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    salary              NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id       INTEGER,
    manager_id          INTEGER,
    is_active           BOOLEAN NOT NULL DEFAULT TRUE,
    created_at          TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE projects (
    project_id          SERIAL PRIMARY KEY,
    project_name         VARCHAR(200) NOT NULL,
    project_description  TEXT,
    start_date           DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date             DATE,
    budget                NUMERIC(14,2) NOT NULL DEFAULT 0,
    lead_employee_id      INTEGER,
    created_at            TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE employee_projects (
    employee_project_id  SERIAL PRIMARY KEY,
    employee_id          INTEGER NOT NULL,
    project_id           INTEGER NOT NULL,
    role_on_project       VARCHAR(100) NOT NULL DEFAULT 'contributor',
    allocation_percentage NUMERIC(5,2) NOT NULL DEFAULT 100,
    assigned_at            TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE audit_log (
    audit_id             BIGSERIAL PRIMARY KEY,
    table_name            VARCHAR(150) NOT NULL,
    operation_type         VARCHAR(20) NOT NULL,
    changed_by             VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    change_description      TEXT,
    changed_at              TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ------------------------------------------------------------
-- STEP 5: Create commerce related tables
-- ------------------------------------------------------------
CREATE TABLE customers (
    customer_id          SERIAL PRIMARY KEY,
    full_name              VARCHAR(200) NOT NULL,
    email_address           VARCHAR(255) NOT NULL,
    phone_number            VARCHAR(50),
    registration_date        DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_points            INTEGER NOT NULL DEFAULT 0,
    created_at                TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE categories (
    category_id          SERIAL PRIMARY KEY,
    category_name          VARCHAR(150) NOT NULL,
    parent_category_id      INTEGER,
    created_at                TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE products (
    product_id            SERIAL PRIMARY KEY,
    product_name             VARCHAR(200) NOT NULL,
    sku_code                  VARCHAR(80) NOT NULL,
    category_id                INTEGER,
    unit_price                  NUMERIC(10,2) NOT NULL DEFAULT 0,
    stock_quantity                INTEGER NOT NULL DEFAULT 0,
    is_discontinued                BOOLEAN NOT NULL DEFAULT FALSE,
    created_at                      TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE orders (
    order_id               SERIAL PRIMARY KEY,
    customer_id                INTEGER NOT NULL,
    order_status                 VARCHAR(50) NOT NULL DEFAULT 'pending',
    order_date                    TIMESTAMP NOT NULL DEFAULT NOW(),
    shipped_date                   TIMESTAMP,
    total_amount                    NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at                        TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE order_items (
    order_item_id             SERIAL PRIMARY KEY,
    order_id                    INTEGER NOT NULL,
    product_id                    INTEGER NOT NULL,
    quantity                        INTEGER NOT NULL DEFAULT 1,
    unit_price_at_purchase            NUMERIC(10,2) NOT NULL DEFAULT 0,
    line_total                          NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at                            TIMESTAMP NOT NULL DEFAULT NOW()
);

-- ------------------------------------------------------------
-- STEP 6: Add foreign key relationships (executed as separate
-- auto-committed ALTER TABLE statements, not on views)
-- ------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_lead_employee
    FOREIGN KEY (lead_employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_emp_proj_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_emp_proj_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE categories
    ADD CONSTRAINT fk_categories_parent
    FOREIGN KEY (parent_category_id) REFERENCES categories (category_id);

ALTER TABLE products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES categories (category_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_id) REFERENCES orders (order_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_product
    FOREIGN KEY (product_id) REFERENCES products (product_id);

-- ------------------------------------------------------------
-- STEP 7: Create helpful indexes for common query patterns
-- ------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_lead_employee_id ON projects (lead_employee_id);
CREATE INDEX idx_emp_proj_employee_id ON employee_projects (employee_id);
CREATE INDEX idx_emp_proj_project_id ON employee_projects (project_id);
CREATE INDEX idx_products_category_id ON products (category_id);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_customers_email_address ON customers (email_address);

-- ------------------------------------------------------------
-- STEP 8: Grant privileges to the previously created roles
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON TABLE departments TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE employee_projects TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE audit_log TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE customers TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE categories TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE products TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE orders TO app_admin_role;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_admin_role;

GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_projects TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE categories TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_readwrite_role;
GRANT INSERT ON TABLE audit_log TO app_readwrite_role;

GRANT SELECT ON TABLE departments TO app_readonly_role;
GRANT SELECT ON TABLE employees TO app_readonly_role;
GRANT SELECT ON TABLE projects TO app_readonly_role;
GRANT SELECT ON TABLE employee_projects TO app_readonly_role;
GRANT SELECT ON TABLE customers TO app_readonly_role;
GRANT SELECT ON TABLE categories TO app_readonly_role;
GRANT SELECT ON TABLE products TO app_readonly_role;
GRANT SELECT ON TABLE orders TO app_readonly_role;
GRANT SELECT ON TABLE order_items TO app_readonly_role;
GRANT SELECT ON TABLE audit_log TO app_readonly_role;

GRANT SELECT ON TABLE orders TO app_reporting_user;
GRANT SELECT ON TABLE order_items TO app_reporting_user;
GRANT SELECT ON TABLE customers TO app_reporting_user;
GRANT SELECT ON TABLE products TO app_reporting_user;

-- ------------------------------------------------------------
-- STEP 9: Grant sequence usage so INSERT operations can
-- generate serial identifiers correctly
-- ------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_role;