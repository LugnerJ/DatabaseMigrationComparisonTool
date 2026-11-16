-- ============================================================================
-- MIGRATION: Enterprise Resource Management Schema
-- Creates roles/users, core business tables, relationships, and permissions
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- ----------------------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin_role;
DROP ROLE IF EXISTS hr_manager_role;
DROP ROLE IF EXISTS hr_readonly_role;
DROP ROLE IF EXISTS sales_admin_role;
DROP ROLE IF EXISTS sales_readonly_role;
DROP ROLE IF EXISTS audit_service_role;

CREATE ROLE hr_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE hr_manager_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE sales_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE sales_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE audit_service_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (IN DEPENDENCY-SAFE ORDER)
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_log;

-- ----------------------------------------------------------------------------
-- SECTION 3: CORE TABLE CREATION
-- ----------------------------------------------------------------------------

CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(150) NOT NULL,
    location             VARCHAR(255),
    budget               NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    established_on       DATE NOT NULL DEFAULT CURRENT_DATE,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name            VARCHAR(100) NOT NULL,
    last_name             VARCHAR(100) NOT NULL,
    email                 VARCHAR(255) NOT NULL UNIQUE,
    phone_number          VARCHAR(30),
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    department_id         INTEGER,
    manager_id            INTEGER,
    employment_status     VARCHAR(20) NOT NULL DEFAULT 'ACTIVE'
                           CHECK (employment_status IN ('ACTIVE','INACTIVE','TERMINATED','ON_LEAVE')),
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id            SERIAL PRIMARY KEY,
    project_name           VARCHAR(200) NOT NULL,
    project_description    TEXT,
    start_date             DATE NOT NULL,
    end_date               DATE,
    budget                 NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    department_id          INTEGER,
    project_status         VARCHAR(20) NOT NULL DEFAULT 'PLANNED'
                            CHECK (project_status IN ('PLANNED','IN_PROGRESS','COMPLETED','CANCELLED'))
);

CREATE TABLE employee_projects (
    employee_id           INTEGER NOT NULL,
    project_id            INTEGER NOT NULL,
    project_role           VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated        NUMERIC(6,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT employee_projects_pk PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE categories (
    category_id           SERIAL PRIMARY KEY,
    category_name          VARCHAR(150) NOT NULL UNIQUE,
    category_description   TEXT,
    created_at             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id            SERIAL PRIMARY KEY,
    product_name           VARCHAR(200) NOT NULL,
    category_id            INTEGER,
    unit_price              NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity          INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_active               BOOLEAN NOT NULL DEFAULT TRUE,
    created_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id            SERIAL PRIMARY KEY,
    company_name            VARCHAR(200) NOT NULL,
    contact_name             VARCHAR(150),
    email                    VARCHAR(255) NOT NULL UNIQUE,
    phone_number             VARCHAR(30),
    billing_address           TEXT,
    country                   VARCHAR(100),
    customer_since             DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE orders (
    order_id                 SERIAL PRIMARY KEY,
    customer_id               INTEGER NOT NULL,
    order_date                 DATE NOT NULL DEFAULT CURRENT_DATE,
    ship_date                   DATE,
    total_amount                NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    order_status                 VARCHAR(20) NOT NULL DEFAULT 'PENDING'
                                  CHECK (order_status IN ('PENDING','SHIPPED','DELIVERED','CANCELLED'))
);

CREATE TABLE order_items (
    order_item_id             SERIAL PRIMARY KEY,
    order_id                   INTEGER NOT NULL,
    product_id                  INTEGER NOT NULL,
    quantity                     INTEGER NOT NULL CHECK (quantity > 0),
    unit_price                    NUMERIC(10,2) NOT NULL,
    discount_percentage             NUMERIC(5,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE audit_log (
    log_id                      BIGSERIAL PRIMARY KEY,
    affected_table                VARCHAR(150) NOT NULL,
    operation_type                  VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    changed_by                       VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    changed_at                        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_row_data                        TEXT,
    new_row_data                        TEXT
);

-- ----------------------------------------------------------------------------
-- SECTION 4: FOREIGN KEY CONSTRAINTS
-- ----------------------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id)
        REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id)
        REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department FOREIGN KEY (department_id)
        REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_employee FOREIGN KEY (employee_id)
        REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_empproj_project FOREIGN KEY (project_id)
        REFERENCES projects (project_id);

ALTER TABLE products
    ADD CONSTRAINT fk_products_category FOREIGN KEY (category_id)
        REFERENCES categories (category_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_orderitems_order FOREIGN KEY (order_id)
        REFERENCES orders (order_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_orderitems_product FOREIGN KEY (product_id)
        REFERENCES products (product_id);

-- ----------------------------------------------------------------------------
-- SECTION 5: PERMISSIONS AND GRANTS
-- ----------------------------------------------------------------------------

REVOKE ALL ON departments, employees, projects, employee_projects FROM PUBLIC;
REVOKE ALL ON categories, products, customers, orders, order_items FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO hr_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO hr_admin_role;

GRANT SELECT, UPDATE ON departments TO hr_manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO hr_manager_role;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO hr_manager_role;

GRANT SELECT ON departments TO hr_readonly_role;
GRANT SELECT ON employees TO hr_readonly_role;
GRANT SELECT ON projects TO hr_readonly_role;
GRANT SELECT ON employee_projects TO hr_readonly_role;

GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO sales_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO sales_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO sales_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO sales_admin_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO sales_admin_role;

GRANT SELECT ON categories TO sales_readonly_role;
GRANT SELECT ON products TO sales_readonly_role;
GRANT SELECT ON customers TO sales_readonly_role;
GRANT SELECT ON orders TO sales_readonly_role;
GRANT SELECT ON order_items TO sales_readonly_role;

GRANT SELECT, INSERT ON audit_log TO audit_service_role;
GRANT SELECT ON departments, employees, projects, employee_projects TO audit_service_role;
GRANT SELECT ON categories, products, customers, orders, order_items TO audit_service_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO sales_admin_role;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO audit_service_role;

-- ----------------------------------------------------------------------------
-- SECTION 6: FINAL SANITY GRANTS FOR SCHEMA USAGE
-- ----------------------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO hr_admin_role;
GRANT USAGE ON SCHEMA public TO hr_manager_role;
GRANT USAGE ON SCHEMA public TO hr_readonly_role;
GRANT USAGE ON SCHEMA public TO sales_admin_role;
GRANT USAGE ON SCHEMA public TO sales_readonly_role;
GRANT USAGE ON SCHEMA public TO audit_service_role;