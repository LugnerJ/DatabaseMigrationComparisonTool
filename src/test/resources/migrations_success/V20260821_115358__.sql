-- ============================================================
-- COMPLEX MIGRATION SCRIPT: Corporate & Commerce Data Platform
-- ============================================================

-- ------------------------------------------------------------
-- 1. Create a dedicated analytics database (idempotent)
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS analytics_reporting;
CREATE DATABASE analytics_reporting;

-- ------------------------------------------------------------
-- 2. Create application roles / users (idempotent, fixed password)
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_writer;
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS reporting_user;
CREATE ROLE reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- 3. Drop existing tables (dependency-safe order) before schema drop
-- ------------------------------------------------------------
DROP TABLE IF EXISTS corporate.order_items;
DROP TABLE IF EXISTS corporate.orders;
DROP TABLE IF EXISTS corporate.customers;
DROP TABLE IF EXISTS corporate.products;
DROP TABLE IF EXISTS corporate.categories;
DROP TABLE IF EXISTS corporate.suppliers;
DROP TABLE IF EXISTS corporate.employee_projects;
DROP TABLE IF EXISTS corporate.projects;
DROP TABLE IF EXISTS corporate.employees;
DROP TABLE IF EXISTS corporate.departments;

DROP SCHEMA IF EXISTS corporate;
CREATE SCHEMA corporate;

-- ------------------------------------------------------------
-- 4. Core HR tables
-- ------------------------------------------------------------
CREATE TABLE corporate.departments (
    department_id   SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL UNIQUE,
    location        VARCHAR(150),
    created_at      TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE corporate.employees (
    employee_id   SERIAL PRIMARY KEY,
    first_name    VARCHAR(50)  NOT NULL,
    last_name     VARCHAR(50)  NOT NULL,
    email         VARCHAR(120) NOT NULL UNIQUE,
    hire_date     DATE         NOT NULL DEFAULT CURRENT_DATE,
    salary        NUMERIC(12,2) CHECK (salary >= 0),
    department_id INTEGER REFERENCES corporate.departments(department_id),
    manager_id    INTEGER REFERENCES corporate.employees(employee_id)
);

CREATE TABLE corporate.projects (
    project_id    SERIAL PRIMARY KEY,
    project_name  VARCHAR(150) NOT NULL,
    start_date    DATE,
    end_date      DATE,
    budget        NUMERIC(14,2),
    department_id INTEGER REFERENCES corporate.departments(department_id)
);

CREATE TABLE corporate.employee_projects (
    employee_id     INTEGER NOT NULL REFERENCES corporate.employees(employee_id),
    project_id      INTEGER NOT NULL REFERENCES corporate.projects(project_id),
    role_in_project VARCHAR(80),
    assigned_at     TIMESTAMP NOT NULL DEFAULT now(),
    PRIMARY KEY (employee_id, project_id)
);

-- ------------------------------------------------------------
-- 5. Commerce tables
-- ------------------------------------------------------------
CREATE TABLE corporate.suppliers (
    supplier_id   SERIAL PRIMARY KEY,
    supplier_name VARCHAR(120) NOT NULL,
    contact_email VARCHAR(120),
    phone         VARCHAR(30)
);

CREATE TABLE corporate.categories (
    category_id   SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description   TEXT
);

CREATE TABLE corporate.products (
    product_id     SERIAL PRIMARY KEY,
    product_name   VARCHAR(150) NOT NULL,
    category_id    INTEGER REFERENCES corporate.categories(category_id),
    supplier_id    INTEGER REFERENCES corporate.suppliers(supplier_id),
    unit_price     NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0
);

CREATE TABLE corporate.customers (
    customer_id    SERIAL PRIMARY KEY,
    full_name      VARCHAR(150) NOT NULL,
    email          VARCHAR(120) NOT NULL UNIQUE,
    registered_at  TIMESTAMP NOT NULL DEFAULT now()
);

CREATE TABLE corporate.orders (
    order_id      SERIAL PRIMARY KEY,
    customer_id   INTEGER REFERENCES corporate.customers(customer_id),
    order_date    TIMESTAMP NOT NULL DEFAULT now(),
    status        VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    total_amount  NUMERIC(14,2) NOT NULL DEFAULT 0
);

CREATE TABLE corporate.order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id      INTEGER NOT NULL REFERENCES corporate.orders(order_id),
    product_id    INTEGER NOT NULL REFERENCES corporate.products(product_id),
    quantity      INTEGER NOT NULL CHECK (quantity > 0),
    unit_price    NUMERIC(10,2) NOT NULL
);

COMMIT;

-- ------------------------------------------------------------
-- 6. Schema level permissions
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA corporate TO app_admin, app_writer, app_readonly, reporting_user;

-- ------------------------------------------------------------
-- 7. Table level permissions for administrative role
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA corporate TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA corporate TO app_admin;

-- ------------------------------------------------------------
-- 8. Table level permissions for writer role
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA corporate TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA corporate TO app_writer;

-- ------------------------------------------------------------
-- 9. Table level permissions for readonly role
-- ------------------------------------------------------------
GRANT SELECT ON ALL TABLES IN SCHEMA corporate TO app_readonly;

-- ------------------------------------------------------------
-- 10. Restricted reporting role - only commerce related tables
-- ------------------------------------------------------------
GRANT SELECT ON corporate.orders TO reporting_user;
GRANT SELECT ON corporate.order_items TO reporting_user;
GRANT SELECT ON corporate.products TO reporting_user;
GRANT SELECT ON corporate.customers TO reporting_user;

-- ------------------------------------------------------------
-- 11. Explicitly restrict sensitive HR data from lower privileged roles
-- ------------------------------------------------------------
REVOKE ALL ON corporate.employees FROM app_readonly;
REVOKE ALL ON corporate.employees FROM reporting_user;
REVOKE ALL ON corporate.departments FROM reporting_user;
REVOKE ALL ON corporate.projects FROM reporting_user;
REVOKE ALL ON corporate.employee_projects FROM reporting_user;

COMMIT;