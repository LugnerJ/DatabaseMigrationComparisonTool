-- ============================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates a multi-table schema (HR / Project / Sales domain), sets up
-- application roles/users and configures granular permissions.
-- Safe to re-run: existing objects are dropped before being recreated.
-- ============================================================================

-- ----------------------------------------------------------------------------
-- SECTION 1: DROP EXISTING TABLES (reverse dependency order)
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_log;

-- ----------------------------------------------------------------------------
-- SECTION 2: CREATE CORE ORGANIZATIONAL TABLES
-- ----------------------------------------------------------------------------

CREATE TABLE departments (
    department_id     SERIAL PRIMARY KEY,
    department_name   VARCHAR(150) NOT NULL UNIQUE,
    location          VARCHAR(200),
    cost_center_code  VARCHAR(50),
    created_at        TIMESTAMP NOT NULL DEFAULT now(),
    updated_at        TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE employees (
    employee_id       SERIAL PRIMARY KEY,
    first_name        VARCHAR(100) NOT NULL,
    last_name         VARCHAR(100) NOT NULL,
    email             VARCHAR(255) NOT NULL UNIQUE,
    phone_number      VARCHAR(50),
    hire_date         DATE NOT NULL DEFAULT CURRENT_DATE,
    salary            NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id     INTEGER REFERENCES departments(department_id),
    manager_id        INTEGER REFERENCES employees(employee_id),
    employment_status VARCHAR(30) NOT NULL DEFAULT 'ACTIVE',
    created_at        TIMESTAMP NOT NULL DEFAULT now(),
    updated_at        TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE projects (
    project_id        SERIAL PRIMARY KEY,
    project_name       VARCHAR(200) NOT NULL,
    project_code       VARCHAR(50) NOT NULL UNIQUE,
    start_date         DATE NOT NULL,
    end_date           DATE,
    budget_amount       NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    department_id       INTEGER REFERENCES departments(department_id),
    project_status      VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    created_at          TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE employee_projects (
    employee_id        INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id         INTEGER NOT NULL REFERENCES projects(project_id),
    project_role       VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    assigned_date       DATE NOT NULL DEFAULT CURRENT_DATE,
    hours_allocated      NUMERIC(6,2) NOT NULL DEFAULT 0.00,
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE tasks (
    task_id            SERIAL PRIMARY KEY,
    project_id         INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to        INTEGER REFERENCES employees(employee_id),
    task_title          VARCHAR(255) NOT NULL,
    task_description    TEXT,
    task_status          VARCHAR(30) NOT NULL DEFAULT 'OPEN',
    priority_level        VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    due_date              DATE,
    created_at            TIMESTAMP NOT NULL DEFAULT now(),
    updated_at            TIMESTAMP NOT NULL DEFAULT now()
);

-- ----------------------------------------------------------------------------
-- SECTION 3: CREATE SALES / CUSTOMER TABLES
-- ----------------------------------------------------------------------------

CREATE TABLE customers (
    customer_id        SERIAL PRIMARY KEY,
    company_name        VARCHAR(200) NOT NULL,
    contact_name          VARCHAR(150),
    contact_email          VARCHAR(255) NOT NULL UNIQUE,
    phone_number             VARCHAR(50),
    billing_address           TEXT,
    shipping_address           TEXT,
    created_at                 TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE orders (
    order_id            SERIAL PRIMARY KEY,
    customer_id           INTEGER NOT NULL REFERENCES customers(customer_id),
    order_date              TIMESTAMP NOT NULL DEFAULT now(),
    order_status              VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    total_amount               NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    notes                        TEXT
);

CREATE TABLE order_items (
    order_item_id         SERIAL PRIMARY KEY,
    order_id                INTEGER NOT NULL REFERENCES orders(order_id),
    product_name              VARCHAR(255) NOT NULL,
    quantity                    INTEGER NOT NULL DEFAULT 1,
    unit_price                    NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    line_total                     NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

-- ----------------------------------------------------------------------------
-- SECTION 4: CREATE AUDIT LOG TABLE
-- ----------------------------------------------------------------------------

CREATE TABLE audit_log (
    audit_id             SERIAL PRIMARY KEY,
    table_name              VARCHAR(150) NOT NULL,
    operation_type            VARCHAR(20) NOT NULL,
    changed_by                  VARCHAR(150),
    changed_at                    TIMESTAMP NOT NULL DEFAULT now(),
    old_data                        TEXT,
    new_data                         TEXT
);

-- ----------------------------------------------------------------------------
-- SECTION 5: DROP EXISTING ROLES/USERS (if they already exist)
-- ----------------------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_migration_user;

-- ----------------------------------------------------------------------------
-- SECTION 6: CREATE ROLES AND USERS
-- ----------------------------------------------------------------------------

CREATE ROLE app_admin WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB
    CREATEROLE;

CREATE ROLE app_readwrite WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_readonly WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE app_migration_user WITH
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------------------
-- SECTION 7: SCHEMA LEVEL PERMISSIONS
-- ----------------------------------------------------------------------------

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readwrite;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_migration_user;

GRANT CREATE ON SCHEMA public TO app_admin;
GRANT CREATE ON SCHEMA public TO app_migration_user;

-- ----------------------------------------------------------------------------
-- SECTION 8: TABLE LEVEL PERMISSIONS - ADMIN (FULL CONTROL)
-- ----------------------------------------------------------------------------

GRANT ALL PRIVILEGES ON departments TO app_admin;
GRANT ALL PRIVILEGES ON employees TO app_admin;
GRANT ALL PRIVILEGES ON projects TO app_admin;
GRANT ALL PRIVILEGES ON employee_projects TO app_admin;
GRANT ALL PRIVILEGES ON tasks TO app_admin;
GRANT ALL PRIVILEGES ON customers TO app_admin;
GRANT ALL PRIVILEGES ON orders TO app_admin;
GRANT ALL PRIVILEGES ON order_items TO app_admin;
GRANT ALL PRIVILEGES ON audit_log TO app_admin;

-- ----------------------------------------------------------------------------
-- SECTION 9: TABLE LEVEL PERMISSIONS - READWRITE (DML ONLY)
-- ----------------------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_readwrite;
GRANT SELECT, INSERT ON audit_log TO app_readwrite;

-- ----------------------------------------------------------------------------
-- SECTION 10: TABLE LEVEL PERMISSIONS - READONLY (SELECT ONLY)
-- ----------------------------------------------------------------------------

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON employee_projects TO app_readonly;
GRANT SELECT ON tasks TO app_readonly;
GRANT SELECT ON customers TO app_readonly;
GRANT SELECT ON orders TO app_readonly;
GRANT SELECT ON order_items TO app_readonly;
GRANT SELECT ON audit_log TO app_readonly;

-- ----------------------------------------------------------------------------
-- SECTION 11: SEQUENCE PERMISSIONS (REQUIRED FOR SERIAL COLUMNS)
-- ----------------------------------------------------------------------------

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

-- ----------------------------------------------------------------------------
-- SECTION 12: REVOKE UNNECESSARY PUBLIC PRIVILEGES
-- ----------------------------------------------------------------------------

REVOKE ALL PRIVILEGES ON departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employee_projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON tasks FROM PUBLIC;
REVOKE ALL PRIVILEGES ON customers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON orders FROM PUBLIC;
REVOKE ALL PRIVILEGES ON order_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON audit_log FROM PUBLIC;

-- ----------------------------------------------------------------------------
-- SECTION 13: ROLE MEMBERSHIP GRANTS
-- ----------------------------------------------------------------------------

GRANT app_readonly TO app_readwrite;
GRANT app_readwrite TO app_migration_user;

-- ============================================================================
-- END OF MIGRATION SCRIPT
-- ============================================================================