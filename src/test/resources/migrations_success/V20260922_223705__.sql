-- ============================================================
-- MIGRATION: E-Commerce & HR Combined Schema with Roles
-- Target: PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- SECTION 1: ROLE / USER MANAGEMENT
-- ------------------------------------------------------------

DROP ROLE IF EXISTS hr_admin_user;
CREATE ROLE hr_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

DROP ROLE IF EXISTS sales_write_user;
CREATE ROLE sales_write_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS sales_readonly_user;
CREATE ROLE sales_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP ROLE IF EXISTS audit_service_user;
CREATE ROLE audit_service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- SECTION 2: DROP EXISTING TABLES (REVERSE DEPENDENCY ORDER)
-- ------------------------------------------------------------

DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS employee_projects;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- ------------------------------------------------------------
-- SECTION 3: TABLE CREATION - HUMAN RESOURCES DOMAIN
-- ------------------------------------------------------------

CREATE TABLE departments (
    department_id           SERIAL PRIMARY KEY,
    department_name         VARCHAR(120) NOT NULL,
    department_budget       NUMERIC(14,2) DEFAULT 0,
    department_location     VARCHAR(200),
    department_created_at   TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    department_is_active    BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id             SERIAL PRIMARY KEY,
    employee_first_name     VARCHAR(80) NOT NULL,
    employee_last_name      VARCHAR(80) NOT NULL,
    employee_email          VARCHAR(180) NOT NULL UNIQUE,
    employee_phone          VARCHAR(40),
    employee_hire_date      DATE NOT NULL DEFAULT CURRENT_DATE,
    employee_salary         NUMERIC(12,2) NOT NULL DEFAULT 0,
    employee_department_id  INTEGER,
    employee_manager_id     INTEGER,
    employee_created_at     TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    employee_updated_at     TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id              SERIAL PRIMARY KEY,
    project_name            VARCHAR(150) NOT NULL,
    project_description     TEXT,
    project_start_date      DATE NOT NULL DEFAULT CURRENT_DATE,
    project_end_date        DATE,
    project_budget           NUMERIC(14,2) DEFAULT 0,
    project_department_id   INTEGER
);

CREATE TABLE employee_projects (
    employee_project_id     SERIAL PRIMARY KEY,
    employee_id             INTEGER NOT NULL,
    project_id              INTEGER NOT NULL,
    role_on_project          VARCHAR(100),
    hours_allocated          NUMERIC(6,2) DEFAULT 0,
    assigned_at              TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- SECTION 4: TABLE CREATION - SALES / E-COMMERCE DOMAIN
-- ------------------------------------------------------------

CREATE TABLE customers (
    customer_id              SERIAL PRIMARY KEY,
    customer_full_name       VARCHAR(150) NOT NULL,
    customer_email           VARCHAR(180) NOT NULL UNIQUE,
    customer_phone           VARCHAR(40),
    customer_address_line1   VARCHAR(200),
    customer_address_line2   VARCHAR(200),
    customer_city            VARCHAR(100),
    customer_country         VARCHAR(100),
    customer_registered_at   TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id              SERIAL PRIMARY KEY,
    category_name            VARCHAR(120) NOT NULL,
    category_description     TEXT,
    parent_category_id       INTEGER
);

CREATE TABLE suppliers (
    supplier_id              SERIAL PRIMARY KEY,
    supplier_name            VARCHAR(150) NOT NULL,
    supplier_contact_email   VARCHAR(180),
    supplier_contact_phone   VARCHAR(40),
    supplier_country         VARCHAR(100),
    supplier_rating          NUMERIC(3,2) DEFAULT 0
);

CREATE TABLE products (
    product_id               SERIAL PRIMARY KEY,
    product_name             VARCHAR(200) NOT NULL,
    product_description      TEXT,
    product_price            NUMERIC(12,2) NOT NULL DEFAULT 0,
    product_category_id      INTEGER,
    product_supplier_id      INTEGER,
    product_created_at       TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    product_is_discontinued  BOOLEAN DEFAULT FALSE
);

CREATE TABLE inventory (
    inventory_id             SERIAL PRIMARY KEY,
    inventory_product_id     INTEGER NOT NULL,
    inventory_quantity        INTEGER NOT NULL DEFAULT 0,
    inventory_warehouse_code VARCHAR(50),
    inventory_last_updated   TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id                 SERIAL PRIMARY KEY,
    order_customer_id        INTEGER NOT NULL,
    order_status             VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    order_total_amount       NUMERIC(14,2) DEFAULT 0,
    order_placed_at          TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    order_shipped_at         TIMESTAMP WITHOUT TIME ZONE,
    order_notes              TEXT
);

CREATE TABLE order_items (
    order_item_id            SERIAL PRIMARY KEY,
    order_item_order_id      INTEGER NOT NULL,
    order_item_product_id    INTEGER NOT NULL,
    order_item_quantity      INTEGER NOT NULL DEFAULT 1,
    order_item_unit_price    NUMERIC(12,2) NOT NULL DEFAULT 0,
    order_item_subtotal      NUMERIC(14,2) DEFAULT 0
);

CREATE TABLE audit_log (
    audit_log_id             SERIAL PRIMARY KEY,
    audit_table_name         VARCHAR(100) NOT NULL,
    audit_operation          VARCHAR(20) NOT NULL,
    audit_performed_by       VARCHAR(150),
    audit_performed_at       TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    audit_old_data           TEXT,
    audit_new_data           TEXT
);

-- ------------------------------------------------------------
-- SECTION 5: FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE)
-- ------------------------------------------------------------

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department
    FOREIGN KEY (employee_department_id) REFERENCES departments(department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (employee_manager_id) REFERENCES employees(employee_id);

ALTER TABLE projects
    ADD CONSTRAINT fk_projects_department
    FOREIGN KEY (project_department_id) REFERENCES departments(department_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_employee
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id);

ALTER TABLE employee_projects
    ADD CONSTRAINT fk_employee_projects_project
    FOREIGN KEY (project_id) REFERENCES projects(project_id);

ALTER TABLE categories
    ADD CONSTRAINT fk_categories_parent
    FOREIGN KEY (parent_category_id) REFERENCES categories(category_id);

ALTER TABLE products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (product_category_id) REFERENCES categories(category_id);

ALTER TABLE products
    ADD CONSTRAINT fk_products_supplier
    FOREIGN KEY (product_supplier_id) REFERENCES suppliers(supplier_id);

ALTER TABLE inventory
    ADD CONSTRAINT fk_inventory_product
    FOREIGN KEY (inventory_product_id) REFERENCES products(product_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (order_customer_id) REFERENCES customers(customer_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_item_order_id) REFERENCES orders(order_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_product
    FOREIGN KEY (order_item_product_id) REFERENCES products(product_id);

-- ------------------------------------------------------------
-- SECTION 6: PERMISSIONS MANAGEMENT
-- ------------------------------------------------------------

REVOKE ALL PRIVILEGES ON departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employee_projects FROM PUBLIC;
REVOKE ALL PRIVILEGES ON customers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON categories FROM PUBLIC;
REVOKE ALL PRIVILEGES ON suppliers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON products FROM PUBLIC;
REVOKE ALL PRIVILEGES ON inventory FROM PUBLIC;
REVOKE ALL PRIVILEGES ON orders FROM PUBLIC;
REVOKE ALL PRIVILEGES ON order_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON audit_log FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO hr_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_projects TO hr_admin_user;

GRANT SELECT, INSERT, UPDATE ON customers TO sales_write_user;
GRANT SELECT, INSERT, UPDATE ON categories TO sales_write_user;
GRANT SELECT, INSERT, UPDATE ON suppliers TO sales_write_user;
GRANT SELECT, INSERT, UPDATE ON products TO sales_write_user;
GRANT SELECT, INSERT, UPDATE ON inventory TO sales_write_user;
GRANT SELECT, INSERT, UPDATE ON orders TO sales_write_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO sales_write_user;

GRANT SELECT ON customers TO sales_readonly_user;
GRANT SELECT ON categories TO sales_readonly_user;
GRANT SELECT ON suppliers TO sales_readonly_user;
GRANT SELECT ON products TO sales_readonly_user;
GRANT SELECT ON inventory TO sales_readonly_user;
GRANT SELECT ON orders TO sales_readonly_user;
GRANT SELECT ON order_items TO sales_readonly_user;

GRANT SELECT, INSERT ON audit_log TO audit_service_user;
GRANT SELECT ON departments TO audit_service_user;
GRANT SELECT ON employees TO audit_service_user;
GRANT SELECT ON orders TO audit_service_user;
GRANT SELECT ON order_items TO audit_service_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO sales_write_user;