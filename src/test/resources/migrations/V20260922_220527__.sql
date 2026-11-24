-- ============================================================
-- COMPLEX MIGRATION: ENTERPRISE RESOURCE MANAGEMENT SCHEMA
-- ============================================================
-- This migration creates a full relational schema for managing
-- departments, employees, projects, tasks, customers, orders,
-- order items, an audit log table, and role based permissions.
-- It also creates dedicated PostgreSQL roles/users and applies
-- granular privilege grants across the created tables.
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: DROP EXISTING TABLES (IN SAFE DEPENDENCY ORDER)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS roles_permissions;

-- ------------------------------------------------------------
-- SECTION 2: CREATE CORE ORGANIZATIONAL TABLES
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id        SERIAL PRIMARY KEY,
    department_name       VARCHAR(150) NOT NULL UNIQUE,
    department_budget     NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (department_budget >= 0),
    department_created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    department_active     BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id          SERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                 VARCHAR(255) NOT NULL UNIQUE,
    department_id         INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    manager_id            INTEGER REFERENCES employees(employee_id),
    salary                NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active             BOOLEAN NOT NULL DEFAULT TRUE,
    employee_notes        TEXT
);

-- ------------------------------------------------------------
-- SECTION 3: CREATE PROJECT AND TASK MANAGEMENT TABLES
-- ------------------------------------------------------------
CREATE TABLE projects (
    project_id            SERIAL PRIMARY KEY,
    project_name           VARCHAR(200) NOT NULL,
    department_id          INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    project_budget          NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (project_budget >= 0),
    start_date              DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date                DATE,
    project_status           VARCHAR(50) NOT NULL DEFAULT 'PLANNED' CHECK (project_status IN ('PLANNED','ACTIVE','COMPLETED','CANCELLED'))
);

CREATE TABLE tasks (
    task_id                SERIAL PRIMARY KEY,
    project_id              INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
    assigned_to              INTEGER REFERENCES employees(employee_id),
    task_title                VARCHAR(255) NOT NULL,
    task_description          TEXT,
    task_status                 VARCHAR(50) NOT NULL DEFAULT 'OPEN' CHECK (task_status IN ('OPEN','IN_PROGRESS','BLOCKED','DONE')),
    task_priority                SMALLINT NOT NULL DEFAULT 3 CHECK (task_priority BETWEEN 1 AND 5),
    due_date                     DATE
);

-- ------------------------------------------------------------
-- SECTION 4: CREATE CUSTOMER AND SALES TABLES
-- ------------------------------------------------------------
CREATE TABLE customers (
    customer_id             SERIAL PRIMARY KEY,
    company_name              VARCHAR(200) NOT NULL,
    contact_name               VARCHAR(150),
    contact_email               VARCHAR(255) UNIQUE,
    contact_phone                VARCHAR(50),
    billing_address               TEXT,
    customer_since                DATE NOT NULL DEFAULT CURRENT_DATE
);

CREATE TABLE orders (
    order_id                  SERIAL PRIMARY KEY,
    customer_id                 INTEGER NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date                    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status                   VARCHAR(50) NOT NULL DEFAULT 'PENDING' CHECK (order_status IN ('PENDING','SHIPPED','DELIVERED','CANCELLED')),
    total_amount                    NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (total_amount >= 0)
);

CREATE TABLE order_items (
    order_item_id               SERIAL PRIMARY KEY,
    order_id                      INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_name                    VARCHAR(200) NOT NULL,
    quantity                          INTEGER NOT NULL CHECK (quantity > 0),
    unit_price                         NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0)
);

-- ------------------------------------------------------------
-- SECTION 5: CREATE AUDIT LOG AND PERMISSIONS TABLES
-- ------------------------------------------------------------
CREATE TABLE audit_log (
    audit_id                    SERIAL PRIMARY KEY,
    table_name                    VARCHAR(150) NOT NULL,
    operation_type                  VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    changed_by                        VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    changed_at                          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data_text                         TEXT,
    new_data_text                          TEXT
);

CREATE TABLE roles_permissions (
    permission_id                 SERIAL PRIMARY KEY,
    role_name                       VARCHAR(100) NOT NULL,
    permission_name                   VARCHAR(150) NOT NULL,
    granted_at                          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (role_name, permission_name)
);

-- ------------------------------------------------------------
-- SECTION 6: DROP AND RECREATE APPLICATION ROLES / USERS
-- ------------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
DROP ROLE IF EXISTS sales_manager;
DROP ROLE IF EXISTS project_viewer;
DROP ROLE IF EXISTS audit_reader;

CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER CREATEDB;
CREATE ROLE sales_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER;
CREATE ROLE project_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER;
CREATE ROLE audit_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER;

-- ------------------------------------------------------------
-- SECTION 7: GRANT SCHEMA USAGE TO ALL NEW ROLES
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO hr_admin;
GRANT USAGE ON SCHEMA public TO sales_manager;
GRANT USAGE ON SCHEMA public TO project_viewer;
GRANT USAGE ON SCHEMA public TO audit_reader;

-- ------------------------------------------------------------
-- SECTION 8: GRANT PRIVILEGES FOR HR_ADMIN ROLE
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT ON projects TO hr_admin;
GRANT SELECT ON tasks TO hr_admin;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO hr_admin;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO hr_admin;

-- ------------------------------------------------------------
-- SECTION 9: GRANT PRIVILEGES FOR SALES_MANAGER ROLE
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO sales_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO sales_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO sales_manager;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO sales_manager;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO sales_manager;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO sales_manager;

-- ------------------------------------------------------------
-- SECTION 10: GRANT PRIVILEGES FOR PROJECT_VIEWER ROLE
-- ------------------------------------------------------------
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON tasks TO project_viewer;
GRANT SELECT ON employees TO project_viewer;
GRANT SELECT ON departments TO project_viewer;

-- ------------------------------------------------------------
-- SECTION 11: GRANT PRIVILEGES FOR AUDIT_READER ROLE
-- ------------------------------------------------------------
GRANT SELECT ON audit_log TO audit_reader;
GRANT SELECT ON roles_permissions TO audit_reader;

-- ------------------------------------------------------------
-- SECTION 12: REVOKE UNWANTED DEFAULT PRIVILEGES FROM PUBLIC
-- ------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON projects FROM PUBLIC;
REVOKE ALL ON tasks FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;
REVOKE ALL ON roles_permissions FROM PUBLIC;

-- ------------------------------------------------------------
-- SECTION 13: RECORD DEFAULT PERMISSION SEED DATA
-- ------------------------------------------------------------
INSERT INTO roles_permissions (role_name, permission_name) VALUES
    ('hr_admin', 'MANAGE_EMPLOYEES'),
    ('hr_admin', 'MANAGE_DEPARTMENTS'),
    ('sales_manager', 'MANAGE_CUSTOMERS'),
    ('sales_manager', 'MANAGE_ORDERS'),
    ('project_viewer', 'VIEW_PROJECTS'),
    ('project_viewer', 'VIEW_TASKS'),
    ('audit_reader', 'VIEW_AUDIT_LOG');

-- ------------------------------------------------------------
-- SECTION 14: ADD EXTRA COLUMN TO NEWLY CREATED AUDIT_LOG TABLE
-- ------------------------------------------------------------
ALTER TABLE audit_log ADD COLUMN source_application VARCHAR(100) NOT NULL DEFAULT 'ERP_SYSTEM';

-- ------------------------------------------------------------
-- SECTION 15: FINAL INDEX CREATION FOR PERFORMANCE
-- ------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);