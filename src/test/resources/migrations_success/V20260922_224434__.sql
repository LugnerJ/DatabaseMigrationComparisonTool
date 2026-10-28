-- =========================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles/users, multiple related tables, indexes and permissions
-- Designed to be re-runnable: existing entities are dropped before creation
-- =========================================================================

-- -------------------------------------------------------------------------
-- SECTION 1: DROP EXISTING TABLES (reverse dependency order, no CASCADE)
-- -------------------------------------------------------------------------
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- -------------------------------------------------------------------------
-- SECTION 2: DROP EXISTING ROLES/USERS
-- -------------------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS hr_manager_user;

-- -------------------------------------------------------------------------
-- SECTION 3: CREATE ROLES AND USERS
-- -------------------------------------------------------------------------
CREATE ROLE app_admin
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB;

CREATE ROLE app_readwrite
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_readonly
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE hr_manager_user
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

-- -------------------------------------------------------------------------
-- SECTION 4: CREATE CORE ORGANIZATIONAL TABLES
-- -------------------------------------------------------------------------
CREATE TABLE departments (
    department_id       SERIAL PRIMARY KEY,
    department_name      VARCHAR(150) NOT NULL,
    location             VARCHAR(150),
    budget_allocation    NUMERIC(14,2) DEFAULT 0.00,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                VARCHAR(255) NOT NULL UNIQUE,
    phone_number         VARCHAR(30),
    department_id        INTEGER,
    manager_id           INTEGER,
    salary               NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title            VARCHAR(150),
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id           SERIAL PRIMARY KEY,
    project_name          VARCHAR(200) NOT NULL,
    description           TEXT,
    start_date            DATE NOT NULL,
    end_date              DATE,
    budget                NUMERIC(14,2) DEFAULT 0.00,
    department_id         INTEGER,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id           INTEGER NOT NULL,
    project_id            INTEGER NOT NULL,
    role_on_project        VARCHAR(150),
    assigned_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated        NUMERIC(6,2) DEFAULT 0.00,
    PRIMARY KEY (employee_id, project_id)
);

-- -------------------------------------------------------------------------
-- SECTION 5: CREATE CUSTOMER / ORDER RELATED TABLES
-- -------------------------------------------------------------------------
CREATE TABLE customers (
    customer_id           SERIAL PRIMARY KEY,
    customer_name          VARCHAR(200) NOT NULL,
    email                  VARCHAR(255) NOT NULL UNIQUE,
    phone                  VARCHAR(30),
    address_line1          VARCHAR(255),
    address_line2          VARCHAR(255),
    city                   VARCHAR(100),
    country                VARCHAR(100),
    registered_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id               SERIAL PRIMARY KEY,
    customer_id            INTEGER NOT NULL,
    order_date             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status                 VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount           NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipped_date           TIMESTAMP,
    notes                  TEXT
);

CREATE TABLE order_items (
    order_item_id          SERIAL PRIMARY KEY,
    order_id               INTEGER NOT NULL,
    product_name           VARCHAR(200) NOT NULL,
    quantity               INTEGER NOT NULL DEFAULT 1,
    unit_price             NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    line_total             NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

-- -------------------------------------------------------------------------
-- SECTION 6: AUDIT LOG TABLE
-- -------------------------------------------------------------------------
CREATE TABLE audit_log (
    log_id                 SERIAL PRIMARY KEY,
    table_name             VARCHAR(100) NOT NULL,
    operation              VARCHAR(20) NOT NULL,
    changed_by             VARCHAR(150),
    changed_at             TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data               TEXT,
    new_data               TEXT
);

-- -------------------------------------------------------------------------
-- SECTION 7: ADD FOREIGN KEY CONSTRAINTS VIA ALTER TABLE
-- -------------------------------------------------------------------------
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

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_orderitems_order
    FOREIGN KEY (order_id) REFERENCES orders (order_id);

-- -------------------------------------------------------------------------
-- SECTION 8: CREATE SUPPORTING INDEXES
-- -------------------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_orderitems_order_id ON order_items (order_id);
CREATE INDEX idx_customers_email ON customers (email);
CREATE INDEX idx_employees_email ON employees (email);

-- -------------------------------------------------------------------------
-- SECTION 9: GRANT PERMISSIONS TO ROLES
-- -------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON departments TO app_admin;
GRANT ALL PRIVILEGES ON employees TO app_admin;
GRANT ALL PRIVILEGES ON projects TO app_admin;
GRANT ALL PRIVILEGES ON employee_projects TO app_admin;
GRANT ALL PRIVILEGES ON customers TO app_admin;
GRANT ALL PRIVILEGES ON orders TO app_admin;
GRANT ALL PRIVILEGES ON order_items TO app_admin;
GRANT ALL PRIVILEGES ON audit_log TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_readwrite;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON employee_projects TO app_readonly;
GRANT SELECT ON customers TO app_readonly;
GRANT SELECT ON orders TO app_readonly;
GRANT SELECT ON order_items TO app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON employees TO hr_manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO hr_manager_user;
GRANT SELECT ON employee_projects TO hr_manager_user;
GRANT SELECT ON projects TO hr_manager_user;

-- -------------------------------------------------------------------------
-- SECTION 10: REVOKE SENSITIVE PERMISSIONS FROM READONLY ROLE
-- -------------------------------------------------------------------------
REVOKE INSERT, UPDATE, DELETE ON departments FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON employees FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON projects FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON employee_projects FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON customers FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON orders FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON order_items FROM app_readonly;
REVOKE INSERT, UPDATE, DELETE ON audit_log FROM app_readonly;