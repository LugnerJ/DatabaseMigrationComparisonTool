-- =========================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates a new database, roles/users, multiple tables,
-- foreign key relationships and grants/revokes permissions.
-- =========================================================

-- ---------------------------------------------------------
-- 1. CREATE A DEDICATED ANALYTICS DATABASE
-- ---------------------------------------------------------
DROP DATABASE IF EXISTS analytics_platform_db;

CREATE DATABASE analytics_platform_db;

COMMIT;

-- ---------------------------------------------------------
-- 2. DROP EXISTING DEPENDENT TABLES (CHILD -> PARENT ORDER)
-- ---------------------------------------------------------
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS sales_regions;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_log;

COMMIT;

-- ---------------------------------------------------------
-- 3. DROP AND RECREATE APPLICATION ROLES / USERS
-- ---------------------------------------------------------
DROP ROLE IF EXISTS hr_admin;
CREATE ROLE hr_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS sales_manager;
CREATE ROLE sales_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS readonly_user;
CREATE ROLE readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_service_user;
CREATE ROLE app_service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

COMMIT;

-- ---------------------------------------------------------
-- 4. CREATE CORE HR TABLES
-- ---------------------------------------------------------
CREATE TABLE departments (
    department_id      SERIAL PRIMARY KEY,
    department_name     VARCHAR(150) NOT NULL,
    location            VARCHAR(150),
    created_at          TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id         SERIAL PRIMARY KEY,
    first_name          VARCHAR(100) NOT NULL,
    last_name           VARCHAR(100) NOT NULL,
    email                VARCHAR(200) NOT NULL,
    hire_date            DATE NOT NULL,
    salary               NUMERIC(12,2) NOT NULL,
    department_id       INTEGER,
    manager_id           INTEGER,
    created_at           TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id           SERIAL PRIMARY KEY,
    project_name         VARCHAR(200) NOT NULL,
    start_date           DATE,
    end_date             DATE,
    budget               NUMERIC(14,2),
    department_id        INTEGER,
    created_at           TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_id          INTEGER NOT NULL,
    project_id           INTEGER NOT NULL,
    role_on_project       VARCHAR(100),
    hours_allocated       NUMERIC(6,2),
    PRIMARY KEY (employee_id, project_id)
);

COMMIT;

-- ---------------------------------------------------------
-- 5. CREATE SALES / CRM TABLES
-- ---------------------------------------------------------
CREATE TABLE sales_regions (
    region_id             SERIAL PRIMARY KEY,
    region_name           VARCHAR(150) NOT NULL,
    manager_id            INTEGER,
    created_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id           SERIAL PRIMARY KEY,
    customer_name         VARCHAR(200) NOT NULL,
    email                 VARCHAR(200),
    phone                 VARCHAR(50),
    region_id             INTEGER,
    created_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id              SERIAL PRIMARY KEY,
    customer_id           INTEGER NOT NULL,
    order_date            DATE NOT NULL,
    total_amount          NUMERIC(14,2) NOT NULL,
    status                VARCHAR(50) DEFAULT 'PENDING',
    created_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id         SERIAL PRIMARY KEY,
    order_id              INTEGER NOT NULL,
    product_name          VARCHAR(200) NOT NULL,
    quantity              INTEGER NOT NULL,
    unit_price            NUMERIC(12,2) NOT NULL,
    created_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

COMMIT;

-- ---------------------------------------------------------
-- 6. CREATE AUDIT LOG TABLE
-- ---------------------------------------------------------
CREATE TABLE audit_log (
    log_id                SERIAL PRIMARY KEY,
    table_name            VARCHAR(150) NOT NULL,
    operation             VARCHAR(50) NOT NULL,
    changed_by            VARCHAR(150),
    changed_at            TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

COMMIT;

-- ---------------------------------------------------------
-- 7. ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE)
-- ---------------------------------------------------------
ALTER TABLE employees
    DROP CONSTRAINT IF EXISTS fk_employees_department;
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    DROP CONSTRAINT IF EXISTS fk_employees_manager;
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE projects
    DROP CONSTRAINT IF EXISTS fk_projects_department;
ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employee_projects
    DROP CONSTRAINT IF EXISTS fk_ep_employee;
ALTER TABLE employee_projects
    ADD CONSTRAINT fk_ep_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE employee_projects
    DROP CONSTRAINT IF EXISTS fk_ep_project;
ALTER TABLE employee_projects
    ADD CONSTRAINT fk_ep_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id);

ALTER TABLE sales_regions
    DROP CONSTRAINT IF EXISTS fk_regions_manager;
ALTER TABLE sales_regions
    ADD CONSTRAINT fk_regions_manager
    FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE customers
    DROP CONSTRAINT IF EXISTS fk_customers_region;
ALTER TABLE customers
    ADD CONSTRAINT fk_customers_region
    FOREIGN KEY (region_id) REFERENCES sales_regions (region_id);

ALTER TABLE orders
    DROP CONSTRAINT IF EXISTS fk_orders_customer;
ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id);

ALTER TABLE order_items
    DROP CONSTRAINT IF EXISTS fk_order_items_order;
ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_id) REFERENCES orders (order_id);

COMMIT;

-- ---------------------------------------------------------
-- 8. REVOKE DEFAULT PRIVILEGES BEFORE RE-GRANTING
-- ---------------------------------------------------------
REVOKE ALL PRIVILEGES ON departments FROM hr_admin, sales_manager, readonly_user, app_service_user;
REVOKE ALL PRIVILEGES ON employees FROM hr_admin, sales_manager, readonly_user, app_service_user;
REVOKE ALL PRIVILEGES ON projects FROM hr_admin, sales_manager, readonly_user, app_service_user;
REVOKE ALL PRIVILEGES ON employee_projects FROM hr_admin, sales_manager, readonly_user, app_service_user;
REVOKE ALL PRIVILEGES ON sales_regions FROM hr_admin, sales_manager, readonly_user, app_service_user;
REVOKE ALL PRIVILEGES ON customers FROM hr_admin, sales_manager, readonly_user, app_service_user;
REVOKE ALL PRIVILEGES ON orders FROM hr_admin, sales_manager, readonly_user, app_service_user;
REVOKE ALL PRIVILEGES ON order_items FROM hr_admin, sales_manager, readonly_user, app_service_user;
REVOKE ALL PRIVILEGES ON audit_log FROM hr_admin, sales_manager, readonly_user, app_service_user;

COMMIT;

-- ---------------------------------------------------------
-- 9. GRANT ROLE-SPECIFIC PRIVILEGES
-- ---------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO hr_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO hr_admin;
GRANT SELECT ON sales_regions TO hr_admin;
GRANT SELECT ON audit_log TO hr_admin;

GRANT SELECT, INSERT, UPDATE ON sales_regions TO sales_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO sales_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO sales_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO sales_manager;
GRANT SELECT ON employees TO sales_manager;

GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON employee_projects TO readonly_user;
GRANT SELECT ON sales_regions TO readonly_user;
GRANT SELECT ON customers TO readonly_user;
GRANT SELECT ON orders TO readonly_user;
GRANT SELECT ON order_items TO readonly_user;
GRANT SELECT ON audit_log TO readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON sales_regions TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_service_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_log TO app_service_user;

COMMIT;

-- ---------------------------------------------------------
-- 10. GRANT SEQUENCE USAGE TO ALLOW INSERT WITH SERIAL KEYS
-- ---------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO sales_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_service_user;

COMMIT;