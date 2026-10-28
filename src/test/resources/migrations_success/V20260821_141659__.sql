-- ============================================================
-- Migration: Corporate Analytics Platform - Roles, Database, Tables, Permissions
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_analyst;
CREATE ROLE app_analyst LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- ------------------------------------------------------------
-- SECTION 2: DATABASE CREATION
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS corporate_analytics;
CREATE DATABASE corporate_analytics OWNER app_admin;

COMMIT;

-- ------------------------------------------------------------
-- SECTION 3: CORE TABLES (public schema)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS orders;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    location VARCHAR(200),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER REFERENCES employees(employee_id),
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE employee_projects (
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    registered_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    project_id INTEGER REFERENCES projects(project_id),
    order_total NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    placed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

COMMIT;

-- ------------------------------------------------------------
-- SECTION 4: INDEXES
-- ------------------------------------------------------------
DROP INDEX IF EXISTS idx_employees_department;
CREATE INDEX idx_employees_department ON employees(department_id);

DROP INDEX IF EXISTS idx_projects_department;
CREATE INDEX idx_projects_department ON projects(department_id);

DROP INDEX IF EXISTS idx_orders_customer;
CREATE INDEX idx_orders_customer ON orders(customer_id);

DROP INDEX IF EXISTS idx_orders_project;
CREATE INDEX idx_orders_project ON orders(project_id);

DROP INDEX IF EXISTS idx_employee_projects_project;
CREATE INDEX idx_employee_projects_project ON employee_projects(project_id);

COMMIT;

-- ------------------------------------------------------------
-- SECTION 5: TABLE ALTERATIONS (New Columns Only)
-- ------------------------------------------------------------
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE departments ADD COLUMN budget_allocated NUMERIC(14,2) DEFAULT 0.00;
ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE orders ADD COLUMN shipped_at TIMESTAMP;

COMMIT;

-- ------------------------------------------------------------
-- SECTION 6: SCHEMA & DATABASE LEVEL PERMISSIONS
-- ------------------------------------------------------------
GRANT CONNECT ON DATABASE corporate_analytics TO app_admin, app_writer, app_readonly, app_analyst;

GRANT USAGE ON SCHEMA public TO app_admin, app_writer, app_readonly, app_analyst;

-- ------------------------------------------------------------
-- SECTION 7: TABLE LEVEL PERMISSIONS
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON
    departments, employees, projects, employee_projects, customers, orders
    TO app_writer;

GRANT SELECT ON
    departments, employees, projects, employee_projects, customers, orders, audit_log
    TO app_readonly;

GRANT SELECT ON
    departments, employees, projects, customers, orders
    TO app_analyst;

REVOKE INSERT, UPDATE, DELETE ON audit_log FROM app_readonly;
REVOKE ALL ON audit_log FROM app_analyst;
REVOKE ALL ON audit_log FROM app_writer;

-- ------------------------------------------------------------
-- SECTION 8: SEQUENCE PERMISSIONS
-- ------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_analyst;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

COMMIT;