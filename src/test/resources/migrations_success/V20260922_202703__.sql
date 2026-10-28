-- ============================================================
-- COMPLEX MIGRATION SCRIPT
-- Creates schema, tables, users, roles and permissions
-- Compatible with PostgreSQL 16
-- ============================================================

-- ------------------------------------------------------------
-- DROP EXISTING TABLES IF THEY EXIST (in dependency order)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS product_reviews CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS employee_departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_sessions CASCADE;
DROP TABLE IF EXISTS user_profiles CASCADE;
DROP TABLE IF EXISTS users CASCADE;

-- ------------------------------------------------------------
-- TABLE: users
-- ------------------------------------------------------------
CREATE TABLE users (
    user_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    is_verified BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- TABLE: user_profiles
-- ------------------------------------------------------------
CREATE TABLE user_profiles (
    profile_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    bio TEXT,
    avatar_url VARCHAR(500),
    phone_number VARCHAR(50),
    date_of_birth DATE,
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- TABLE: user_sessions
-- ------------------------------------------------------------
CREATE TABLE user_sessions (
    session_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    session_token VARCHAR(500) NOT NULL,
    ip_address VARCHAR(45),
    user_agent TEXT,
    expires_at TIMESTAMP WITHOUT TIME ZONE NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- TABLE: audit_logs
-- ------------------------------------------------------------
CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT REFERENCES users(user_id) ON DELETE CASCADE,
    action_type VARCHAR(100) NOT NULL,
    table_name VARCHAR(100),
    record_id BIGINT,
    old_values TEXT,
    new_values TEXT,
    ip_address VARCHAR(45),
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- TABLE: departments
-- ------------------------------------------------------------
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    budget NUMERIC(15,2) DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- TABLE: employees
-- ------------------------------------------------------------
CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    manager_id BIGINT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);

-- ------------------------------------------------------------
-- TABLE: employee_departments (many-to-many)
-- ------------------------------------------------------------
CREATE TABLE employee_departments (
    employee_department_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE CASCADE,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    role_title VARCHAR(150),
    is_primary BOOLEAN NOT NULL DEFAULT FALSE
);

-- ------------------------------------------------------------
-- TABLE: categories
-- ------------------------------------------------------------
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id INTEGER,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories(category_id)
);

-- ------------------------------------------------------------
-- TABLE: products
-- ------------------------------------------------------------
CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    unit_price NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- TABLE: product_reviews
-- ------------------------------------------------------------
CREATE TABLE product_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES users(user_id) ON DELETE CASCADE,
    rating SMALLINT NOT NULL,
    review_title VARCHAR(255),
    review_text TEXT,
    is_verified_purchase BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- TABLE: orders
-- ------------------------------------------------------------
CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES users(user_id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0.00,
    shipping_address TEXT,
    billing_address TEXT,
    payment_method VARCHAR(100),
    ordered_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipped_at TIMESTAMP WITHOUT TIME ZONE,
    delivered_at TIMESTAMP WITHOUT TIME ZONE
);

-- ------------------------------------------------------------
-- TABLE: order_items
-- ------------------------------------------------------------
CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(10,2) NOT NULL,
    discount_amount NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0.00
);

-- ------------------------------------------------------------
-- INDEXES FOR PERFORMANCE
-- ------------------------------------------------------------
CREATE INDEX idx_user_profiles_user_id ON user_profiles(user_id);
CREATE INDEX idx_user_sessions_user_id ON user_sessions(user_id);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_employee_departments_employee_id ON employee_departments(employee_id);
CREATE INDEX idx_employee_departments_department_id ON employee_departments(department_id);
CREATE INDEX idx_products_category_id ON products(category_id);
CREATE INDEX idx_product_reviews_product_id ON product_reviews(product_id);
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);

-- ------------------------------------------------------------
-- DROP EXISTING ROLES IF THEY EXIST
-- ------------------------------------------------------------
DROP ROLE IF EXISTS app_readonly_role;
DROP ROLE IF EXISTS app_readwrite_role;
DROP ROLE IF EXISTS app_admin_role;
DROP ROLE IF EXISTS app_readonly_user;
DROP ROLE IF EXISTS app_readwrite_user;
DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_audit_user;

-- ------------------------------------------------------------
-- CREATE ROLES (GROUP LEVEL PERMISSIONS)
-- ------------------------------------------------------------
CREATE ROLE app_readonly_role NOLOGIN;
CREATE ROLE app_readwrite_role NOLOGIN;
CREATE ROLE app_admin_role NOLOGIN;

-- ------------------------------------------------------------
-- CREATE USERS AND ASSIGN THEM TO ROLES
-- ------------------------------------------------------------
CREATE ROLE app_readonly_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readwrite_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_audit_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_readonly_role TO app_readonly_user;
GRANT app_readwrite_role TO app_readwrite_user;
GRANT app_admin_role TO app_admin_user;
GRANT app_readonly_role TO app_audit_user;

-- ------------------------------------------------------------
-- GRANT USAGE ON SCHEMA
-- ------------------------------------------------------------
GRANT USAGE ON SCHEMA public TO app_readonly_role;
GRANT USAGE ON SCHEMA public TO app_readwrite_role;
GRANT USAGE ON SCHEMA public TO app_admin_role;

-- ------------------------------------------------------------
-- READ ONLY ROLE PERMISSIONS
-- ------------------------------------------------------------
GRANT SELECT ON users TO app_readonly_role;
GRANT SELECT ON user_profiles TO app_readonly_role;
GRANT SELECT ON user_sessions TO app_readonly_role;
GRANT SELECT ON audit_logs TO app_readonly_role;
GRANT SELECT ON departments TO app_readonly_role;
GRANT SELECT ON employees TO app_readonly_role;
GRANT SELECT ON employee_departments TO app_readonly_role;
GRANT SELECT ON categories TO app_readonly_role;
GRANT SELECT ON products TO app_readonly_role;
GRANT SELECT ON product_reviews TO app_readonly_role;
GRANT SELECT ON orders TO app_readonly_role;
GRANT SELECT ON order_items TO app_readonly_role;

-- ------------------------------------------------------------
-- READ WRITE ROLE PERMISSIONS
-- ------------------------------------------------------------
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_sessions TO app_readwrite_role;
GRANT SELECT, INSERT ON audit_logs TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_departments TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_reviews TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_readwrite_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_readwrite_role;

-- ------------------------------------------------------------
-- USAGE ON SEQUENCES FOR READ WRITE ROLE
-- ------------------------------------------------------------
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_role;

-- ------------------------------------------------------------
-- ADMIN ROLE PERMISSIONS (FULL ACCESS)
-- ------------------------------------------------------------
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_role;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_role;

-- ------------------------------------------------------------
-- REVOKE DEFAULT PUBLIC PRIVILEGES FOR SECURITY HARDENING
-- ------------------------------------------------------------
REVOKE ALL ON users FROM PUBLIC;
REVOKE ALL ON user_profiles FROM PUBLIC;
REVOKE ALL ON user_sessions FROM PUBLIC;
REVOKE ALL ON audit_logs FROM PUBLIC;
REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON employees FROM PUBLIC;
REVOKE ALL ON employee_departments FROM PUBLIC;
REVOKE ALL ON categories FROM PUBLIC;
REVOKE ALL ON products FROM PUBLIC;
REVOKE ALL ON product_reviews FROM PUBLIC;
REVOKE ALL ON orders FROM PUBLIC;
REVOKE ALL ON order_items FROM PUBLIC;