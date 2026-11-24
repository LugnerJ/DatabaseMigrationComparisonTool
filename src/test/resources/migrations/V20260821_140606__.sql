-- ============================================================
-- COMPLEX MIGRATION SCRIPT: CORPORATE MANAGEMENT PLATFORM
-- ============================================================

-- ------------------------------------------------------------
-- STEP 0: CREATE A DEDICATED DATABASE FOR ANALYTICS WORKLOADS
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS corporate_analytics_db;
CREATE DATABASE corporate_analytics_db;

-- ------------------------------------------------------------
-- STEP 1: DROP EXISTING TABLES IN REVERSE DEPENDENCY ORDER
--         (MUST HAPPEN BEFORE ROLE CLEANUP SO NO OWNED
--          OBJECTS REMAIN ATTACHED TO THE ROLES BELOW)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS suppliers CASCADE;
DROP TABLE IF EXISTS warehouses CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

-- ------------------------------------------------------------
-- STEP 2: CLEAN UP EXISTING ROLES (IDEMPOTENT)
--         DROP OWNED BY REMOVED SINCE ROLES MAY NOT YET
--         EXIST ON A FRESH DATABASE; ALL OWNED TABLE
--         OBJECTS WERE ALREADY REMOVED IN STEP 1 ABOVE.
-- ------------------------------------------------------------
DROP ROLE IF EXISTS corporate_admin_user;
DROP ROLE IF EXISTS corporate_writer_user;
DROP ROLE IF EXISTS corporate_readonly_user;

-- ------------------------------------------------------------
-- STEP 3: CREATE FRESH ROLES WITH SECURE PASSWORD
-- ------------------------------------------------------------
CREATE ROLE corporate_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE ROLE corporate_writer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE corporate_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ------------------------------------------------------------
-- STEP 4: CREATE CORE ORGANIZATIONAL TABLES
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    annual_budget NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150) NOT NULL,
    salary NUMERIC(14,2) NOT NULL CHECK (salary >= 0),
    department_id BIGINT,
    manager_id BIGINT,
    is_terminated BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    registration_date DATE NOT NULL DEFAULT CURRENT_DATE,
    loyalty_points INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0),
    is_vip_customer BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id BIGSERIAL PRIMARY KEY,
    supplier_name VARCHAR(255) NOT NULL,
    contact_email VARCHAR(255) NOT NULL,
    contact_phone VARCHAR(30),
    country_of_origin VARCHAR(100) NOT NULL,
    reliability_score NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    warehouse_name VARCHAR(200) NOT NULL,
    location_address TEXT NOT NULL,
    total_capacity_units INTEGER NOT NULL CHECK (total_capacity_units > 0),
    is_operational BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id BIGINT,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    product_sku VARCHAR(80) NOT NULL UNIQUE,
    category_id BIGINT,
    supplier_id BIGINT,
    unit_price NUMERIC(14,2) NOT NULL CHECK (unit_price >= 0),
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    warehouse_id BIGINT NOT NULL,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0 CHECK (quantity_on_hand >= 0),
    reorder_threshold INTEGER NOT NULL DEFAULT 10,
    last_restocked_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    employee_id BIGINT,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipping_address TEXT NOT NULL,
    total_amount NUMERIC(16,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity_ordered INTEGER NOT NULL CHECK (quantity_ordered > 0),
    unit_price_at_purchase NUMERIC(14,2) NOT NULL,
    line_total NUMERIC(16,2) NOT NULL DEFAULT 0.00
);

-- ------------------------------------------------------------
-- STEP 5: ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT DDL)
-- ------------------------------------------------------------
ALTER TABLE employees
    ADD CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments (department_id);

ALTER TABLE employees
    ADD CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id);

ALTER TABLE categories
    ADD CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories (category_id);

ALTER TABLE products
    ADD CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (category_id);

ALTER TABLE products
    ADD CONSTRAINT fk_products_supplier FOREIGN KEY (supplier_id) REFERENCES suppliers (supplier_id);

ALTER TABLE inventory
    ADD CONSTRAINT fk_inventory_product FOREIGN KEY (product_id) REFERENCES products (product_id);

ALTER TABLE inventory
    ADD CONSTRAINT fk_inventory_warehouse FOREIGN KEY (warehouse_id) REFERENCES warehouses (warehouse_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders (order_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products (product_id);

-- ------------------------------------------------------------
-- STEP 6: COMMIT TABLE STRUCTURE CHANGES
-- ------------------------------------------------------------
COMMIT;

-- ------------------------------------------------------------
-- STEP 7: OWNERSHIP TRANSFER TO ADMIN ROLE
-- ------------------------------------------------------------
ALTER TABLE departments OWNER TO corporate_admin_user;
ALTER TABLE employees OWNER TO corporate_admin_user;
ALTER TABLE customers OWNER TO corporate_admin_user;
ALTER TABLE suppliers OWNER TO corporate_admin_user;
ALTER TABLE warehouses OWNER TO corporate_admin_user;
ALTER TABLE categories OWNER TO corporate_admin_user;
ALTER TABLE products OWNER TO corporate_admin_user;
ALTER TABLE inventory OWNER TO corporate_admin_user;
ALTER TABLE orders OWNER TO corporate_admin_user;
ALTER TABLE order_items OWNER TO corporate_admin_user;

-- ------------------------------------------------------------
-- STEP 8: GRANT PERMISSIONS TO WRITER ROLE
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO corporate_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO corporate_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO corporate_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON suppliers TO corporate_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouses TO corporate_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO corporate_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO corporate_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory TO corporate_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO corporate_writer_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO corporate_writer_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO corporate_writer_user;

-- ------------------------------------------------------------
-- STEP 9: GRANT PERMISSIONS TO READONLY ROLE
-- ------------------------------------------------------------
GRANT SELECT ON departments TO corporate_readonly_user;
GRANT SELECT ON employees TO corporate_readonly_user;
GRANT SELECT ON customers TO corporate_readonly_user;
GRANT SELECT ON suppliers TO corporate_readonly_user;
GRANT SELECT ON warehouses TO corporate_readonly_user;
GRANT SELECT ON categories TO corporate_readonly_user;
GRANT SELECT ON products TO corporate_readonly_user;
GRANT SELECT ON inventory TO corporate_readonly_user;
GRANT SELECT ON orders TO corporate_readonly_user;
GRANT SELECT ON order_items TO corporate_readonly_user;

-- ------------------------------------------------------------
-- STEP 10: REVOKE DANGEROUS PUBLIC PRIVILEGES
-- ------------------------------------------------------------
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON suppliers FROM PUBLIC;
REVOKE ALL ON warehouses FROM PUBLIC;
REVOKE ALL ON categories FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON inventory FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;

-- ------------------------------------------------------------
-- STEP 11: FINAL COMMIT FOR PERMISSION CHANGES
-- ------------------------------------------------------------
COMMIT;