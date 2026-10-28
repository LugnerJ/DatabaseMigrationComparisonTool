-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates multiple tables, users, roles, and permissions
-- PostgreSQL 16 Compatible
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
-- SECTION 2: DROP EXISTING ROLES IF THEY EXIST
-- ============================================================

DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_readonly_user;
DROP ROLE IF EXISTS app_readwrite_user;
DROP ROLE IF EXISTS app_auditor_user;

-- ============================================================
-- SECTION 3: CREATE ROLES / USERS WITH SPECIFIED PASSWORD
-- ============================================================

CREATE USER app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;

CREATE USER app_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER app_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER app_auditor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ============================================================
-- SECTION 4: CREATE CORE TABLES - DEPARTMENTS & EMPLOYEES
-- ============================================================

CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_description TEXT,
    department_budget NUMERIC(14,2) DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(120),
    salary NUMERIC(12,2) CHECK (salary >= 0),
    manager_id BIGINT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id) ON DELETE CASCADE
);

CREATE TABLE employee_departments (
    employee_department_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    department_id BIGINT NOT NULL,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    role_in_department VARCHAR(150),
    CONSTRAINT fk_empdept_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id) ON DELETE CASCADE,
    CONSTRAINT fk_empdept_department FOREIGN KEY (department_id) REFERENCES departments(department_id) ON DELETE CASCADE,
    CONSTRAINT uq_employee_department UNIQUE (employee_id, department_id)
);

-- ============================================================
-- SECTION 5: CREATE CUSTOMER RELATED TABLES
-- ============================================================

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    date_registered TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    is_vip BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_line_1 VARCHAR(255) NOT NULL,
    address_line_2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_address_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);

-- ============================================================
-- SECTION 6: CREATE PRODUCT RELATED TABLES
-- ============================================================

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id BIGINT NULL,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_category_parent FOREIGN KEY (parent_category_id) REFERENCES categories(category_id) ON DELETE CASCADE
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    unit_price NUMERIC(12,2) NOT NULL CHECK (unit_price >= 0),
    stock_quantity INTEGER NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories (
    product_category_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    category_id BIGINT NOT NULL,
    CONSTRAINT fk_prodcat_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE,
    CONSTRAINT fk_prodcat_category FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE CASCADE,
    CONSTRAINT uq_product_category UNIQUE (product_id, category_id)
);

-- ============================================================
-- SECTION 7: CREATE ORDER RELATED TABLES
-- ============================================================

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    employee_id BIGINT NULL,
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipping_address_id BIGINT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_employee FOREIGN KEY (employee_id) REFERENCES employees(employee_id) ON DELETE CASCADE,
    CONSTRAINT fk_order_address FOREIGN KEY (shipping_address_id) REFERENCES customer_addresses(address_id) ON DELETE CASCADE
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price_at_purchase NUMERIC(12,2) NOT NULL CHECK (unit_price_at_purchase >= 0),
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_orderitem_order FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT fk_orderitem_product FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

-- ============================================================
-- SECTION 8: CREATE AUDIT LOG TABLE
-- ============================================================

CREATE TABLE audit_logs (
    audit_log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(150) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

-- ============================================================
-- SECTION 9: CREATE INDEXES FOR PERFORMANCE
-- ============================================================

CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_employee_id ON orders(employee_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_customer_addresses_customer_id ON customer_addresses(customer_id);
CREATE INDEX idx_categories_parent_id ON categories(parent_category_id);

-- ============================================================
-- SECTION 10: GRANT SCHEMA USAGE PERMISSIONS
-- ============================================================

GRANT USAGE ON SCHEMA public TO app_admin_user;
GRANT USAGE ON SCHEMA public TO app_readonly_user;
GRANT USAGE ON SCHEMA public TO app_readwrite_user;
GRANT USAGE ON SCHEMA public TO app_auditor_user;

-- ============================================================
-- SECTION 11: GRANT PERMISSIONS TO ADMIN USER (FULL ACCESS)
-- ============================================================

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;

-- ============================================================
-- SECTION 12: GRANT PERMISSIONS TO READONLY USER
-- ============================================================

GRANT SELECT ON departments TO app_readonly_user;
GRANT SELECT ON employees TO app_readonly_user;
GRANT SELECT ON employee_departments TO app_readonly_user;
GRANT SELECT ON customers TO app_readonly_user;
GRANT SELECT ON customer_addresses TO app_readonly_user;
GRANT SELECT ON categories TO app_readonly_user;
GRANT SELECT ON products TO app_readonly_user;
GRANT SELECT ON product_categories TO app_readonly_user;
GRANT SELECT ON orders TO app_readonly_user;
GRANT SELECT ON order_items TO app_readonly_user;

-- ============================================================
-- SECTION 13: GRANT PERMISSIONS TO READWRITE USER
-- ============================================================

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_departments TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_categories TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_readwrite_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_user;

-- ============================================================
-- SECTION 14: GRANT PERMISSIONS TO AUDITOR USER (READ ONLY ON AUDIT TABLE)
-- ============================================================

GRANT SELECT ON audit_logs TO app_auditor_user;
GRANT SELECT ON orders TO app_auditor_user;
GRANT SELECT ON order_items TO app_auditor_user;
GRANT SELECT ON employees TO app_auditor_user;
GRANT INSERT ON audit_logs TO app_auditor_user;

-- ============================================================
-- SECTION 15: ALTER TABLE OPERATIONS (AUTOCOMMIT, NO CHECK CONSTRAINTS)
-- ============================================================

ALTER TABLE employees ADD COLUMN IF NOT EXISTS termination_date DATE NULL;

ALTER TABLE orders ADD COLUMN IF NOT EXISTS notes TEXT NULL;

ALTER TABLE products ADD COLUMN IF NOT EXISTS discount_percentage NUMERIC(5,2) NULL DEFAULT 0.00;

ALTER TABLE customers ADD COLUMN IF NOT EXISTS referral_source VARCHAR(150) NULL;

-- ============================================================
-- SECTION 16: REVOKE UNNECESSARY PUBLIC PRIVILEGES
-- ============================================================

REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON employee_departments FROM PUBLIC;
REVOKE ALL ON customers FROM PUBLIC;
REVOKE ALL ON customer_addresses FROM PUBLIC;
REVOKE ALL ON categories FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON product_categories FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;
REVOKE ALL ON audit_logs FROM PUBLIC;