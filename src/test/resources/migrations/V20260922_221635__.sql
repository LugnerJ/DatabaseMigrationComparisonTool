-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates schema objects, roles/users, tables, and permissions
-- Compatible with PostgreSQL 16
-- ============================================================

-- ============================================================
-- SECTION 1: DROP EXISTING OBJECTS IF THEY EXIST (CLEAN SLATE)
-- ============================================================

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS product_categories CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employee_departments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS customers CASCADE;

-- ============================================================
-- SECTION 2: DROP EXISTING ROLES/USERS IF THEY EXIST
-- ============================================================

DROP ROLE IF EXISTS app_readonly_user;
DROP ROLE IF EXISTS app_readwrite_user;
DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_reporting_user;
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS app_readwrite_role;
DROP ROLE IF EXISTS app_admin_role;

-- ============================================================
-- SECTION 3: CREATE ROLES (GROUPS) AND USERS WITH PASSWORDS
-- ============================================================

CREATE ROLE app_readonly_role NOLOGIN;
CREATE ROLE app_readwrite_role NOLOGIN;
CREATE ROLE app_admin_role NOLOGIN;

CREATE USER app_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE USER app_readwrite_user WITH PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER CREATEDB NOCREATEROLE;
CREATE USER app_reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE CONNECTION LIMIT 5;

GRANT app_readonly_role TO app_readonly_user;
GRANT app_readwrite_role TO app_readwrite_user;
GRANT app_admin_role TO app_admin_user;
GRANT app_readonly_role TO app_reporting_user;

-- ============================================================
-- SECTION 4: CREATE CORE BUSINESS TABLES
-- ============================================================

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    date_of_birth DATE,
    registration_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    notes TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(150),
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    manager_id BIGINT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id) ON DELETE RESTRICT
);

CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    location VARCHAR(200),
    budget NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_departments (
    employee_department_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL,
    department_id BIGINT NOT NULL,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_ed_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE CASCADE,
    CONSTRAINT fk_ed_department FOREIGN KEY (department_id) REFERENCES departments (department_id) ON DELETE CASCADE,
    CONSTRAINT uq_employee_department UNIQUE (employee_id, department_id)
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id BIGINT NULL,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories (category_id) ON DELETE RESTRICT
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories (
    product_category_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    category_id BIGINT NOT NULL,
    CONSTRAINT fk_pc_product FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE,
    CONSTRAINT fk_pc_category FOREIGN KEY (category_id) REFERENCES categories (category_id) ON DELETE CASCADE,
    CONSTRAINT uq_product_category UNIQUE (product_id, category_id)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    employee_id BIGINT NULL,
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    shipping_address TEXT,
    total_amount NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    payment_method VARCHAR(50),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE RESTRICT,
    CONSTRAINT fk_orders_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id) ON DELETE RESTRICT
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    discount_percentage NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_oi_order FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE,
    CONSTRAINT fk_oi_product FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE RESTRICT
);

CREATE TABLE audit_logs (
    audit_log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(150),
    change_timestamp TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_data TEXT,
    new_data TEXT
);

-- ============================================================
-- SECTION 5: ALTER TABLE STATEMENTS (AUTOCOMMIT, NO CHECK CONSTRAINTS ON EXISTING COLUMNS)
-- ============================================================

ALTER TABLE customers ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE employees ADD COLUMN IF NOT EXISTS employee_photo_url VARCHAR(500);
ALTER TABLE products ADD COLUMN IF NOT EXISTS warehouse_location VARCHAR(150);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS tracking_number VARCHAR(100);

-- ============================================================
-- SECTION 6: REVOKE DEFAULT PUBLIC PRIVILEGES
-- ============================================================

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL PRIVILEGES ON SCHEMA public FROM PUBLIC;

-- ============================================================
-- SECTION 7: GRANT SCHEMA-LEVEL PRIVILEGES TO ROLES
-- ============================================================

GRANT USAGE ON SCHEMA public TO app_readonly_role;
GRANT USAGE ON SCHEMA public TO app_readwrite_role;
GRANT USAGE, CREATE ON SCHEMA public TO app_admin_role;

-- ============================================================
-- SECTION 8: GRANT TABLE-LEVEL PRIVILEGES - READONLY ROLE
-- ============================================================

GRANT SELECT ON customers TO app_readonly_role;
GRANT SELECT ON employees TO app_readonly_role;
GRANT SELECT ON departments TO app_readonly_role;
GRANT SELECT ON employee_departments TO app_readonly_role;
GRANT SELECT ON categories TO app_readonly_role;
GRANT SELECT ON products TO app_readonly_role;
GRANT SELECT ON product_categories TO app_readonly_role;
GRANT SELECT ON orders TO app_readonly_role;
GRANT SELECT ON order_items TO app_readonly_role;
GRANT SELECT ON audit_logs TO app_readonly_role;

-- ============================================================
-- SECTION 9: GRANT TABLE-LEVEL PRIVILEGES - READWRITE ROLE
-- ============================================================

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_departments TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_categories TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_readwrite_role;
GRANT SELECT, INSERT ON audit_logs TO app_readwrite_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_role;

-- ============================================================
-- SECTION 10: GRANT TABLE-LEVEL PRIVILEGES - ADMIN ROLE (FULL CONTROL)
-- ============================================================

GRANT ALL PRIVILEGES ON customers TO app_admin_role;
GRANT ALL PRIVILEGES ON employees TO app_admin_role;
GRANT ALL PRIVILEGES ON departments TO app_admin_role;
GRANT ALL PRIVILEGES ON employee_departments TO app_admin_role;
GRANT ALL PRIVILEGES ON categories TO app_admin_role;
GRANT ALL PRIVILEGES ON products TO app_admin_role;
GRANT ALL PRIVILEGES ON product_categories TO app_admin_role;
GRANT ALL PRIVILEGES ON orders TO app_admin_role;
GRANT ALL PRIVILEGES ON order_items TO app_admin_role;
GRANT ALL PRIVILEGES ON audit_logs TO app_admin_role;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;

-- ============================================================
-- SECTION 11: GRANT SPECIFIC PRIVILEGE TO REPORTING USER
-- ============================================================

GRANT SELECT ON orders TO app_reporting_user;
GRANT SELECT ON order_items TO app_reporting_user;
GRANT SELECT ON customers TO app_reporting_user;
GRANT SELECT ON products TO app_reporting_user;

-- ============================================================
-- SECTION 12: CREATE SUPPORTING INDEXES FOR PERFORMANCE
-- ============================================================

CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_orders_employee_id ON orders (employee_id);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_products_sku ON products (sku);
CREATE INDEX idx_customers_email ON customers (email);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs (table_name);
CREATE INDEX idx_audit_logs_change_timestamp ON audit_logs (change_timestamp);