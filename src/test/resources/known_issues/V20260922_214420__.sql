-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates Users, Roles, Tables, Constraints, and Permissions
-- Compatible with PostgreSQL 16
-- ============================================================

-- ============================================================
-- SECTION 1: DROP EXISTING USERS/ROLES (IF EXISTS) AND RECREATE
-- ============================================================

DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_readonly_user;
DROP ROLE IF EXISTS app_readwrite_user;
DROP ROLE IF EXISTS app_reporting_user;

CREATE ROLE app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER CREATEDB CREATEROLE;
CREATE ROLE app_readonly_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readwrite_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- ============================================================
-- SECTION 2: DROP EXISTING TABLES (IF EXISTS) IN CORRECT ORDER
-- ============================================================

DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS product_categories CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS customer_addresses CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;

-- ============================================================
-- SECTION 3: CREATE TABLE STRUCTURES
-- ============================================================

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    department_description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    department_id INTEGER REFERENCES departments(department_id) ON DELETE CASCADE,
    manager_id INTEGER REFERENCES employees(employee_id),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    date_of_birth DATE,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    account_balance NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    is_verified BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_addresses (
    address_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    address_line_one VARCHAR(255) NOT NULL,
    address_line_two VARCHAR(255),
    city_name VARCHAR(100) NOT NULL,
    state_or_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country_name VARCHAR(100) NOT NULL,
    is_primary_address BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id INTEGER REFERENCES product_categories(category_id),
    category_description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    product_sku VARCHAR(50) NOT NULL UNIQUE,
    category_id INTEGER REFERENCES product_categories(category_id),
    unit_price NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    employee_id INTEGER REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    shipping_address_id INTEGER REFERENCES customer_addresses(address_id),
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity_ordered INTEGER NOT NULL DEFAULT 1,
    unit_price_at_order NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14, 2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER,
    changed_by VARCHAR(150),
    change_description TEXT,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- SECTION 4: CREATE INDEXES FOR PERFORMANCE
-- ============================================================

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_customer_addresses_customer_id ON customer_addresses(customer_id);
CREATE INDEX idx_products_category_id ON products(category_id);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_orders_employee_id ON orders(employee_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_changed_at ON audit_logs(changed_at);

-- ============================================================
-- SECTION 5: ALTER TABLE STATEMENTS (AUTOCOMMIT, NON-VIEW)
-- ============================================================

ALTER TABLE employees ADD COLUMN IF NOT EXISTS employee_notes TEXT;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS supplier_reference VARCHAR(100);
ALTER TABLE orders ADD COLUMN IF NOT EXISTS internal_notes TEXT;

-- ============================================================
-- SECTION 6: REVOKE ALL EXISTING PERMISSIONS FOR CLEAN STATE
-- ============================================================

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_readwrite_user;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM app_reporting_user;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM app_readwrite_user;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM app_reporting_user;

-- ============================================================
-- SECTION 7: GRANT SCHEMA USAGE PERMISSIONS
-- ============================================================

GRANT USAGE ON SCHEMA public TO app_readonly_user;
GRANT USAGE ON SCHEMA public TO app_readwrite_user;
GRANT USAGE ON SCHEMA public TO app_reporting_user;
GRANT CREATE ON SCHEMA public TO app_admin_user;

-- ============================================================
-- SECTION 8: GRANT TABLE-LEVEL PERMISSIONS - READONLY USER
-- ============================================================

GRANT SELECT ON departments TO app_readonly_user;
GRANT SELECT ON employees TO app_readonly_user;
GRANT SELECT ON customers TO app_readonly_user;
GRANT SELECT ON customer_addresses TO app_readonly_user;
GRANT SELECT ON product_categories TO app_readonly_user;
GRANT SELECT ON products TO app_readonly_user;
GRANT SELECT ON orders TO app_readonly_user;
GRANT SELECT ON order_items TO app_readonly_user;
GRANT SELECT ON audit_logs TO app_readonly_user;

-- ============================================================
-- SECTION 9: GRANT TABLE-LEVEL PERMISSIONS - READWRITE USER
-- ============================================================

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_categories TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_readwrite_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_readwrite_user;
GRANT SELECT, INSERT ON audit_logs TO app_readwrite_user;

-- ============================================================
-- SECTION 10: GRANT TABLE-LEVEL PERMISSIONS - REPORTING USER
-- ============================================================

GRANT SELECT ON orders TO app_reporting_user;
GRANT SELECT ON order_items TO app_reporting_user;
GRANT SELECT ON products TO app_reporting_user;
GRANT SELECT ON customers TO app_reporting_user;
GRANT SELECT ON product_categories TO app_reporting_user;

-- ============================================================
-- SECTION 11: GRANT SEQUENCE PERMISSIONS FOR SERIAL COLUMNS
-- ============================================================

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_user;
GRANT USAGE, SELECT ON departments_department_id_seq TO app_readwrite_user;
GRANT USAGE, SELECT ON employees_employee_id_seq TO app_readwrite_user;
GRANT USAGE, SELECT ON customers_customer_id_seq TO app_readwrite_user;
GRANT USAGE, SELECT ON orders_order_id_seq TO app_readwrite_user;
GRANT USAGE, SELECT ON order_items_order_item_id_seq TO app_readwrite_user;
GRANT USAGE, SELECT ON audit_logs_audit_id_seq TO app_readwrite_user;

-- ============================================================
-- SECTION 12: INSERT INITIAL SEED DATA FOR DEPARTMENTS
-- ============================================================

INSERT INTO departments (department_name, department_code, department_description, is_active)
VALUES
    ('Human Resources', 'HR001', 'Handles employee relations, recruitment and benefits administration', TRUE),
    ('Information Technology', 'IT001', 'Manages all technology infrastructure and software development', TRUE),
    ('Sales and Marketing', 'SM001', 'Responsible for revenue generation and brand promotion', TRUE),
    ('Finance and Accounting', 'FA001', 'Oversees financial planning, reporting and compliance', TRUE),
    ('Customer Support', 'CS001', 'Provides post sales assistance and customer satisfaction', TRUE);

-- ============================================================
-- SECTION 13: INSERT INITIAL SEED DATA FOR PRODUCT CATEGORIES
-- ============================================================

INSERT INTO product_categories (category_name, category_description, display_order)
VALUES
    ('Electronics', 'Consumer electronic devices and accessories', 1),
    ('Home and Garden', 'Products for household and outdoor living', 2),
    ('Apparel', 'Clothing and fashion accessories for all ages', 3),
    ('Office Supplies', 'Stationery and equipment for office use', 4);

-- ============================================================
-- SECTION 14: FINAL OWNERSHIP ASSIGNMENT FOR ADMIN CONTROL
-- ============================================================

ALTER TABLE departments OWNER TO app_admin_user;
ALTER TABLE employees OWNER TO app_admin_user;
ALTER TABLE customers OWNER TO app_admin_user;
ALTER TABLE customer_addresses OWNER TO app_admin_user;
ALTER TABLE product_categories OWNER TO app_admin_user;
ALTER TABLE products OWNER TO app_admin_user;
ALTER TABLE orders OWNER TO app_admin_user;
ALTER TABLE order_items OWNER TO app_admin_user;
ALTER TABLE audit_logs OWNER TO app_admin_user;