-- ============================================================
-- COMPLEX DATABASE MIGRATION SCRIPT
-- Creates roles, tables, relationships and grants permissions
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- Drop existing roles if they already exist, then recreate them
-- ------------------------------------------------------------

DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS hr_writer;
CREATE ROLE hr_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_readonly;
CREATE ROLE hr_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS sales_service;
CREATE ROLE sales_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS audit_service;
CREATE ROLE audit_service WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (children first, no CASCADE)
-- ------------------------------------------------------------

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS audit_log;

-- ------------------------------------------------------------
-- SECTION 3: TABLE CREATION - HUMAN RESOURCES DOMAIN
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id        SERIAL PRIMARY KEY,
    department_name       VARCHAR(150) NOT NULL,
    location              VARCHAR(200),
    budget                NUMERIC(14,2) DEFAULT 0,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id           SERIAL PRIMARY KEY,
    first_name            VARCHAR(100) NOT NULL,
    last_name             VARCHAR(100) NOT NULL,
    email                 VARCHAR(200) NOT NULL UNIQUE,
    phone                 VARCHAR(50),
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                NUMERIC(12,2) NOT NULL DEFAULT 0,
    department_id         INTEGER,
    manager_id             INTEGER
);

CREATE TABLE projects (
    project_id            SERIAL PRIMARY KEY,
    project_name           VARCHAR(200) NOT NULL,
    start_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date               DATE,
    budget                 NUMERIC(14,2) DEFAULT 0,
    department_id          INTEGER
);

CREATE TABLE employee_projects (
    employee_id            INTEGER NOT NULL,
    project_id             INTEGER NOT NULL,
    role_on_project         VARCHAR(100),
    hours_allocated         NUMERIC(6,2) DEFAULT 0,
    PRIMARY KEY (employee_id, project_id)
);

-- ------------------------------------------------------------
-- SECTION 4: TABLE CREATION - SALES / CATALOG DOMAIN
-- ------------------------------------------------------------

CREATE TABLE categories (
    category_id            SERIAL PRIMARY KEY,
    category_name            VARCHAR(150) NOT NULL,
    description              TEXT
);

CREATE TABLE products (
    product_id               SERIAL PRIMARY KEY,
    product_name              VARCHAR(200) NOT NULL,
    category_id                INTEGER,
    unit_price                 NUMERIC(10,2) NOT NULL DEFAULT 0,
    stock_quantity              INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE customers (
    customer_id                 SERIAL PRIMARY KEY,
    customer_name                 VARCHAR(200) NOT NULL,
    email                          VARCHAR(200) NOT NULL UNIQUE,
    address                        VARCHAR(300),
    phone                           VARCHAR(50)
);

CREATE TABLE orders (
    order_id                      SERIAL PRIMARY KEY,
    customer_id                    INTEGER,
    order_date                      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status                           VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount                     NUMERIC(14,2) NOT NULL DEFAULT 0
);

CREATE TABLE order_items (
    order_item_id                   SERIAL PRIMARY KEY,
    order_id                          INTEGER NOT NULL,
    product_id                         INTEGER NOT NULL,
    quantity                            INTEGER NOT NULL DEFAULT 1,
    unit_price                           NUMERIC(10,2) NOT NULL DEFAULT 0
);

-- ------------------------------------------------------------
-- SECTION 5: TABLE CREATION - AUDIT DOMAIN
-- ------------------------------------------------------------

CREATE TABLE audit_log (
    log_id                                SERIAL PRIMARY KEY,
    table_name                             VARCHAR(150) NOT NULL,
    operation                               VARCHAR(20) NOT NULL,
    changed_by                               VARCHAR(150),
    changed_at                                TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data                                   JSONB,
    new_data                                    JSONB
);

-- ------------------------------------------------------------
-- SECTION 6: FOREIGN KEY CONSTRAINTS (via ALTER TABLE)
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
-- SECTION 7: GRANT PERMISSIONS TO ROLES
-- ------------------------------------------------------------

GRANT CONNECT ON DATABASE postgres TO hr_admin, hr_writer, hr_readonly, sales_service, audit_service;

GRANT ALL PRIVILEGES ON TABLE departments, employees, projects, employee_projects TO hr_admin;
GRANT ALL PRIVILEGES ON SEQUENCE departments_department_id_seq, employees_employee_id_seq, projects_project_id_seq TO hr_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE departments, employees, projects, employee_projects TO hr_writer;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq, employees_employee_id_seq, projects_project_id_seq TO hr_writer;

GRANT SELECT ON TABLE departments, employees, projects, employee_projects TO hr_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories, products, customers, orders, order_items TO sales_service;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq, products_product_id_seq, customers_customer_id_seq, orders_order_id_seq, order_items_order_item_id_seq TO sales_service;

GRANT SELECT, INSERT ON TABLE audit_log TO audit_service;
GRANT USAGE, SELECT ON SEQUENCE audit_log_log_id_seq TO audit_service;

GRANT SELECT ON TABLE audit_log TO hr_admin;

REVOKE ALL PRIVILEGES ON TABLE customers FROM hr_readonly;
REVOKE ALL PRIVILEGES ON TABLE orders FROM hr_readonly;