-- =====================================================================
-- COMPLEX MIGRATION: Multi-Tenant Retail Management System
-- PostgreSQL 16 Compatible Migration Script
-- =====================================================================

-- =====================================================================
-- SECTION 1: DROP EXISTING TABLES (IF EXISTS) TO ENSURE IDEMPOTENCY
-- =====================================================================
DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS inventory CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS suppliers CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;

-- =====================================================================
-- SECTION 2: CREATE CORE ORGANIZATIONAL TABLES
-- =====================================================================
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    budget_allocation NUMERIC(14,2) DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    department_id INTEGER,
    manager_id INTEGER,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================================
-- SECTION 3: CREATE PRODUCT CATALOG TABLES
-- =====================================================================
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    parent_category_id INTEGER,
    description TEXT,
    display_order INTEGER DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(200) NOT NULL,
    contact_person VARCHAR(150),
    contact_email VARCHAR(255),
    contact_phone VARCHAR(30),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    rating NUMERIC(3,2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    category_id INTEGER,
    supplier_id INTEGER,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    discount_percentage NUMERIC(5,2) DEFAULT 0.00,
    description TEXT,
    weight_kg NUMERIC(8,3),
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL,
    warehouse_location VARCHAR(150) NOT NULL,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 10,
    last_restocked_at TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- =====================================================================
-- SECTION 4: CREATE CUSTOMER AND ORDER TABLES
-- =====================================================================
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    registration_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_vip BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    employee_id INTEGER,
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipping_address VARCHAR(255),
    shipping_city VARCHAR(100),
    shipping_country VARCHAR(100),
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price_snapshot NUMERIC(12,2) NOT NULL,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

-- =====================================================================
-- SECTION 5: CREATE AUDIT LOG TABLE
-- =====================================================================
CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(150),
    change_timestamp TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT
);

-- =====================================================================
-- SECTION 6: ADD FOREIGN KEY CONSTRAINTS (AUTOCOMMIT ALTER TABLE)
-- =====================================================================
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

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id);

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders (order_id);

ALTER TABLE order_items
    ADD CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products (product_id);

-- =====================================================================
-- SECTION 7: DROP EXISTING ROLES/USERS IF THEY EXIST
-- =====================================================================
DROP ROLE IF EXISTS retail_admin;
DROP ROLE IF EXISTS retail_readonly;
DROP ROLE IF EXISTS retail_app_writer;
DROP ROLE IF EXISTS retail_auditor;

-- =====================================================================
-- SECTION 8: CREATE ROLES / USERS WITH SPECIFIED PASSWORD
-- =====================================================================
CREATE ROLE retail_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;

CREATE ROLE retail_readonly LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE retail_app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE ROLE retail_auditor LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- =====================================================================
-- SECTION 9: GRANT SCHEMA USAGE PERMISSIONS
-- =====================================================================
GRANT USAGE ON SCHEMA public TO retail_admin;
GRANT USAGE ON SCHEMA public TO retail_readonly;
GRANT USAGE ON SCHEMA public TO retail_app_writer;
GRANT USAGE ON SCHEMA public TO retail_auditor;

-- =====================================================================
-- SECTION 10: GRANT TABLE-LEVEL PERMISSIONS FOR READONLY ROLE
-- =====================================================================
GRANT SELECT ON departments TO retail_readonly;
GRANT SELECT ON employees TO retail_readonly;
GRANT SELECT ON categories TO retail_readonly;
GRANT SELECT ON suppliers TO retail_readonly;
GRANT SELECT ON products TO retail_readonly;
GRANT SELECT ON inventory TO retail_readonly;
GRANT SELECT ON customers TO retail_readonly;
GRANT SELECT ON orders TO retail_readonly;
GRANT SELECT ON order_items TO retail_readonly;
GRANT SELECT ON audit_log TO retail_readonly;

-- =====================================================================
-- SECTION 11: GRANT TABLE-LEVEL PERMISSIONS FOR APPLICATION WRITER ROLE
-- =====================================================================
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO retail_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO retail_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO retail_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON suppliers TO retail_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO retail_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory TO retail_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO retail_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO retail_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO retail_app_writer;

-- =====================================================================
-- SECTION 12: GRANT PERMISSIONS FOR AUDITOR ROLE (READ-ONLY ON AUDIT LOG)
-- =====================================================================
GRANT SELECT ON audit_log TO retail_auditor;
GRANT SELECT ON orders TO retail_auditor;
GRANT SELECT ON order_items TO retail_auditor;
GRANT INSERT ON audit_log TO retail_auditor;

-- =====================================================================
-- SECTION 13: GRANT ALL PRIVILEGES TO ADMIN ROLE ON ALL TABLES
-- =====================================================================
GRANT ALL PRIVILEGES ON departments TO retail_admin;
GRANT ALL PRIVILEGES ON employees TO retail_admin;
GRANT ALL PRIVILEGES ON categories TO retail_admin;
GRANT ALL PRIVILEGES ON suppliers TO retail_admin;
GRANT ALL PRIVILEGES ON products TO retail_admin;
GRANT ALL PRIVILEGES ON inventory TO retail_admin;
GRANT ALL PRIVILEGES ON customers TO retail_admin;
GRANT ALL PRIVILEGES ON orders TO retail_admin;
GRANT ALL PRIVILEGES ON order_items TO retail_admin;
GRANT ALL PRIVILEGES ON audit_log TO retail_admin;

-- =====================================================================
-- SECTION 14: GRANT USAGE ON SEQUENCES FOR WRITER AND ADMIN ROLES
-- =====================================================================
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO retail_app_writer;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO retail_app_writer;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO retail_app_writer;
GRANT USAGE, SELECT ON SEQUENCE suppliers_supplier_id_seq TO retail_app_writer;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO retail_app_writer;
GRANT USAGE, SELECT ON SEQUENCE inventory_inventory_id_seq TO retail_app_writer;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO retail_app_writer;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO retail_app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO retail_app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_log_audit_id_seq TO retail_auditor;

-- =====================================================================
-- SECTION 15: REVOKE UNNECESSARY PERMISSIONS FROM PUBLIC ROLE
-- =====================================================================
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON categories FROM PUBLIC;
REVOKE ALL ON suppliers FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON inventory FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;