-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates roles/users, schemas, tables, constraints and grants
-- Idempotent: drops existing entities before creating new ones
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: ROLES / USERS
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
-- SECTION 2: SCHEMA
-- ------------------------------------------------------------

DROP SCHEMA IF EXISTS corporate_data;
CREATE SCHEMA corporate_data;

GRANT USAGE ON SCHEMA corporate_data TO app_admin, app_readwrite, app_readonly, app_auditor;

-- ------------------------------------------------------------
-- SECTION 3: DROP EXISTING TABLES (CHILD -> PARENT ORDER)
-- ------------------------------------------------------------

DROP TABLE IF EXISTS corporate_data.order_items;
DROP TABLE IF EXISTS corporate_data.employee_projects;
DROP TABLE IF EXISTS corporate_data.audit_log;
DROP TABLE IF EXISTS corporate_data.orders;
DROP TABLE IF EXISTS corporate_data.products;
DROP TABLE IF EXISTS corporate_data.employees;
DROP TABLE IF EXISTS corporate_data.projects;
DROP TABLE IF EXISTS corporate_data.categories;
DROP TABLE IF EXISTS corporate_data.customers;
DROP TABLE IF EXISTS corporate_data.departments;

-- ------------------------------------------------------------
-- SECTION 4: CREATE PARENT TABLES
-- ------------------------------------------------------------

CREATE TABLE corporate_data.departments (
    department_id       SERIAL PRIMARY KEY,
    department_name     VARCHAR(100) NOT NULL UNIQUE,
    location             VARCHAR(150),
    created_at           TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE corporate_data.customers (
    customer_id          SERIAL PRIMARY KEY,
    first_name            VARCHAR(50) NOT NULL,
    last_name             VARCHAR(50) NOT NULL,
    email                 VARCHAR(150) NOT NULL UNIQUE,
    phone                 VARCHAR(20),
    registration_date     DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active             BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE corporate_data.categories (
    category_id          SERIAL PRIMARY KEY,
    category_name         VARCHAR(100) NOT NULL UNIQUE,
    description           TEXT
);

CREATE TABLE corporate_data.projects (
    project_id            SERIAL PRIMARY KEY,
    project_name          VARCHAR(150) NOT NULL,
    start_date            DATE NOT NULL,
    end_date              DATE,
    budget                NUMERIC(14,2) NOT NULL DEFAULT 0,
    department_id         INTEGER REFERENCES corporate_data.departments (department_id)
);

-- ------------------------------------------------------------
-- SECTION 5: CREATE DEPENDENT TABLES
-- ------------------------------------------------------------

CREATE TABLE corporate_data.employees (
    employee_id           SERIAL PRIMARY KEY,
    first_name             VARCHAR(50) NOT NULL,
    last_name              VARCHAR(50) NOT NULL,
    email                   VARCHAR(150) NOT NULL UNIQUE,
    hire_date               DATE NOT NULL DEFAULT CURRENT_DATE,
    salary                  NUMERIC(12,2) NOT NULL,
    department_id           INTEGER REFERENCES corporate_data.departments (department_id),
    manager_id               INTEGER REFERENCES corporate_data.employees (employee_id)
);

CREATE TABLE corporate_data.products (
    product_id              SERIAL PRIMARY KEY,
    product_name             VARCHAR(150) NOT NULL,
    category_id               INTEGER REFERENCES corporate_data.categories (category_id),
    unit_price                 NUMERIC(10,2) NOT NULL,
    stock_quantity              INTEGER NOT NULL DEFAULT 0,
    is_discontinued              BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE corporate_data.orders (
    order_id                    SERIAL PRIMARY KEY,
    customer_id                   INTEGER NOT NULL REFERENCES corporate_data.customers (customer_id),
    order_date                     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status                          VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    total_amount                     NUMERIC(14,2) NOT NULL DEFAULT 0
);

CREATE TABLE corporate_data.audit_log (
    audit_id                        BIGSERIAL PRIMARY KEY,
    employee_id                       INTEGER REFERENCES corporate_data.employees (employee_id),
    action_performed                   VARCHAR(255) NOT NULL,
    action_timestamp                     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    details                                TEXT
);

CREATE TABLE corporate_data.employee_projects (
    employee_id                            INTEGER NOT NULL REFERENCES corporate_data.employees (employee_id),
    project_id                               INTEGER NOT NULL REFERENCES corporate_data.projects (project_id),
    assigned_date                              DATE NOT NULL DEFAULT CURRENT_DATE,
    role_in_project                              VARCHAR(100),
    PRIMARY KEY (employee_id, project_id)
);

CREATE TABLE corporate_data.order_items (
    order_item_id                                SERIAL PRIMARY KEY,
    order_id                                       INTEGER NOT NULL REFERENCES corporate_data.orders (order_id),
    product_id                                       INTEGER NOT NULL REFERENCES corporate_data.products (product_id),
    quantity                                           INTEGER NOT NULL DEFAULT 1,
    unit_price                                           NUMERIC(10,2) NOT NULL
);

-- ------------------------------------------------------------
-- SECTION 6: REVOKE DEFAULT PUBLIC ACCESS
-- ------------------------------------------------------------

REVOKE ALL ON ALL TABLES IN SCHEMA corporate_data FROM PUBLIC;

-- ------------------------------------------------------------
-- SECTION 7: GRANT PERMISSIONS TO ROLES
-- ------------------------------------------------------------

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate_data TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corporate_data TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA corporate_data TO app_readwrite;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate_data TO app_readwrite;

GRANT SELECT ON ALL TABLES IN SCHEMA corporate_data TO app_readonly;

GRANT SELECT ON corporate_data.audit_log TO app_auditor;
GRANT SELECT ON corporate_data.employees TO app_auditor;
GRANT SELECT ON corporate_data.departments TO app_auditor;

-- ------------------------------------------------------------
-- SECTION 8: OWNERSHIP ADJUSTMENTS
-- ------------------------------------------------------------

ALTER TABLE corporate_data.departments OWNER TO app_admin;
ALTER TABLE corporate_data.customers OWNER TO app_admin;
ALTER TABLE corporate_data.categories OWNER TO app_admin;
ALTER TABLE corporate_data.projects OWNER TO app_admin;
ALTER TABLE corporate_data.employees OWNER TO app_admin;
ALTER TABLE corporate_data.products OWNER TO app_admin;
ALTER TABLE corporate_data.orders OWNER TO app_admin;
ALTER TABLE corporate_data.audit_log OWNER TO app_admin;
ALTER TABLE corporate_data.employee_projects OWNER TO app_admin;
ALTER TABLE corporate_data.order_items OWNER TO app_admin;