-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates schema objects, roles/users and configures permissions
-- ============================================================

-- ------------------------------------------------------------
-- 1. CLEAN UP EXISTING OBJECTS (idempotent re-creation)
-- ------------------------------------------------------------

DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_readwrite_role;
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_readwrite_user;
DROP ROLE IF EXISTS app_readonly_user;

-- ------------------------------------------------------------
-- 2. CREATE CORE TABLES
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(120) NOT NULL,
    department_location  VARCHAR(200),
    created_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    updated_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name            VARCHAR(80)  NOT NULL,
    last_name             VARCHAR(80)  NOT NULL,
    email                 VARCHAR(150) NOT NULL UNIQUE,
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id         INTEGER,
    manager_id            INTEGER,
    is_active             BOOLEAN NOT NULL DEFAULT TRUE,
    created_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    updated_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

CREATE TABLE projects (
    project_id           SERIAL PRIMARY KEY,
    project_name          VARCHAR(150) NOT NULL,
    project_description   TEXT,
    start_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date              DATE,
    budget                NUMERIC(14,2) DEFAULT 0,
    department_id         INTEGER,
    created_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    updated_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

CREATE TABLE employee_projects (
    employee_id           INTEGER NOT NULL,
    project_id            INTEGER NOT NULL,
    role_on_project        VARCHAR(100) NOT NULL DEFAULT 'contributor',
    assigned_at             TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_log (
    audit_id              BIGSERIAL PRIMARY KEY,
    table_name             VARCHAR(120) NOT NULL,
    operation_type          VARCHAR(20) NOT NULL,
    changed_by              VARCHAR(120),
    changed_at               TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    old_data                 TEXT,
    new_data                 TEXT
);

CREATE TABLE customers (
    customer_id           SERIAL PRIMARY KEY,
    customer_name           VARCHAR(150) NOT NULL,
    customer_email          VARCHAR(150) UNIQUE,
    customer_phone          VARCHAR(40),
    registration_date        TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    is_vip                    BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE categories (
    category_id           SERIAL PRIMARY KEY,
    category_name           VARCHAR(120) NOT NULL UNIQUE,
    category_description     TEXT
);

CREATE TABLE products (
    product_id            SERIAL PRIMARY KEY,
    product_name             VARCHAR(150) NOT NULL,
    product_sku               VARCHAR(60) NOT NULL UNIQUE,
    unit_price                NUMERIC(10,2) NOT NULL DEFAULT 0,
    stock_quantity             INTEGER NOT NULL DEFAULT 0,
    category_id                INTEGER,
    created_at                 TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW()
);

CREATE TABLE orders (
    order_id               SERIAL PRIMARY KEY,
    customer_id              INTEGER NOT NULL,
    order_date                 TIMESTAMP WITHOUT TIME ZONE DEFAULT NOW(),
    order_status                VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    total_amount                NUMERIC(14,2) NOT NULL DEFAULT 0
);

CREATE TABLE order_items (
    order_item_id            SERIAL PRIMARY KEY,
    order_id                   INTEGER NOT NULL,
    product_id                  INTEGER NOT NULL,
    quantity                     INTEGER NOT NULL DEFAULT 1,
    unit_price_at_purchase        NUMERIC(10,2) NOT NULL DEFAULT 0
);

-- ------------------------------------------------------------
-- 3. ADD FOREIGN KEY CONSTRAINTS (new tables, not existing columns)
-- ------------------------------------------------------------

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES categories (category_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_orderitems_order
    FOREIGN KEY (order_id) REFERENCES orders (order_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_orderitems_product
    FOREIGN KEY (product_id) REFERENCES products (product_id);

-- ------------------------------------------------------------
-- 4. CREATE ROLES AND USERS
-- ------------------------------------------------------------

CREATE ROLE app_readonly_role NOLOGIN;
CREATE ROLE app_readwrite_role NOLOGIN;
CREATE ROLE app_admin_role NOLOGIN;

CREATE ROLE app_readonly_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readwrite_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_readonly_role TO app_readonly_user;
GRANT app_readwrite_role TO app_readwrite_user;
GRANT app_admin_role TO app_admin_user;

-- ------------------------------------------------------------
-- 5. GRANT / REVOKE PERMISSIONS
-- ------------------------------------------------------------

REVOKE ALL ON departments, employees, projects, employee_projects, audit_log,
            customers, categories, products, orders, order_items
    FROM PUBLIC;

GRANT SELECT ON departments, employees, projects, employee_projects, audit_log,
            customers, categories, products, orders, order_items
    TO app_readonly_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects,
            employee_projects, customers, categories, products, orders, order_items
    TO app_readwrite_role;

GRANT SELECT, INSERT ON audit_log TO app_readwrite_role;

GRANT ALL PRIVILEGES ON departments, employees, projects, employee_projects,
            audit_log, customers, categories, products, orders, order_items
    TO app_admin_role;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_readwrite_role;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_readwrite_role;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_readwrite_role;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_readwrite_role;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO app_readwrite_role;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_readwrite_role;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_readwrite_role;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_readwrite_role;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_id_seq TO app_readwrite_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;

-- ------------------------------------------------------------
-- 6. SEED SOME BASE DATA FOR REFERENCE INTEGRITY TESTS
-- ------------------------------------------------------------

INSERT INTO departments (department_name, department_location)
VALUES
    ('Engineering', 'Building A, Floor 3'),
    ('Human Resources', 'Building B, Floor 1'),
    ('Sales', 'Building C, Floor 2');

INSERT INTO categories (category_name, category_description)
VALUES
    ('Electronics', 'Devices and electronic gadgets'),
    ('Furniture', 'Office and home furniture'),
    ('Stationery', 'Office supplies and stationery items');

INSERT INTO customers (customer_name, customer_email, customer_phone, is_vip)
VALUES
    ('Acme Corporation', 'contact@acme.example.com', '+1-555-0100', TRUE),
    ('Globex Industries', 'info@globex.example.com', '+1-555-0101', FALSE);

-- ============================================================
-- END OF MIGRATION SCRIPT
-- ============================================================