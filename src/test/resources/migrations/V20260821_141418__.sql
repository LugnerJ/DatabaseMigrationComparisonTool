-- ============================================================
-- Complex Migration Script: Organizational & Commerce Schema
-- ============================================================

-- 1. Create a dedicated database for analytical workloads
DROP DATABASE IF EXISTS analytics_db;
CREATE DATABASE analytics_db;

COMMIT;

-- 2. Create application users with secure passwords
DROP USER IF EXISTS app_admin;
CREATE USER app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS app_writer;
CREATE USER app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS app_readonly;
CREATE USER app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- 3. Create a role used to group analytics-related privileges
DROP ROLE IF EXISTS analytics_role;
CREATE ROLE analytics_role;

COMMIT;

-- 4. Drop existing tables (in reverse dependency order) if they already exist
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

COMMIT;

-- 5. Create core organizational and commerce tables

CREATE TABLE departments (
    department_id        SERIAL PRIMARY KEY,
    department_name       VARCHAR(150) NOT NULL,
    department_budget      NUMERIC(14,2) DEFAULT 0,
    created_at               TIMESTAMP NOT NULL DEFAULT now(),
    updated_at               TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE employees (
    employee_id            SERIAL PRIMARY KEY,
    first_name               VARCHAR(100) NOT NULL,
    last_name                 VARCHAR(100) NOT NULL,
    email                       VARCHAR(255) NOT NULL UNIQUE,
    department_id                INTEGER,
    hire_date                     DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                          NUMERIC(12,2) NOT NULL DEFAULT 0,
    is_active                        BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE projects (
    project_id               SERIAL PRIMARY KEY,
    project_name                VARCHAR(200) NOT NULL,
    start_date                     DATE NOT NULL,
    end_date                         DATE,
    budget                              NUMERIC(14,2) DEFAULT 0,
    lead_employee_id                     INTEGER
);

CREATE TABLE employee_projects (
    employee_id                  INTEGER NOT NULL,
    project_id                     INTEGER NOT NULL,
    role_on_project                   VARCHAR(100) NOT NULL DEFAULT 'contributor',
    assigned_date                        DATE NOT NULL DEFAULT CURRENT_DATE,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE audit_log (
    audit_id                       BIGSERIAL PRIMARY KEY,
    table_name                        VARCHAR(100) NOT NULL,
    operation_type                       VARCHAR(20) NOT NULL,
    changed_by                             VARCHAR(100) NOT NULL DEFAULT current_user,
    changed_at                                TIMESTAMP NOT NULL DEFAULT now(),
    old_data_text                                TEXT,
    new_data_text                                   TEXT
);

CREATE TABLE customers (
    customer_id                       SERIAL PRIMARY KEY,
    full_name                            VARCHAR(200) NOT NULL,
    email                                   VARCHAR(255) NOT NULL UNIQUE,
    phone_number                              VARCHAR(50),
    address_line                                 VARCHAR(255),
    city                                             VARCHAR(100),
    country                                            VARCHAR(100),
    registered_at                                          TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE orders (
    order_id                          SERIAL PRIMARY KEY,
    customer_id                          INTEGER NOT NULL,
    order_date                              DATE NOT NULL DEFAULT CURRENT_DATE,
    total_amount                               NUMERIC(14,2) NOT NULL DEFAULT 0,
    status                                         VARCHAR(30) NOT NULL DEFAULT 'pending'
);

CREATE TABLE order_items (
    order_item_id                      SERIAL PRIMARY KEY,
    order_id                              INTEGER NOT NULL,
    product_name                             VARCHAR(200) NOT NULL,
    quantity                                    INTEGER NOT NULL DEFAULT 1,
    unit_price                                     NUMERIC(12,2) NOT NULL DEFAULT 0
);

COMMIT;

-- 6. Add foreign key constraints individually (each executed as its own auto-commit statement)

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_lead_employee
    FOREIGN KEY (lead_employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_id) REFERENCES orders (order_id);

COMMIT;

-- 7. Grant schema usage to application roles

GRANT USAGE ON SCHEMA public TO app_admin, app_writer, app_readonly, analytics_role;

-- 8. Configure privileges for the administrator role
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

-- 9. Configure privileges for the writer role
GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, employee_projects, customers, orders, order_items TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
REVOKE ALL PRIVILEGES ON audit_log FROM app_writer;

-- 10. Configure privileges for the read-only role
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
REVOKE INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public FROM app_readonly;

-- 11. Grant the analytics role additional privileges and attach it to the readonly user
GRANT SELECT ON departments, employees, projects, employee_projects TO analytics_role;
GRANT analytics_role TO app_readonly;

-- 12. Restrict audit_log visibility to administrators only
REVOKE ALL PRIVILEGES ON audit_log FROM app_readonly;
GRANT SELECT, INSERT ON audit_log TO app_admin;

COMMIT;