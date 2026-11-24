-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates a new database, multiple roles/users, tables,
-- relationships and permission grants.
-- ============================================================

-- ------------------------------------------------------------
-- 1. Create a dedicated analytics database (occasional new DB)
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS corporate_analytics_db;
CREATE DATABASE corporate_analytics_db;

-- ------------------------------------------------------------
-- 2. Create roles / users with required password
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_admin_user;
CREATE ROLE app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;

DROP ROLE IF EXISTS app_write_user;
CREATE ROLE app_write_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_readonly_user;
CREATE ROLE app_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS app_reporting_user;
CREATE ROLE app_reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- 3. Drop existing tables (in dependency order) before recreation
-- ------------------------------------------------------------
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS audit_log CASCADE;

-- ------------------------------------------------------------
-- 4. Create core organizational tables
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id       BIGSERIAL PRIMARY KEY,
    department_name      VARCHAR(150) NOT NULL UNIQUE,
    department_code      VARCHAR(20) NOT NULL UNIQUE,
    department_budget     NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    department_location    VARCHAR(200),
    is_active_department    BOOLEAN NOT NULL DEFAULT TRUE,
    created_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id         BIGSERIAL PRIMARY KEY,
    first_name         VARCHAR(100) NOT NULL,
    last_name          VARCHAR(100) NOT NULL,
    email_address        VARCHAR(255) NOT NULL UNIQUE,
    hire_date          DATE NOT NULL DEFAULT CURRENT_DATE,
    salary_amount        NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id        BIGINT,
    manager_employee_id     BIGINT,
    employment_status      VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
    date_of_birth        DATE,
    phone_number        VARCHAR(30),
    created_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id         BIGSERIAL PRIMARY KEY,
    project_name        VARCHAR(200) NOT NULL,
    project_description    TEXT,
    project_start_date     DATE NOT NULL,
    project_end_date      DATE,
    project_budget       NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    lead_department_id     BIGINT,
    project_status       VARCHAR(50) NOT NULL DEFAULT 'PLANNED',
    created_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_projects (
    employee_project_id    BIGSERIAL PRIMARY KEY,
    employee_id         BIGINT NOT NULL,
    project_id         BIGINT NOT NULL,
    role_on_project       VARCHAR(100) NOT NULL DEFAULT 'CONTRIBUTOR',
    allocation_percentage    NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (employee_id, project_id)
);

-- ------------------------------------------------------------
-- 5. Create commerce related tables
-- ------------------------------------------------------------
CREATE TABLE categories (
    category_id         BIGSERIAL PRIMARY KEY,
    category_name        VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id     BIGINT,
    category_description    TEXT,
    created_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id         BIGSERIAL PRIMARY KEY,
    product_name        VARCHAR(200) NOT NULL,
    product_sku         VARCHAR(80) NOT NULL UNIQUE,
    category_id        BIGINT,
    unit_price         NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    stock_quantity        INTEGER NOT NULL DEFAULT 0,
    is_discontinued       BOOLEAN NOT NULL DEFAULT FALSE,
    created_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id         BIGSERIAL PRIMARY KEY,
    customer_full_name     VARCHAR(200) NOT NULL,
    customer_email       VARCHAR(255) NOT NULL UNIQUE,
    customer_phone       VARCHAR(30),
    billing_address       TEXT,
    shipping_address      TEXT,
    loyalty_points       INTEGER NOT NULL DEFAULT 0,
    created_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id           BIGSERIAL PRIMARY KEY,
    customer_id         BIGINT NOT NULL,
    order_date          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status        VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount        NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipped_date        TIMESTAMP WITHOUT TIME ZONE,
    processed_by_employee_id  BIGINT,
    created_at         TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id        BIGSERIAL PRIMARY KEY,
    order_id           BIGINT NOT NULL,
    product_id         BIGINT NOT NULL,
    quantity_ordered      INTEGER NOT NULL DEFAULT 1,
    unit_price_at_order     NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    line_total_amount      NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE audit_log (
    audit_log_id        BIGSERIAL PRIMARY KEY,
    table_affected       VARCHAR(100) NOT NULL,
    operation_type       VARCHAR(20) NOT NULL,
    changed_by_user       VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    change_description     TEXT,
    changed_at          TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 6. Add foreign key relationships (autocommit, new tables only)
-- ------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE;

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE;

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_lead_department
    FOREIGN KEY (lead_department_id) REFERENCES departments (department_id) ON DELETE CASCADE;

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_emp_projects_employee
    FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE;

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_emp_projects_project
    FOREIGN KEY (project_id) REFERENCES projects (project_id) ON DELETE CASCADE;

ALTER TABLE categories
    ADD CONSTRAINT fk_categories_parent
    FOREIGN KEY (parent_category_id) REFERENCES categories (category_id) ON DELETE CASCADE;

ALTER TABLE products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES categories (category_id) ON DELETE CASCADE;

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE;

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_processed_by_employee
    FOREIGN KEY (processed_by_employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE;

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE;

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_product
    FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE;

-- ------------------------------------------------------------
-- 7. Grant schema level usage
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO app_admin_user, app_write_user, app_readonly_user, app_reporting_user;

-- ------------------------------------------------------------
-- 8. Grant privileges to the administrative user (full control)
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;

-- ------------------------------------------------------------
-- 9. Grant privileges to the read/write application user
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON
    departments, employees, projects, employee_projects,
    categories, products, customers, orders, order_items, audit_log
    TO app_write_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_write_user;

-- ------------------------------------------------------------
-- 10. Grant privileges to the read-only reporting users
-- ------------------------------------------------------------
GRANT SELECT ON
    departments, employees, projects, employee_projects,
    categories, products, customers, orders, order_items, audit_log
    TO app_readonly_user;

GRANT SELECT ON
    departments, employees, projects, employee_projects,
    categories, products, customers, orders, order_items
    TO app_reporting_user;

-- ------------------------------------------------------------
-- 11. Revoke default public privileges for stronger security
-- ------------------------------------------------------------
REVOKE ALL ON departments, employees, projects, employee_projects,
    categories, products, customers, orders, order_items, audit_log
    FROM PUBLIC;