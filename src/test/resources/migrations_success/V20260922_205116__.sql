-- ============================================================================
-- Complex Migration Script: Multi-Table Schema with Users and Permissions
-- PostgreSQL 16 Compatible
-- ============================================================================

-- ============================================================================
-- SECTION 1: DROP EXISTING OBJECTS (in reverse dependency order)
-- ============================================================================

DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS product_reviews CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customer_addresses CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employee_departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;

-- ============================================================================
-- SECTION 2: DROP EXISTING ROLES (if they exist)
-- ============================================================================

DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS app_readwrite_role;
DROP ROLE IF EXISTS app_reporting_user;
DROP ROLE IF EXISTS app_service_user;

-- ============================================================================
-- SECTION 3: CREATE ROLES AND USERS
-- ============================================================================

CREATE ROLE app_admin_role
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    CREATEDB
    NOSUPERUSER;

CREATE ROLE app_readonly_role
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB;

CREATE ROLE app_readwrite_role
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB;

CREATE ROLE app_reporting_user
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    CONNECTION LIMIT 5;

CREATE ROLE app_service_user
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB;

-- ============================================================================
-- SECTION 4: CREATE CORE TABLES
-- ============================================================================

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    budget NUMERIC(15,2),
    location VARCHAR(150),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL,
    salary NUMERIC(12,2),
    department_id INTEGER REFERENCES departments(department_id),
    manager_id INTEGER,
    job_title VARCHAR(100),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_departments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE CASCADE,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    role_in_department VARCHAR(100),
    is_primary BOOLEAN DEFAULT FALSE
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(80) NOT NULL,
    last_name VARCHAR(80) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    date_of_birth DATE,
    registration_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE customer_addresses (
    address_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    street_address VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100) NOT NULL,
    is_default BOOLEAN DEFAULT FALSE,
    address_type VARCHAR(50) DEFAULT 'shipping'
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER REFERENCES categories(category_id),
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(200) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    unit_price NUMERIC(10,2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    supplier_name VARCHAR(150),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE product_reviews (
    review_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    rating INTEGER NOT NULL,
    review_text TEXT,
    review_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_verified_purchase BOOLEAN DEFAULT FALSE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) NOT NULL DEFAULT 'pending',
    total_amount NUMERIC(12,2) NOT NULL DEFAULT 0,
    shipping_address_id INTEGER REFERENCES customer_addresses(address_id),
    handled_by_employee_id INTEGER REFERENCES employees(employee_id),
    payment_method VARCHAR(50),
    notes TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(10,2) NOT NULL,
    discount_percentage NUMERIC(5,2) DEFAULT 0,
    line_total NUMERIC(12,2) NOT NULL
);

CREATE TABLE audit_logs (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    change_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT
);

-- ============================================================================
-- SECTION 5: CREATE ADDITIONAL INDEXES FOR PERFORMANCE
-- ============================================================================

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_products_category_id ON products(category_id);
CREATE INDEX idx_customer_addresses_customer_id ON customer_addresses(customer_id);
CREATE INDEX idx_product_reviews_product_id ON product_reviews(product_id);

-- ============================================================================
-- SECTION 6: GRANT SCHEMA-LEVEL PERMISSIONS
-- ============================================================================

GRANT USAGE ON SCHEMA public TO app_admin_role;
GRANT USAGE ON SCHEMA public TO app_readonly_role;
GRANT USAGE ON SCHEMA public TO app_readwrite_role;
GRANT USAGE ON SCHEMA public TO app_reporting_user;
GRANT USAGE ON SCHEMA public TO app_service_user;

GRANT CREATE ON SCHEMA public TO app_admin_role;

-- ============================================================================
-- SECTION 7: GRANT TABLE-LEVEL PERMISSIONS - ADMIN ROLE (FULL ACCESS)
-- ============================================================================

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;

-- ============================================================================
-- SECTION 8: GRANT TABLE-LEVEL PERMISSIONS - READONLY ROLE
-- ============================================================================

GRANT SELECT ON departments TO app_readonly_role;
GRANT SELECT ON employees TO app_readonly_role;
GRANT SELECT ON employee_departments TO app_readonly_role;
GRANT SELECT ON customers TO app_readonly_role;
GRANT SELECT ON customer_addresses TO app_readonly_role;
GRANT SELECT ON categories TO app_readonly_role;
GRANT SELECT ON products TO app_readonly_role;
GRANT SELECT ON product_reviews TO app_readonly_role;
GRANT SELECT ON orders TO app_readonly_role;
GRANT SELECT ON order_items TO app_readonly_role;
GRANT SELECT ON audit_logs TO app_readonly_role;

-- ============================================================================
-- SECTION 9: GRANT TABLE-LEVEL PERMISSIONS - READWRITE ROLE
-- ============================================================================

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_departments TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_addresses TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_reviews TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_readwrite_role;
GRANT INSERT ON audit_logs TO app_readwrite_role;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_role;

-- ============================================================================
-- SECTION 10: GRANT TABLE-LEVEL PERMISSIONS - REPORTING USER (LIMITED SELECT)
-- ============================================================================

GRANT SELECT ON customers TO app_reporting_user;
GRANT SELECT ON orders TO app_reporting_user;
GRANT SELECT ON order_items TO app_reporting_user;
GRANT SELECT ON products TO app_reporting_user;
GRANT SELECT ON categories TO app_reporting_user;

-- ============================================================================
-- SECTION 11: GRANT TABLE-LEVEL PERMISSIONS - SERVICE USER (SPECIFIC TABLES)
-- ============================================================================

GRANT SELECT, INSERT, UPDATE ON orders TO app_service_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_service_user;
GRANT SELECT ON products TO app_service_user;
GRANT SELECT ON customers TO app_service_user;
GRANT INSERT ON audit_logs TO app_service_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_service_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_service_user;

-- ============================================================================
-- SECTION 12: REVOKE UNNECESSARY DEFAULT PERMISSIONS
-- ============================================================================

REVOKE ALL ON audit_logs FROM app_readonly_role;
GRANT SELECT ON audit_logs TO app_readonly_role;

REVOKE DELETE ON orders FROM app_service_user;
REVOKE DELETE ON order_items FROM app_service_user;