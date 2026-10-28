-- ============================================================================
-- COMPLEX MIGRATION SCRIPT: RETAIL OPERATIONS PLATFORM
-- Creates schema, tables, roles/users and grants permissions
-- Designed to be re-runnable: existing objects are dropped before creation
-- ============================================================================

-- ----------------------------------------------------------------------------
-- STEP 1: Clean up existing tables (children before parents to respect FKs)
-- ----------------------------------------------------------------------------
DROP TABLE IF EXISTS retail_ops.audit_log;
DROP TABLE IF EXISTS retail_ops.order_items;
DROP TABLE IF EXISTS retail_ops.orders;
DROP TABLE IF EXISTS retail_ops.inventory;
DROP TABLE IF EXISTS retail_ops.products;
DROP TABLE IF EXISTS retail_ops.suppliers;
DROP TABLE IF EXISTS retail_ops.categories;
DROP TABLE IF EXISTS retail_ops.customers;
DROP TABLE IF EXISTS retail_ops.employees;

-- ----------------------------------------------------------------------------
-- STEP 2: Clean up and recreate the dedicated schema
-- ----------------------------------------------------------------------------
DROP SCHEMA IF EXISTS retail_ops;
CREATE SCHEMA retail_ops;

-- ----------------------------------------------------------------------------
-- STEP 3: Clean up existing roles/users, then recreate them
-- ----------------------------------------------------------------------------
DROP ROLE IF EXISTS retail_admin_user;
DROP ROLE IF EXISTS retail_write_user;
DROP ROLE IF EXISTS retail_read_user;
DROP ROLE IF EXISTS retail_audit_user;

CREATE USER retail_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE USER retail_write_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER retail_read_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER retail_audit_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ----------------------------------------------------------------------------
-- STEP 4: Core reference tables
-- ----------------------------------------------------------------------------
CREATE TABLE retail_ops.categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(120) NOT NULL UNIQUE,
    category_description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE retail_ops.suppliers (
    supplier_id BIGSERIAL PRIMARY KEY,
    supplier_name VARCHAR(180) NOT NULL,
    contact_person VARCHAR(150),
    contact_email VARCHAR(200) NOT NULL UNIQUE,
    contact_phone VARCHAR(40),
    supplier_rating NUMERIC(3,2) DEFAULT 0.00 CHECK (supplier_rating >= 0.00 AND supplier_rating <= 5.00),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE retail_ops.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    job_title VARCHAR(120) NOT NULL,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL CHECK (salary >= 0),
    manager_id BIGINT,
    employee_email VARCHAR(200) NOT NULL UNIQUE,
    is_terminated BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE retail_ops.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    full_name VARCHAR(180) NOT NULL,
    email_address VARCHAR(220) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    loyalty_points INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0),
    registration_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_vip_customer BOOLEAN NOT NULL DEFAULT FALSE
);

-- ----------------------------------------------------------------------------
-- STEP 5: Product and inventory related tables
-- ----------------------------------------------------------------------------
CREATE TABLE retail_ops.products (
    product_id BIGSERIAL PRIMARY KEY,
    product_sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(220) NOT NULL,
    product_description TEXT,
    category_id BIGINT NOT NULL,
    supplier_id BIGINT NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL CHECK (unit_price >= 0),
    discount_percentage NUMERIC(5,2) NOT NULL DEFAULT 0.00 CHECK (discount_percentage BETWEEN 0 AND 100),
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE retail_ops.inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    warehouse_location VARCHAR(150) NOT NULL,
    quantity_on_hand INTEGER NOT NULL DEFAULT 0 CHECK (quantity_on_hand >= 0),
    reorder_threshold INTEGER NOT NULL DEFAULT 10 CHECK (reorder_threshold >= 0),
    last_restock_date TIMESTAMP,
    responsible_employee_id BIGINT
);

-- ----------------------------------------------------------------------------
-- STEP 6: Transactional tables
-- ----------------------------------------------------------------------------
CREATE TABLE retail_ops.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    employee_id BIGINT,
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING' CHECK (order_status IN ('PENDING','PROCESSING','SHIPPED','DELIVERED','CANCELLED')),
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00 CHECK (total_amount >= 0),
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL
);

CREATE TABLE retail_ops.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity_ordered INTEGER NOT NULL CHECK (quantity_ordered > 0),
    unit_price_at_purchase NUMERIC(14,2) NOT NULL CHECK (unit_price_at_purchase >= 0),
    line_total NUMERIC(16,2) NOT NULL CHECK (line_total >= 0)
);

CREATE TABLE retail_ops.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_affected VARCHAR(120) NOT NULL,
    operation_type VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT','UPDATE','DELETE')),
    performed_by VARCHAR(150) NOT NULL,
    performed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    change_details TEXT
);

-- ----------------------------------------------------------------------------
-- STEP 7: Foreign key relationships added via ALTER TABLE (autocommit DDL)
-- ----------------------------------------------------------------------------
ALTER TABLE retail_ops.employees
    ADD CONSTRAINT fk_employees_manager
    FOREIGN KEY (manager_id) REFERENCES retail_ops.employees (employee_id);

ALTER TABLE retail_ops.products
    ADD CONSTRAINT fk_products_category
    FOREIGN KEY (category_id) REFERENCES retail_ops.categories (category_id);

ALTER TABLE retail_ops.products
    ADD CONSTRAINT fk_products_supplier
    FOREIGN KEY (supplier_id) REFERENCES retail_ops.suppliers (supplier_id);

ALTER TABLE retail_ops.inventory
    ADD CONSTRAINT fk_inventory_product
    FOREIGN KEY (product_id) REFERENCES retail_ops.products (product_id);

ALTER TABLE retail_ops.inventory
    ADD CONSTRAINT fk_inventory_employee
    FOREIGN KEY (responsible_employee_id) REFERENCES retail_ops.employees (employee_id);

ALTER TABLE retail_ops.orders
    ADD CONSTRAINT fk_orders_customer
    FOREIGN KEY (customer_id) REFERENCES retail_ops.customers (customer_id);

ALTER TABLE retail_ops.orders
    ADD CONSTRAINT fk_orders_employee
    FOREIGN KEY (employee_id) REFERENCES retail_ops.employees (employee_id);

ALTER TABLE retail_ops.order_items
    ADD CONSTRAINT fk_order_items_order
    FOREIGN KEY (order_id) REFERENCES retail_ops.orders (order_id);

ALTER TABLE retail_ops.order_items
    ADD CONSTRAINT fk_order_items_product
    FOREIGN KEY (product_id) REFERENCES retail_ops.products (product_id);

-- ----------------------------------------------------------------------------
-- STEP 8: Additional columns demonstrating incremental schema evolution
-- ----------------------------------------------------------------------------
ALTER TABLE retail_ops.customers
    ADD COLUMN preferred_contact_method VARCHAR(30) DEFAULT 'EMAIL';

ALTER TABLE retail_ops.orders
    ADD COLUMN internal_notes TEXT;

ALTER TABLE retail_ops.products
    ADD COLUMN weight_in_kg NUMERIC(8,3);

-- ----------------------------------------------------------------------------
-- STEP 9: Grant schema-level usage to all application roles
-- ----------------------------------------------------------------------------
GRANT USAGE ON SCHEMA retail_ops TO retail_admin_user;
GRANT USAGE ON SCHEMA retail_ops TO retail_write_user;
GRANT USAGE ON SCHEMA retail_ops TO retail_read_user;
GRANT USAGE ON SCHEMA retail_ops TO retail_audit_user;

-- ----------------------------------------------------------------------------
-- STEP 10: Full privileges for administrative role
-- ----------------------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA retail_ops TO retail_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA retail_ops TO retail_admin_user;

-- ----------------------------------------------------------------------------
-- STEP 11: Read/write privileges for the write role
-- ----------------------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON retail_ops.customers TO retail_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON retail_ops.orders TO retail_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON retail_ops.order_items TO retail_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON retail_ops.products TO retail_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON retail_ops.inventory TO retail_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON retail_ops.suppliers TO retail_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON retail_ops.categories TO retail_write_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA retail_ops TO retail_write_user;

-- ----------------------------------------------------------------------------
-- STEP 12: Read-only privileges for reporting role
-- ----------------------------------------------------------------------------
GRANT SELECT ON retail_ops.customers TO retail_read_user;
GRANT SELECT ON retail_ops.orders TO retail_read_user;
GRANT SELECT ON retail_ops.order_items TO retail_read_user;
GRANT SELECT ON retail_ops.products TO retail_read_user;
GRANT SELECT ON retail_ops.inventory TO retail_read_user;
GRANT SELECT ON retail_ops.suppliers TO retail_read_user;
GRANT SELECT ON retail_ops.categories TO retail_read_user;
GRANT SELECT ON retail_ops.employees TO retail_read_user;

-- ----------------------------------------------------------------------------
-- STEP 13: Restricted audit privileges for the audit role
-- ----------------------------------------------------------------------------
GRANT SELECT, INSERT ON retail_ops.audit_log TO retail_audit_user;
GRANT SELECT ON retail_ops.orders TO retail_audit_user;
GRANT SELECT ON retail_ops.order_items TO retail_audit_user;
GRANT SELECT ON retail_ops.employees TO retail_audit_user;
REVOKE INSERT, UPDATE, DELETE ON retail_ops.orders FROM retail_audit_user;
REVOKE INSERT, UPDATE, DELETE ON retail_ops.order_items FROM retail_audit_user;

-- ----------------------------------------------------------------------------
-- STEP 14: Explicitly revoke dangerous privileges from lower privileged roles
-- ----------------------------------------------------------------------------
REVOKE DELETE ON retail_ops.employees FROM retail_write_user;
REVOKE ALL PRIVILEGES ON retail_ops.audit_log FROM retail_write_user;
REVOKE ALL PRIVILEGES ON retail_ops.audit_log FROM retail_read_user;