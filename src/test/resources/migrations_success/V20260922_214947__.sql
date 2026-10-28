-- ============================================================
-- COMPLEX MIGRATION: Multi-table schema with users and permissions
-- PostgreSQL 16 Compatible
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
DROP TABLE IF EXISTS employee_departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;

-- ============================================================
-- SECTION 2: DROP EXISTING ROLES (IF EXISTS) FOR IDEMPOTENCY
-- ============================================================

DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS app_readwrite_role;
DROP ROLE IF EXISTS app_migration_user;
DROP ROLE IF EXISTS app_reporting_user;

-- ============================================================
-- SECTION 3: CREATE ROLES AND USERS WITH SECURE PASSWORDS
-- ============================================================

CREATE ROLE app_admin_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE app_readonly_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readwrite_role WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_migration_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;
CREATE ROLE app_reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ============================================================
-- SECTION 4: CREATE CORE ORGANIZATIONAL TABLES
-- ============================================================

CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    department_description TEXT,
    department_budget NUMERIC(15, 2) DEFAULT 0.00,
    is_active_department BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150),
    salary_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    manager_employee_id BIGINT,
    is_active_employee BOOLEAN NOT NULL DEFAULT TRUE,
    termination_date DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_employee_id) REFERENCES employees (employee_id) ON DELETE RESTRICT
);

CREATE TABLE employee_departments (
    employee_department_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    department_id BIGINT NOT NULL,
    assigned_from_date DATE NOT NULL DEFAULT CURRENT_DATE,
    assigned_to_date DATE,
    is_primary_department BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_empdept_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE,
    CONSTRAINT fk_empdept_department FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE,
    CONSTRAINT uq_employee_department_pair UNIQUE (employee_id, department_id)
);

-- ============================================================
-- SECTION 5: CREATE CUSTOMER AND ADDRESS TABLES
-- ============================================================

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    customer_uuid UUID NOT NULL DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    date_of_birth DATE,
    registration_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_verified_customer BOOLEAN NOT NULL DEFAULT FALSE,
    loyalty_points_balance INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_line_one VARCHAR(255) NOT NULL,
    address_line_two VARCHAR(255),
    city_name VARCHAR(100) NOT NULL,
    state_or_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country_name VARCHAR(100) NOT NULL DEFAULT 'United States',
    is_default_shipping_address BOOLEAN NOT NULL DEFAULT FALSE,
    is_default_billing_address BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_custaddr_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE CASCADE
);

-- ============================================================
-- SECTION 6: CREATE PRODUCT CATALOG TABLES
-- ============================================================

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id BIGINT,
    category_description TEXT,
    display_order_number INTEGER NOT NULL DEFAULT 0,
    is_active_category BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories (category_id) ON DELETE RESTRICT
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    product_sku VARCHAR(64) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    unit_price_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    stock_quantity_available INTEGER NOT NULL DEFAULT 0,
    weight_in_kilograms NUMERIC(8, 3),
    is_discontinued_product BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories (
    product_category_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    category_id BIGINT NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_prodcat_product FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE,
    CONSTRAINT fk_prodcat_category FOREIGN KEY (category_id) REFERENCES categories (category_id) ON DELETE CASCADE,
    CONSTRAINT uq_product_category_pair UNIQUE (product_id, category_id)
);

-- ============================================================
-- SECTION 7: CREATE ORDER MANAGEMENT TABLES
-- ============================================================

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    order_uuid UUID NOT NULL DEFAULT gen_random_uuid(),
    customer_id BIGINT NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'PENDING',
    order_placed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipped_at TIMESTAMP WITHOUT TIME ZONE,
    delivered_at TIMESTAMP WITHOUT TIME ZONE,
    total_amount_due NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    shipping_address_id BIGINT,
    billing_address_id BIGINT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE RESTRICT,
    CONSTRAINT fk_orders_shipping_address FOREIGN KEY (shipping_address_id) REFERENCES customer_addresses (address_id) ON DELETE RESTRICT,
    CONSTRAINT fk_orders_billing_address FOREIGN KEY (billing_address_id) REFERENCES customer_addresses (address_id) ON DELETE RESTRICT
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity_ordered INTEGER NOT NULL DEFAULT 1,
    unit_price_at_purchase NUMERIC(12, 2) NOT NULL,
    line_item_discount_amount NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_orderitems_order FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE,
    CONSTRAINT fk_orderitems_product FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE RESTRICT
);

-- ============================================================
-- SECTION 8: CREATE AUDIT LOG TABLE
-- ============================================================

CREATE TABLE audit_logs (
    audit_log_id BIGSERIAL PRIMARY KEY,
    table_name_affected VARCHAR(150) NOT NULL,
    operation_type_performed VARCHAR(20) NOT NULL,
    changed_by_user_name VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    change_timestamp TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data_snapshot TEXT,
    new_data_snapshot TEXT
);

-- ============================================================
-- SECTION 9: CREATE INDEXES FOR PERFORMANCE OPTIMIZATION
-- ============================================================

CREATE INDEX idx_employees_manager_employee_id ON employees (manager_employee_id);
CREATE INDEX idx_employee_departments_employee_id ON employee_departments (employee_id);
CREATE INDEX idx_employee_departments_department_id ON employee_departments (department_id);
CREATE INDEX idx_customer_addresses_customer_id ON customer_addresses (customer_id);
CREATE INDEX idx_categories_parent_category_id ON categories (parent_category_id);
CREATE INDEX idx_product_categories_product_id ON product_categories (product_id);
CREATE INDEX idx_product_categories_category_id ON product_categories (category_id);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_orders_order_status ON orders (order_status);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_audit_logs_table_name_affected ON audit_logs (table_name_affected);

-- ============================================================
-- SECTION 10: GRANT SCHEMA USAGE PERMISSIONS TO ALL ROLES
-- ============================================================

GRANT USAGE ON SCHEMA public TO app_admin_role;
GRANT USAGE ON SCHEMA public TO app_readonly_role;
GRANT USAGE ON SCHEMA public TO app_readwrite_role;
GRANT USAGE ON SCHEMA public TO app_reporting_user;

-- ============================================================
-- SECTION 11: GRANT FULL PRIVILEGES TO ADMIN ROLE
-- ============================================================

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;

-- ============================================================
-- SECTION 12: GRANT READ-ONLY PRIVILEGES TO READONLY ROLE
-- ============================================================

GRANT SELECT ON departments TO app_readonly_role;
GRANT SELECT ON employees TO app_readonly_role;
GRANT SELECT ON employee_departments TO app_readonly_role;
GRANT SELECT ON customers TO app_readonly_role;
GRANT SELECT ON customer_addresses TO app_readonly_role;
GRANT SELECT ON categories TO app_readonly_role;
GRANT SELECT ON products TO app_readonly_role;
GRANT SELECT ON product_categories TO app_readonly_role;
GRANT SELECT ON orders TO app_readonly_role;
GRANT SELECT ON order_items TO app_readonly_role;
GRANT SELECT ON audit_logs TO app_readonly_role;

-- ============================================================
-- SECTION 13: GRANT READ-WRITE PRIVILEGES TO READWRITE ROLE
-- ============================================================

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_departments TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_categories TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_readwrite_role;
GRANT SELECT, INSERT ON audit_logs TO app_readwrite_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_role;

-- ============================================================
-- SECTION 14: GRANT LIMITED REPORTING PRIVILEGES
-- ============================================================

GRANT SELECT ON customers TO app_reporting_user;
GRANT SELECT ON orders TO app_reporting_user;
GRANT SELECT ON order_items TO app_reporting_user;
GRANT SELECT ON products TO app_reporting_user;

-- ============================================================
-- SECTION 15: ASSIGN ROLE MEMBERSHIPS
-- ============================================================

GRANT app_readonly_role TO app_reporting_user;
GRANT app_readwrite_role TO app_migration_user;

-- ============================================================
-- SECTION 16: REVOKE PUBLIC PRIVILEGES FOR SECURITY HARDENING
-- ============================================================

REVOKE ALL PRIVILEGES ON departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employees FROM PUBLIC;
REVOKE ALL PRIVILEGES ON employee_departments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON customers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON customer_addresses FROM PUBLIC;
REVOKE ALL PRIVILEGES ON categories FROM PUBLIC;
REVOKE ALL PRIVILEGES ON products FROM PUBLIC;
REVOKE ALL PRIVILEGES ON product_categories FROM PUBLIC;
REVOKE ALL PRIVILEGES ON orders FROM PUBLIC;
REVOKE ALL PRIVILEGES ON order_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON audit_logs FROM PUBLIC;