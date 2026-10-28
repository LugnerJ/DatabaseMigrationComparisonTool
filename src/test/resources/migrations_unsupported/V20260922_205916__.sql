-- ============================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles, tables, relationships, indexes and grants/revokes permissions
-- Idempotent: drops existing entities before creating them again
-- ============================================================================

-- ----------------------------------------------------------------------------
-- STEP 1: Clean up existing tables (in dependency-safe order)
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;

-- ----------------------------------------------------------------------------
-- STEP 2: Clean up existing roles/users
-- ----------------------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_auditor;

-- ----------------------------------------------------------------------------
-- STEP 3: Create roles/users with defined privileges
-- ----------------------------------------------------------------------------
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_auditor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------------------
-- STEP 4: Create core organizational tables
-- ----------------------------------------------------------------------------
CREATE TABLE departments (
    department_id      SERIAL PRIMARY KEY,
    department_name     VARCHAR(120) NOT NULL UNIQUE,
    location            VARCHAR(200),
    budget              NUMERIC(14,2) DEFAULT 0.00 CHECK (budget >= 0),
    created_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name           VARCHAR(80) NOT NULL,
    last_name            VARCHAR(80) NOT NULL,
    email                VARCHAR(150) NOT NULL UNIQUE,
    hire_date            DATE NOT NULL DEFAULT CURRENT_DATE,
    salary               NUMERIC(12,2) CHECK (salary >= 0),
    department_id        INTEGER REFERENCES departments (department_id) ON DELETE RESTRICT,
    manager_id           INTEGER REFERENCES employees (employee_id) ON DELETE RESTRICT,
    is_active            BOOLEAN NOT NULL DEFAULT TRUE,
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id           SERIAL PRIMARY KEY,
    project_name          VARCHAR(150) NOT NULL,
    start_date            DATE,
    end_date              DATE,
    budget                NUMERIC(14,2) CHECK (budget >= 0),
    department_id         INTEGER REFERENCES departments (department_id) ON DELETE CASCADE,
    status                VARCHAR(20) NOT NULL DEFAULT 'planning'
                              CHECK (status IN ('planning', 'active', 'completed', 'cancelled')),
    created_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id           INTEGER NOT NULL REFERENCES employees (employee_id) ON DELETE CASCADE,
    project_id            INTEGER NOT NULL REFERENCES projects (project_id) ON DELETE CASCADE,
    role_on_project        VARCHAR(80),
    hours_allocated        NUMERIC(6,2) DEFAULT 0 CHECK (hours_allocated >= 0),
    assigned_at            TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

-- ----------------------------------------------------------------------------
-- STEP 5: Create commerce related tables
-- ----------------------------------------------------------------------------
CREATE TABLE customers (
    customer_id           SERIAL PRIMARY KEY,
    customer_name          VARCHAR(150) NOT NULL,
    email                   VARCHAR(150) NOT NULL UNIQUE,
    phone                   VARCHAR(30),
    address                 TEXT,
    created_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id             SERIAL PRIMARY KEY,
    product_name            VARCHAR(150) NOT NULL,
    sku                     VARCHAR(60) NOT NULL UNIQUE,
    price                   NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    stock_quantity          INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    created_at              TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id                SERIAL PRIMARY KEY,
    customer_id              INTEGER REFERENCES customers (customer_id) ON DELETE CASCADE,
    order_date                TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status                     VARCHAR(20) NOT NULL DEFAULT 'pending'
                                   CHECK (status IN ('pending', 'processing', 'shipped', 'delivered', 'cancelled')),
    total_amount               NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0)
);

CREATE TABLE order_items (
    order_item_id               SERIAL PRIMARY KEY,
    order_id                     INTEGER NOT NULL REFERENCES orders (order_id) ON DELETE CASCADE,
    product_id                   INTEGER NOT NULL REFERENCES products (product_id) ON DELETE RESTRICT,
    quantity                      INTEGER NOT NULL CHECK (quantity > 0),
    unit_price                    NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0)
);

-- ----------------------------------------------------------------------------
-- STEP 6: Create audit table for tracking changes
-- ----------------------------------------------------------------------------
CREATE TABLE audit_log (
    log_id                         BIGSERIAL PRIMARY KEY,
    table_name                      VARCHAR(100) NOT NULL,
    operation                       VARCHAR(20) NOT NULL,
    changed_by                      VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at                      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data                        TEXT,
    new_data                        TEXT
);

-- ----------------------------------------------------------------------------
-- STEP 7: Create helpful indexes
-- ----------------------------------------------------------------------------
CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_projects_department_id ON projects (department_id);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_audit_log_table_name ON audit_log (table_name);

-- ----------------------------------------------------------------------------
-- STEP 8: Grant schema level usage to all application roles
-- ----------------------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_auditor;

-- ----------------------------------------------------------------------------
-- STEP 9: Grant full privileges to the administrator role
-- ----------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

-- ----------------------------------------------------------------------------
-- STEP 10: Grant read/write privileges to the writer role on business tables
-- ----------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

-- Writer should never modify the audit trail directly
GRANT SELECT ON audit_log TO app_writer;
REVOKE INSERT, UPDATE, DELETE ON audit_log FROM app_writer;

-- ----------------------------------------------------------------------------
-- STEP 11: Grant read-only privileges to the readonly role
-- ----------------------------------------------------------------------------
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON employee_projects TO app_readonly;
GRANT SELECT ON customers TO app_readonly;
GRANT SELECT ON products TO app_readonly;
GRANT SELECT ON orders TO app_readonly;
GRANT SELECT ON order_items TO app_readonly;

-- Readonly must never see the audit log or sensitive salary data table directly
REVOKE ALL ON audit_log FROM app_readonly;
REVOKE ALL ON employees FROM app_readonly;
GRANT SELECT (employee_id, first_name, last_name, department_id, is_active) ON employees TO app_readonly;

-- ----------------------------------------------------------------------------
-- STEP 12: Grant auditor role access limited strictly to the audit log
-- ----------------------------------------------------------------------------
GRANT SELECT, INSERT ON audit_log TO app_auditor;
REVOKE UPDATE, DELETE ON audit_log FROM app_auditor;
REVOKE ALL ON departments FROM app_auditor;
REVOKE ALL ON employees FROM app_auditor;
REVOKE ALL ON projects FROM app_auditor;
REVOKE ALL ON employee_projects FROM app_auditor;
REVOKE ALL ON customers FROM app_auditor;
REVOKE ALL ON products FROM app_auditor;
REVOKE ALL ON orders FROM app_auditor;
REVOKE ALL ON order_items FROM app_auditor;

-- ----------------------------------------------------------------------------
-- STEP 13: Explicitly revoke dangerous defaults from public role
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