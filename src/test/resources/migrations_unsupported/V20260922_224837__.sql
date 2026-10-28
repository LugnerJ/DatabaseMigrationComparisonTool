-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates schema, tables, roles/users, indexes and permissions
-- Safe to re-run: drops existing entities before recreating them
-- ============================================================

-- ------------------------------------------------------------
-- SCHEMA SETUP
-- ------------------------------------------------------------
CREATE SCHEMA IF NOT EXISTS company;

-- ------------------------------------------------------------
-- DROP EXISTING TABLES (in dependency-safe order, children first)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS company.order_items;
DROP TABLE IF EXISTS company.orders;
DROP TABLE IF EXISTS company.project_assignments;
DROP TABLE IF EXISTS company.projects;
DROP TABLE IF EXISTS company.employees;
DROP TABLE IF EXISTS company.departments;
DROP TABLE IF EXISTS company.customers;
DROP TABLE IF EXISTS company.audit_log;

-- ------------------------------------------------------------
-- TABLE: departments
-- ------------------------------------------------------------
CREATE TABLE company.departments (
    department_id      BIGSERIAL PRIMARY KEY,
    department_name    VARCHAR(150) NOT NULL,
    budget              NUMERIC(14,2) NOT NULL DEFAULT 0,
    location             VARCHAR(200),
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- TABLE: employees
-- ------------------------------------------------------------
CREATE TABLE company.employees (
    employee_id         BIGSERIAL PRIMARY KEY,
    first_name           VARCHAR(100) NOT NULL,
    last_name            VARCHAR(100) NOT NULL,
    email                 VARCHAR(255) NOT NULL UNIQUE,
    department_id        BIGINT,
    manager_id            BIGINT,
    salary                NUMERIC(12,2) NOT NULL DEFAULT 0,
    hire_date             DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active             BOOLEAN NOT NULL DEFAULT TRUE,
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- TABLE: projects
-- ------------------------------------------------------------
CREATE TABLE company.projects (
    project_id           BIGSERIAL PRIMARY KEY,
    project_name          VARCHAR(200) NOT NULL,
    department_id          BIGINT,
    start_date              DATE NOT NULL DEFAULT CURRENT_DATE,
    end_date                DATE,
    status                    VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    estimated_cost           NUMERIC(14,2) DEFAULT 0,
    created_at                TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- TABLE: project_assignments
-- ------------------------------------------------------------
CREATE TABLE company.project_assignments (
    assignment_id         BIGSERIAL PRIMARY KEY,
    project_id              BIGINT NOT NULL,
    employee_id              BIGINT NOT NULL,
    role_name                 VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    hours_allocated             NUMERIC(6,2) NOT NULL DEFAULT 0,
    assigned_at                  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- TABLE: customers
-- ------------------------------------------------------------
CREATE TABLE company.customers (
    customer_id            BIGSERIAL PRIMARY KEY,
    customer_name             VARCHAR(200) NOT NULL,
    email                       VARCHAR(255) NOT NULL UNIQUE,
    phone                        VARCHAR(30),
    address                        TEXT,
    created_at                     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- TABLE: orders
-- ------------------------------------------------------------
CREATE TABLE company.orders (
    order_id                BIGSERIAL PRIMARY KEY,
    customer_id                BIGINT NOT NULL,
    order_date                   DATE NOT NULL DEFAULT CURRENT_DATE,
    total_amount                  NUMERIC(14,2) NOT NULL DEFAULT 0,
    status                          VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    created_at                        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- TABLE: order_items
-- ------------------------------------------------------------
CREATE TABLE company.order_items (
    order_item_id             BIGSERIAL PRIMARY KEY,
    order_id                     BIGINT NOT NULL,
    product_name                   VARCHAR(200) NOT NULL,
    quantity                          INTEGER NOT NULL DEFAULT 1,
    unit_price                          NUMERIC(12,2) NOT NULL DEFAULT 0,
    line_total                            NUMERIC(14,2) NOT NULL DEFAULT 0
);

-- ------------------------------------------------------------
-- TABLE: audit_log
-- ------------------------------------------------------------
CREATE TABLE company.audit_log (
    log_id                    BIGSERIAL PRIMARY KEY,
    table_name                   VARCHAR(150) NOT NULL,
    operation                       VARCHAR(20) NOT NULL,
    changed_by                        VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    changed_at                          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data                              TEXT,
    new_data                                TEXT
);

-- ------------------------------------------------------------
-- FOREIGN KEY CONSTRAINTS (added via ALTER TABLE, executed independently)
-- ------------------------------------------------------------
ALTER TABLE company.employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES company.departments (department_id);

ALTER TABLE company.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES company.employees (employee_id);

ALTER TABLE company.projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES company.departments (department_id);

ALTER TABLE company.project_assignments
    ADD CONSTRAINT fk_assignments_project
    FOREIGN KEY (project_id) REFERENCES company.projects (project_id);

ALTER TABLE company.project_assignments
    ADD CONSTRAINT fk_assignments_employee
    FOREIGN KEY (employee_id) REFERENCES company.employees (employee_id);

ALTER TABLE company.orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES company.customers (customer_id);

ALTER TABLE company.order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_id) REFERENCES company.orders (order_id);

-- ------------------------------------------------------------
-- INDEXES
-- ------------------------------------------------------------
DROP INDEX IF EXISTS company.idx_employees_department;
CREATE INDEX idx_employees_department ON company.employees (department_id);

DROP INDEX IF EXISTS company.idx_employees_manager;
CREATE INDEX idx_employees_manager ON company.employees (manager_id);

DROP INDEX IF EXISTS company.idx_projects_department;
CREATE INDEX idx_projects_department ON company.projects (department_id);

DROP INDEX IF EXISTS company.idx_assignments_project;
CREATE INDEX idx_assignments_project ON company.project_assignments (project_id);

DROP INDEX IF EXISTS company.idx_assignments_employee;
CREATE INDEX idx_assignments_employee ON company.project_assignments (employee_id);

DROP INDEX IF EXISTS company.idx_orders_customer;
CREATE INDEX idx_orders_customer ON company.orders (customer_id);

DROP INDEX IF EXISTS company.idx_order_items_order;
CREATE INDEX idx_order_items_order ON company.order_items (order_id);

-- ------------------------------------------------------------
-- ROLE / USER MANAGEMENT
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;

DROP ROLE IF EXISTS app_readwrite;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_auditor;
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- SCHEMA-LEVEL PERMISSIONS
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA company TO app_admin, app_readwrite, app_readonly, app_auditor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA company TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA company TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA company TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA company TO app_readwrite;

GRANT SELECT ON ALL TABLES IN SCHEMA company TO app_readonly;

GRANT SELECT ON company.audit_log TO app_auditor;
GRANT INSERT ON company.audit_log TO app_auditor;

-- ------------------------------------------------------------
-- TABLE-LEVEL FINE-GRAINED PERMISSIONS
-- ------------------------------------------------------------
REVOKE ALL PRIVILEGES ON company.employees FROM app_readonly;
GRANT SELECT (employee_id, first_name, last_name, email, department_id, hire_date, is_active)
    ON company.employees TO app_readonly;

REVOKE ALL PRIVILEGES ON company.orders FROM app_readonly;
GRANT SELECT ON company.orders TO app_readonly;

GRANT INSERT, UPDATE ON company.orders TO app_readwrite;
GRANT INSERT, UPDATE ON company.order_items TO app_readwrite;

-- ------------------------------------------------------------
-- DEFAULT ACCESS ADJUSTMENTS
-- ------------------------------------------------------------
REVOKE ALL PRIVILEGES ON SCHEMA public FROM app_readonly;
REVOKE ALL PRIVILEGES ON SCHEMA public FROM app_readwrite;

GRANT CONNECT ON DATABASE postgres TO app_admin, app_readwrite, app_readonly, app_auditor;