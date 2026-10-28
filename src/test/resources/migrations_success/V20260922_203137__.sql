-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- PostgreSQL 16 Compatible
-- Creates schema, tables, users, roles and permissions
-- ============================================================

-- ============================================================
-- SECTION 1: DROP EXISTING OBJECTS (IF EXISTS) FOR IDEMPOTENCY
-- ============================================================

DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS product_categories CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customer_addresses CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employee_roles CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;

-- ============================================================
-- SECTION 2: DROP EXISTING ROLES (IF EXISTS) FOR IDEMPOTENCY
-- ============================================================

DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_readonly_user;
DROP ROLE IF EXISTS app_readwrite_user;
DROP ROLE IF EXISTS app_reporting_user;
DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS app_readwrite_role;

-- ============================================================
-- SECTION 3: CREATE ROLES (GROUP LEVEL PERMISSIONS)
-- ============================================================

CREATE ROLE app_admin_role NOLOGIN;
CREATE ROLE app_readonly_role NOLOGIN;
CREATE ROLE app_readwrite_role NOLOGIN;

-- ============================================================
-- SECTION 4: CREATE USERS WITH LOGIN CAPABILITY
-- ============================================================

CREATE ROLE app_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;
CREATE ROLE app_readonly_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE app_readwrite_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE app_reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

-- ============================================================
-- SECTION 5: GRANT ROLE MEMBERSHIP TO USERS
-- ============================================================

GRANT app_admin_role TO app_admin_user;
GRANT app_readonly_role TO app_readonly_user;
GRANT app_readonly_role TO app_reporting_user;
GRANT app_readwrite_role TO app_readwrite_user;

-- ============================================================
-- SECTION 6: CREATE TABLE - departments
-- ============================================================

CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_description TEXT,
    department_budget NUMERIC(18,2) DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- SECTION 7: CREATE TABLE - employees
-- ============================================================

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT REFERENCES departments(department_id) ON DELETE RESTRICT,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    is_terminated BOOLEAN NOT NULL DEFAULT FALSE,
    manager_id BIGINT REFERENCES employees(employee_id) ON DELETE RESTRICT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- SECTION 8: CREATE TABLE - employee_roles
-- ============================================================

CREATE TABLE employee_roles (
    employee_role_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    role_title VARCHAR(120) NOT NULL,
    role_level SMALLINT NOT NULL DEFAULT 1,
    assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    revoked_at TIMESTAMP WITHOUT TIME ZONE
);

-- ============================================================
-- SECTION 9: CREATE TABLE - customers
-- ============================================================

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    date_of_birth DATE,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    is_vip_customer BOOLEAN NOT NULL DEFAULT FALSE,
    registered_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- SECTION 10: CREATE TABLE - customer_addresses
-- ============================================================

CREATE TABLE customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    address_line_one VARCHAR(255) NOT NULL,
    address_line_two VARCHAR(255),
    city_name VARCHAR(120) NOT NULL,
    state_or_province VARCHAR(120),
    postal_code VARCHAR(20),
    country_name VARCHAR(120) NOT NULL,
    is_default_address BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- SECTION 11: CREATE TABLE - categories
-- ============================================================

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id BIGINT REFERENCES categories(category_id) ON DELETE RESTRICT,
    category_description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- SECTION 12: CREATE TABLE - products
-- ============================================================

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    product_sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- SECTION 13: CREATE TABLE - product_categories (many-to-many)
-- ============================================================

CREATE TABLE product_categories (
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    category_id BIGINT NOT NULL REFERENCES categories(category_id) ON DELETE CASCADE,
    assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, category_id)
);

-- ============================================================
-- SECTION 14: CREATE TABLE - orders
-- ============================================================

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
    employee_id BIGINT REFERENCES employees(employee_id) ON DELETE RESTRICT,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(16,2) NOT NULL DEFAULT 0.00,
    order_placed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_shipped_at TIMESTAMP WITHOUT TIME ZONE,
    order_delivered_at TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- SECTION 15: CREATE TABLE - order_items
-- ============================================================

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity_ordered INTEGER NOT NULL DEFAULT 1,
    unit_price_at_order_time NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    line_item_total NUMERIC(16,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- SECTION 16: CREATE TABLE - audit_logs
-- ============================================================

CREATE TABLE audit_logs (
    audit_log_id BIGSERIAL PRIMARY KEY,
    performed_by_user VARCHAR(150),
    affected_table_name VARCHAR(150) NOT NULL,
    affected_record_id BIGINT,
    operation_type VARCHAR(20) NOT NULL,
    operation_details TEXT,
    performed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- SECTION 17: GRANT SCHEMA LEVEL USAGE PERMISSIONS
-- ============================================================

GRANT USAGE ON SCHEMA public TO app_admin_role;
GRANT USAGE ON SCHEMA public TO app_readonly_role;
GRANT USAGE ON SCHEMA public TO app_readwrite_role;

-- ============================================================
-- SECTION 18: GRANT ADMIN ROLE FULL PRIVILEGES ON ALL TABLES
-- ============================================================

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;

-- ============================================================
-- SECTION 19: GRANT READONLY ROLE SELECT PRIVILEGES
-- ============================================================

GRANT SELECT ON departments TO app_readonly_role;
GRANT SELECT ON employees TO app_readonly_role;
GRANT SELECT ON employee_roles TO app_readonly_role;
GRANT SELECT ON customers TO app_readonly_role;
GRANT SELECT ON customer_addresses TO app_readonly_role;
GRANT SELECT ON categories TO app_readonly_role;
GRANT SELECT ON products TO app_readonly_role;
GRANT SELECT ON product_categories TO app_readonly_role;
GRANT SELECT ON orders TO app_readonly_role;
GRANT SELECT ON order_items TO app_readonly_role;
GRANT SELECT ON audit_logs TO app_readonly_role;

-- ============================================================
-- SECTION 20: GRANT READWRITE ROLE SELECT/INSERT/UPDATE/DELETE
-- ============================================================

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_roles TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_categories TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_readwrite_role;
GRANT SELECT, INSERT ON audit_logs TO app_readwrite_role;

-- ============================================================
-- SECTION 21: GRANT USAGE ON SEQUENCES FOR READWRITE ROLE
-- ============================================================

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_role;

-- ============================================================
-- SECTION 22: REVOKE UNNECESSARY PUBLIC PRIVILEGES
-- ============================================================

REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON employee_roles FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON customer_addresses FROM PUBLIC;
REVOKE ALL ON categories FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON product_categories FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON audit_logs FROM PUBLIC;

-- ============================================================
-- SECTION 23: CREATE INDEXES FOR PERFORMANCE OPTIMIZATION
-- ============================================================

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_employee_roles_employee_id ON employee_roles(employee_id);
CREATE INDEX idx_customer_addresses_customer_id ON customer_addresses(customer_id);
CREATE INDEX idx_categories_parent_category_id ON categories(parent_category_id);
CREATE INDEX idx_product_categories_category_id ON product_categories(category_id);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_employee_id ON orders(employee_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_audit_logs_affected_table_name ON audit_logs(affected_table_name);

-- ============================================================
-- SECTION 24: ADD ADDITIONAL COLUMN VIA ALTER TABLE (AUTOCOMMIT)
-- ============================================================

ALTER TABLE customers ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE products ADD COLUMN warehouse_location VARCHAR(100);
ALTER TABLE orders ADD COLUMN cancellation_reason TEXT;