-- ============================================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates schema, tables, users, roles and permissions
-- PostgreSQL 16 Compatible
-- ============================================================================

-- ----------------------------------------------------------------------------
-- DROP EXISTING OBJECTS IF THEY EXIST (in reverse dependency order)
-- ----------------------------------------------------------------------------

DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS product_categories CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employee_departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS customer_addresses CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;

-- ----------------------------------------------------------------------------
-- SAFELY DROP OWNED OBJECTS FOR ROLES, ONLY IF THE ROLE ACTUALLY EXISTS
-- (Uses a temporary helper function because DROP OWNED BY fails immediately
--  if the target role does not exist yet on a fresh database)
-- ----------------------------------------------------------------------------

CREATE OR REPLACE FUNCTION pg_temp.drop_owned_if_exists(role_name TEXT) RETURNS void AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = role_name) THEN
        EXECUTE format('DROP OWNED BY %I CASCADE', role_name);
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT pg_temp.drop_owned_if_exists('app_read_user');
SELECT pg_temp.drop_owned_if_exists('app_write_user');
SELECT pg_temp.drop_owned_if_exists('app_admin_user');
SELECT pg_temp.drop_owned_if_exists('app_report_user');

DROP FUNCTION pg_temp.drop_owned_if_exists(TEXT);

-- ----------------------------------------------------------------------------
-- DROP EXISTING ROLES/USERS IF THEY EXIST
-- ----------------------------------------------------------------------------

DROP ROLE IF EXISTS app_read_user;
DROP ROLE IF EXISTS app_write_user;
DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_report_user;
DROP ROLE IF EXISTS app_readonly_group;
DROP ROLE IF EXISTS app_readwrite_group;

-- ----------------------------------------------------------------------------
-- CREATE ROLES / GROUPS
-- ----------------------------------------------------------------------------

CREATE ROLE app_readonly_group NOLOGIN;
CREATE ROLE app_readwrite_group NOLOGIN;

CREATE ROLE app_read_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_write_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;
CREATE ROLE app_report_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_readonly_group TO app_read_user;
GRANT app_readonly_group TO app_report_user;
GRANT app_readwrite_group TO app_write_user;
GRANT app_readwrite_group TO app_admin_user;

-- ----------------------------------------------------------------------------
-- CREATE TABLE: departments
-- ----------------------------------------------------------------------------

CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    description TEXT,
    budget NUMERIC(15,2) DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- CREATE TABLE: employees
-- ----------------------------------------------------------------------------

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(100),
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    manager_id BIGINT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id)
);

-- ----------------------------------------------------------------------------
-- CREATE TABLE: employee_departments (junction table)
-- ----------------------------------------------------------------------------

CREATE TABLE employee_departments (
    employee_department_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    department_id BIGINT NOT NULL,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_empdept_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE,
    CONSTRAINT fk_empdept_department FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE,
    CONSTRAINT uq_employee_department UNIQUE (employee_id, department_id)
);

-- ----------------------------------------------------------------------------
-- CREATE TABLE: categories
-- ----------------------------------------------------------------------------

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id BIGINT,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories (category_id)
);

-- ----------------------------------------------------------------------------
-- CREATE TABLE: products
-- ----------------------------------------------------------------------------

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- CREATE TABLE: product_categories (junction table)
-- ----------------------------------------------------------------------------

CREATE TABLE product_categories (
    product_category_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    category_id BIGINT NOT NULL,
    CONSTRAINT fk_prodcat_product FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE,
    CONSTRAINT fk_prodcat_category FOREIGN KEY (category_id) REFERENCES categories (category_id) ON DELETE CASCADE,
    CONSTRAINT uq_product_category UNIQUE (product_id, category_id)
);

-- ----------------------------------------------------------------------------
-- CREATE TABLE: customers
-- ----------------------------------------------------------------------------

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    registration_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    is_vip BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- CREATE TABLE: customer_addresses
-- ----------------------------------------------------------------------------

CREATE TABLE customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_custaddr_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE
);

-- ----------------------------------------------------------------------------
-- CREATE TABLE: orders
-- ----------------------------------------------------------------------------

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    employee_id BIGINT,
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    shipping_address_id BIGINT,
    notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT fk_orders_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id),
    CONSTRAINT fk_orders_address FOREIGN KEY (shipping_address_id) REFERENCES customer_addresses (address_id)
);

-- ----------------------------------------------------------------------------
-- CREATE TABLE: order_items
-- ----------------------------------------------------------------------------

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    discount_percentage NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_orderitems_order FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE,
    CONSTRAINT fk_orderitems_product FOREIGN KEY (product_id) REFERENCES products (product_id)
);

-- ----------------------------------------------------------------------------
-- CREATE TABLE: audit_logs
-- ----------------------------------------------------------------------------

CREATE TABLE audit_logs (
    audit_log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id BIGINT,
    changed_by VARCHAR(150),
    change_description TEXT,
    old_data TEXT,
    new_data TEXT,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ----------------------------------------------------------------------------
-- CREATE INDEXES FOR PERFORMANCE
-- ----------------------------------------------------------------------------

CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_orders_employee_id ON orders (employee_id);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_customer_addresses_customer_id ON customer_addresses (customer_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs (table_name);
CREATE INDEX idx_audit_logs_changed_at ON audit_logs (changed_at);

-- ----------------------------------------------------------------------------
-- GRANT SCHEMA USAGE
-- ----------------------------------------------------------------------------

GRANT USAGE ON SCHEMA public TO app_readonly_group;
GRANT USAGE ON SCHEMA public TO app_readwrite_group;
GRANT USAGE ON SCHEMA public TO app_report_user;

-- ----------------------------------------------------------------------------
-- GRANT PERMISSIONS TO READONLY GROUP
-- ----------------------------------------------------------------------------

GRANT SELECT ON departments TO app_readonly_group;
GRANT SELECT ON employees TO app_readonly_group;
GRANT SELECT ON employee_departments TO app_readonly_group;
GRANT SELECT ON categories TO app_readonly_group;
GRANT SELECT ON products TO app_readonly_group;
GRANT SELECT ON product_categories TO app_readonly_group;
GRANT SELECT ON customers TO app_readonly_group;
GRANT SELECT ON customer_addresses TO app_readonly_group;
GRANT SELECT ON orders TO app_readonly_group;
GRANT SELECT ON order_items TO app_readonly_group;
GRANT SELECT ON audit_logs TO app_readonly_group;

-- ----------------------------------------------------------------------------
-- GRANT PERMISSIONS TO READWRITE GROUP
-- ----------------------------------------------------------------------------

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite_group;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite_group;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_departments TO app_readwrite_group;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_readwrite_group;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_readwrite_group;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_categories TO app_readwrite_group;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_readwrite_group;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO app_readwrite_group;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_readwrite_group;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_readwrite_group;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_readwrite_group;

-- ----------------------------------------------------------------------------
-- GRANT USAGE ON SEQUENCES FOR READWRITE GROUP
-- ----------------------------------------------------------------------------

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_group;

-- ----------------------------------------------------------------------------
-- GRANT SPECIFIC PERMISSIONS TO REPORT USER (READ ONLY ON SPECIFIC TABLES)
-- ----------------------------------------------------------------------------

GRANT SELECT ON orders TO app_report_user;
GRANT SELECT ON order_items TO app_report_user;
GRANT SELECT ON customers TO app_report_user;
GRANT SELECT ON products TO app_report_user;

-- ----------------------------------------------------------------------------
-- REVOKE DEFAULT PUBLIC PERMISSIONS FOR SECURITY
-- ----------------------------------------------------------------------------

REVOKE ALL ON audit_logs FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;

-- ----------------------------------------------------------------------------
-- ADD ADDITIONAL CONSTRAINTS VIA ALTER TABLE (AUTOCOMMIT, NOT ON VIEWS)
-- ----------------------------------------------------------------------------

ALTER TABLE orders
    ADD CONSTRAINT chk_orders_status CHECK (order_status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED'));

ALTER TABLE order_items
    ADD CONSTRAINT chk_orderitems_quantity CHECK (quantity > 0);

ALTER TABLE products
    ADD CONSTRAINT chk_products_price CHECK (unit_price >= 0);

ALTER TABLE employees
    ADD CONSTRAINT chk_employees_salary CHECK (salary >= 0);