-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates multiple tables, users, roles and permissions
-- Compatible with PostgreSQL 16
-- ============================================================

-- ============================================================
-- SECTION 1: DROP EXISTING OBJECTS IF THEY EXIST
-- ============================================================

DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS product_categories CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customer_addresses CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employee_departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;

-- ============================================================
-- SECTION 2: DROP EXISTING ROLES/USERS IF THEY EXIST
-- ============================================================

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_readwrite;
DROP ROLE IF EXISTS app_reporting;

-- ============================================================
-- SECTION 3: CREATE ROLES / USERS
-- ============================================================

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE app_readwrite WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE app_reporting WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

-- ============================================================
-- SECTION 4: CREATE CORE TABLES
-- ============================================================

CREATE TABLE departments (
    department_id BIGINT PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id BIGINT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_departments (
    employee_department_id BIGINT PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    department_id BIGINT NOT NULL REFERENCES departments(department_id) ON DELETE CASCADE,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    is_primary_department BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE customers (
    customer_id BIGINT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone_number VARCHAR(50),
    registration_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE customer_addresses (
    address_id BIGINT PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    address_line_one VARCHAR(255) NOT NULL,
    address_line_two VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL,
    is_default_address BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE categories (
    category_id BIGINT PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    parent_category_id BIGINT REFERENCES categories(category_id),
    description TEXT
);

CREATE TABLE products (
    product_id BIGINT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories (
    product_category_id BIGINT PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    category_id BIGINT NOT NULL REFERENCES categories(category_id) ON DELETE CASCADE
);

CREATE TABLE orders (
    order_id BIGINT PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
    employee_id BIGINT REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipping_address_id BIGINT REFERENCES customer_addresses(address_id)
);

CREATE TABLE order_items (
    order_item_id BIGINT PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price_at_purchase NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    discount_percentage NUMERIC(5,2) NOT NULL DEFAULT 0.00
);

CREATE TABLE audit_logs (
    audit_log_id BIGINT PRIMARY KEY,
    table_name VARCHAR(150) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(150) NOT NULL,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data_representation TEXT,
    new_data_representation TEXT
);

-- ============================================================
-- SECTION 5: ALTER TABLE STATEMENTS (AUTOCOMMIT, NO CHECK CONSTRAINTS)
-- ============================================================

ALTER TABLE employees ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS loyalty_points INTEGER NOT NULL DEFAULT 0;
ALTER TABLE products ADD COLUMN IF NOT EXISTS sku_code VARCHAR(100);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS location_code VARCHAR(50);

-- ============================================================
-- SECTION 6: REVOKE DEFAULT PRIVILEGES FROM PUBLIC
-- ============================================================

REVOKE ALL ON SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

-- ============================================================
-- SECTION 7: GRANT PRIVILEGES TO ROLES
-- ============================================================

GRANT USAGE ON SCHEMA public TO app_admin, app_readonly, app_readwrite, app_reporting;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON employee_departments TO app_readonly;
GRANT SELECT ON customers TO app_readonly;
GRANT SELECT ON customer_addresses TO app_readonly;
GRANT SELECT ON categories TO app_readonly;
GRANT SELECT ON products TO app_readonly;
GRANT SELECT ON product_categories TO app_readonly;
GRANT SELECT ON orders TO app_readonly;
GRANT SELECT ON order_items TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_categories TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_readwrite;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_readwrite;
GRANT SELECT, INSERT ON audit_logs TO app_readwrite;

GRANT SELECT ON orders TO app_reporting;
GRANT SELECT ON order_items TO app_reporting;
GRANT SELECT ON customers TO app_reporting;
GRANT SELECT ON products TO app_reporting;
GRANT SELECT ON categories TO app_reporting;
GRANT SELECT ON employees TO app_reporting;
GRANT SELECT ON departments TO app_reporting;

-- ============================================================
-- SECTION 8: CREATE INDEXES FOR PERFORMANCE
-- ============================================================

CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_employee_id ON orders(employee_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_products_sku_code ON products(sku_code);
CREATE INDEX idx_categories_parent_category_id ON categories(parent_category_id);
CREATE INDEX idx_customer_addresses_customer_id ON customer_addresses(customer_id);
CREATE INDEX idx_employee_departments_employee_id ON employee_departments(employee_id);
CREATE INDEX idx_employee_departments_department_id ON employee_departments(department_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_changed_at ON audit_logs(changed_at);

-- ============================================================
-- SECTION 9: SEQUENCE OWNERSHIP GRANTS (IF APPLICABLE)
-- ============================================================

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin, app_readwrite;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly, app_reporting;