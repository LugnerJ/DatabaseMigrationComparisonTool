-- =========================================================
-- SECTION 1: DATABASE CREATION
-- =========================================================
DROP DATABASE IF EXISTS company_analytics;
CREATE DATABASE company_analytics;
COMMIT;

-- =========================================================
-- SECTION 2: ROLE / USER MANAGEMENT
-- =========================================================
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS hr_manager;
CREATE ROLE hr_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS audit_inspector;
CREATE ROLE audit_inspector WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
COMMIT;

-- =========================================================
-- SECTION 3: DROP EXISTING TABLES (SAFE RE-CREATION PATTERN)
-- =========================================================
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_log;

-- =========================================================
-- SECTION 4: TABLE CREATION
-- =========================================================
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(120) NOT NULL,
    department_code     VARCHAR(10) NOT NULL,
    location             VARCHAR(200),
    established_date     DATE NOT NULL DEFAULT CURRENT_DATE,
    annual_budget        NUMERIC(14,2) DEFAULT 0.00,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(80) NOT NULL,
    last_name            VARCHAR(80) NOT NULL,
    email                VARCHAR(150) NOT NULL,
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary               NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id        INTEGER,
    manager_id           INTEGER,
    employment_status    VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at           TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE projects (
    project_id           SERIAL PRIMARY KEY,
    project_name         VARCHAR(150) NOT NULL,
    description          TEXT,
    start_date           DATE NOT NULL,
    end_date             DATE,
    total_budget         NUMERIC(14,2) DEFAULT 0.00,
    priority_level        SMALLINT DEFAULT 1,
    department_id         INTEGER
);

CREATE TABLE employee_projects (
    employee_project_id   SERIAL PRIMARY KEY,
    employee_id            INTEGER NOT NULL,
    project_id             INTEGER NOT NULL,
    role_in_project        VARCHAR(100),
    allocated_hours        NUMERIC(6,2) DEFAULT 0,
    assigned_at             TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE categories (
    category_id           SERIAL PRIMARY KEY,
    category_name          VARCHAR(120) NOT NULL,
    parent_category_id      INTEGER,
    description             TEXT
);

CREATE TABLE products (
    product_id            SERIAL PRIMARY KEY,
    product_name           VARCHAR(200) NOT NULL,
    sku                    VARCHAR(60) NOT NULL,
    category_id             INTEGER,
    unit_price               NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    stock_quantity           INTEGER NOT NULL DEFAULT 0,
    is_discontinued          BOOLEAN NOT NULL DEFAULT FALSE,
    created_at               TIMESTAMP NOT NULL DEFAULT NOW()
);

CREATE TABLE customers (
    customer_id            SERIAL PRIMARY KEY,
    full_name               VARCHAR(150) NOT NULL,
    email                    VARCHAR(150) NOT NULL,
    phone_number              VARCHAR(30),
    registration_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_points              INTEGER DEFAULT 0,
    is_vip                       BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE orders (
    order_id                SERIAL PRIMARY KEY,
    customer_id               INTEGER NOT NULL,
    order_date                 TIMESTAMP NOT NULL DEFAULT NOW(),
    order_status                 VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    total_amount                  NUMERIC(14,2) DEFAULT 0.00,
    shipping_address                TEXT,
    expected_delivery                DATE
);

CREATE TABLE order_items (
    order_item_id             SERIAL PRIMARY KEY,
    order_id                   INTEGER NOT NULL,
    product_id                   INTEGER NOT NULL,
    quantity                       INTEGER NOT NULL DEFAULT 1,
    unit_price_at_purchase           NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    discount_percentage                NUMERIC(5,2) DEFAULT 0.00
);

CREATE TABLE audit_log (
    audit_id                   SERIAL PRIMARY KEY,
    table_name                    VARCHAR(100) NOT NULL,
    operation_type                  VARCHAR(20) NOT NULL,
    changed_by                        VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at                          TIMESTAMP NOT NULL DEFAULT NOW(),
    old_data                              TEXT,
    new_data                                TEXT
);

COMMIT;

-- =========================================================
-- SECTION 5: FOREIGN KEY CONSTRAINTS (AUTOCOMMIT, NEW TABLES ONLY)
-- =========================================================
ALTER TABLE employees ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments (department_id);
ALTER TABLE employees ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id);
ALTER TABLE projects ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id) REFERENCES departments (department_id);
ALTER TABLE employee_projects ADD CONSTRAINT fk_empproj_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id);
ALTER TABLE employee_projects ADD CONSTRAINT fk_empproj_project FOREIGN KEY (project_id) REFERENCES projects (project_id);
ALTER TABLE categories ADD CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories (category_id);
ALTER TABLE products ADD CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (category_id);
ALTER TABLE orders ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id);
ALTER TABLE order_items ADD CONSTRAINT fk_orderitems_order FOREIGN KEY (order_id) REFERENCES orders (order_id);
ALTER TABLE order_items ADD CONSTRAINT fk_orderitems_product FOREIGN KEY (product_id) REFERENCES products (product_id);

-- =========================================================
-- SECTION 6: GRANTS AND PERMISSIONS
-- =========================================================
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT ON departments, employees, projects, employee_projects TO app_readonly;
GRANT SELECT ON categories, products, customers, orders, order_items TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON orders, order_items, customers, products, categories TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_writer;

GRANT SELECT, INSERT, UPDATE ON employees, departments, projects, employee_projects TO hr_manager;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_manager;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO hr_manager;

GRANT SELECT ON audit_log TO audit_inspector;
REVOKE INSERT, UPDATE, DELETE ON audit_log FROM audit_inspector;
REVOKE ALL ON employees FROM app_readonly;
REVOKE ALL ON audit_log FROM app_writer;

COMMIT;