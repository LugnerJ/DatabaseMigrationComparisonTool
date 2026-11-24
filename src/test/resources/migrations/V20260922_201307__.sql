-- ============================================================================
-- COMPLEX MIGRATION SCRIPT: Enterprise HR / Sales Database with Roles
-- Target: PostgreSQL 16
-- ============================================================================

-- ----------------------------------------------------------------------------
-- STEP 1: DROP EXISTING TABLES (IN REVERSE DEPENDENCY ORDER) IF THEY EXIST
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ----------------------------------------------------------------------------
-- STEP 2: DROP EXISTING ROLES / USERS IF THEY EXIST
-- ----------------------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_writer_role;
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS hr_manager_role;

-- ----------------------------------------------------------------------------
-- STEP 3: CREATE ROLES / USERS WITH LOGIN PRIVILEGES
-- ----------------------------------------------------------------------------
CREATE ROLE app_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE app_writer_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE hr_manager_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------------------
-- STEP 4: CREATE CORE TABLE - DEPARTMENTS
-- ----------------------------------------------------------------------------
CREATE TABLE departments (
    department_id            SERIAL PRIMARY KEY,
    department_name           VARCHAR(150) NOT NULL,
    department_location       VARCHAR(200),
    department_budget         NUMERIC(14,2) DEFAULT 0.00,
    department_created_at     TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    department_is_active      BOOLEAN DEFAULT TRUE
);

-- ----------------------------------------------------------------------------
-- STEP 5: CREATE CORE TABLE - EMPLOYEES (SELF REFERENCING MANAGER RELATIONSHIP)
-- ----------------------------------------------------------------------------
CREATE TABLE employees (
    employee_id               SERIAL PRIMARY KEY,
    employee_first_name       VARCHAR(100) NOT NULL,
    employee_last_name        VARCHAR(100) NOT NULL,
    employee_email            VARCHAR(200) NOT NULL,
    employee_phone            VARCHAR(30),
    employee_hire_date        DATE NOT NULL DEFAULT CURRENT_DATE,
    employee_salary           NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    employee_department_id    INTEGER,
    employee_manager_id       INTEGER,
    employee_created_at       TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- STEP 6: CREATE CORE TABLE - PROJECTS
-- ----------------------------------------------------------------------------
CREATE TABLE projects (
    project_id                SERIAL PRIMARY KEY,
    project_name               VARCHAR(200) NOT NULL,
    project_start_date         DATE,
    project_end_date           DATE,
    project_budget             NUMERIC(14,2) DEFAULT 0.00,
    project_department_id      INTEGER,
    project_status              VARCHAR(50) DEFAULT 'PLANNED'
);

-- ----------------------------------------------------------------------------
-- STEP 7: CREATE JUNCTION TABLE - EMPLOYEE_PROJECTS (MANY TO MANY)
-- ----------------------------------------------------------------------------
CREATE TABLE employee_projects (
    employee_id                INTEGER NOT NULL,
    project_id                  INTEGER NOT NULL,
    assigned_role_name           VARCHAR(100) DEFAULT 'CONTRIBUTOR',
    assigned_date                DATE DEFAULT CURRENT_DATE,
    CONSTRAINT employee_projects_pk PRIMARY KEY (employee_id, project_id)
);

-- ----------------------------------------------------------------------------
-- STEP 8: CREATE CORE TABLE - CUSTOMERS
-- ----------------------------------------------------------------------------
CREATE TABLE customers (
    customer_id                 SERIAL PRIMARY KEY,
    customer_full_name           VARCHAR(200) NOT NULL,
    customer_email               VARCHAR(200) NOT NULL,
    customer_phone               VARCHAR(30),
    customer_address              VARCHAR(300),
    customer_created_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- STEP 9: CREATE CORE TABLE - PRODUCTS
-- ----------------------------------------------------------------------------
CREATE TABLE products (
    product_id                    SERIAL PRIMARY KEY,
    product_name                   VARCHAR(200) NOT NULL,
    product_description             TEXT,
    product_unit_price                NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    product_stock_quantity              INTEGER NOT NULL DEFAULT 0,
    product_created_at                    TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- STEP 10: CREATE CORE TABLE - ORDERS
-- ----------------------------------------------------------------------------
CREATE TABLE orders (
    order_id                        SERIAL PRIMARY KEY,
    order_customer_id                 INTEGER NOT NULL,
    order_date                          TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    order_status                          VARCHAR(50) DEFAULT 'PENDING',
    order_total_amount                       NUMERIC(14,2) DEFAULT 0.00
);

-- ----------------------------------------------------------------------------
-- STEP 11: CREATE CORE TABLE - ORDER_ITEMS
-- ----------------------------------------------------------------------------
CREATE TABLE order_items (
    order_item_id                       SERIAL PRIMARY KEY,
    order_item_order_id                    INTEGER NOT NULL,
    order_item_product_id                     INTEGER NOT NULL,
    order_item_quantity                          INTEGER NOT NULL DEFAULT 1,
    order_item_unit_price                           NUMERIC(12,2) NOT NULL DEFAULT 0.00
);

-- ----------------------------------------------------------------------------
-- STEP 12: CREATE AUDIT TABLE FOR TRACKING CHANGES ACROSS THE SCHEMA
-- ----------------------------------------------------------------------------
CREATE TABLE audit_log (
    audit_log_id                            SERIAL PRIMARY KEY,
    audit_table_name                           VARCHAR(150) NOT NULL,
    audit_operation_type                          VARCHAR(20) NOT NULL,
    audit_changed_by                                 VARCHAR(150),
    audit_changed_at                                    TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    audit_old_data                                         TEXT,
    audit_new_data                                            TEXT
);

-- ----------------------------------------------------------------------------
-- STEP 13: ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT, NOT ON VIEWS)
-- ----------------------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT employees_department_fk
    FOREIGN KEY (employee_department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT employees_manager_fk
    FOREIGN KEY (employee_manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    ADD CONSTRAINT projects_department_fk
    FOREIGN KEY (project_department_id) REFERENCES departments (department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT employee_projects_employee_fk
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT employee_projects_project_fk
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE orders
    ADD CONSTRAINT orders_customer_fk
    FOREIGN KEY (order_customer_id) REFERENCES customers (customer_id);

ALTER TABLE order_items
    ADD CONSTRAINT order_items_order_fk
    FOREIGN KEY (order_item_order_id) REFERENCES orders (order_id);

ALTER TABLE order_items
    ADD CONSTRAINT order_items_product_fk
    FOREIGN KEY (order_item_product_id) REFERENCES products (product_id);

-- ----------------------------------------------------------------------------
-- STEP 14: REVOKE DEFAULT PUBLIC PRIVILEGES ON ALL NEW TABLES
-- ----------------------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON employee_projects FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

-- ----------------------------------------------------------------------------
-- STEP 15: GRANT FULL PRIVILEGES TO ADMIN ROLE
-- ----------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON departments TO app_admin_role;
GRANT ALL PRIVILEGES ON employees TO app_admin_role;
GRANT ALL PRIVILEGES ON projects TO app_admin_role;
GRANT ALL PRIVILEGES ON employee_projects TO app_admin_role;
GRANT ALL PRIVILEGES ON customers TO app_admin_role;
GRANT ALL PRIVILEGES ON products TO app_admin_role;
GRANT ALL PRIVILEGES ON orders TO app_admin_role;
GRANT ALL PRIVILEGES ON order_items TO app_admin_role;
GRANT ALL PRIVILEGES ON audit_log TO app_admin_role;

-- ----------------------------------------------------------------------------
-- STEP 16: GRANT SELECT, INSERT, UPDATE PRIVILEGES TO WRITER ROLE
-- ----------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON departments TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON employees TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON projects TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON customers TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON products TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON orders TO app_writer_role;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_writer_role;
GRANT SELECT, INSERT ON audit_log TO app_writer_role;

-- ----------------------------------------------------------------------------
-- STEP 17: GRANT SELECT ONLY PRIVILEGES TO READONLY ROLE
-- ----------------------------------------------------------------------------
GRANT SELECT ON departments TO app_readonly_role;
GRANT SELECT ON employees TO app_readonly_role;
GRANT SELECT ON projects TO app_readonly_role;
GRANT SELECT ON employee_projects TO app_readonly_role;
GRANT SELECT ON customers TO app_readonly_role;
GRANT SELECT ON products TO app_readonly_role;
GRANT SELECT ON orders TO app_readonly_role;
GRANT SELECT ON order_items TO app_readonly_role;
GRANT SELECT ON audit_log TO app_readonly_role;

-- ----------------------------------------------------------------------------
-- STEP 18: GRANT SPECIFIC PRIVILEGES TO HR MANAGER ROLE ON HR RELATED TABLES
-- ----------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager_role;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager_role;
GRANT SELECT ON employee_projects TO hr_manager_role;
GRANT SELECT ON projects TO hr_manager_role;

-- ----------------------------------------------------------------------------
-- STEP 19: GRANT USAGE ON SEQUENCES TO RELEVANT ROLES FOR SERIAL COLUMNS
-- ----------------------------------------------------------------------------
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_writer_role;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_log_id_seq TO app_writer_role;

GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_manager_role;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_manager_role;