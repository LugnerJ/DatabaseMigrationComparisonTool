-- ============================================================================
-- Complex Migration Script for PostgreSQL 16
-- Creates multiple tables, users, and manages permissions
-- ============================================================================

-- ============================================================================
-- SECTION 1: DROP EXISTING OBJECTS (idempotency)
-- ============================================================================

DROP TABLE IF EXISTS order_items CASCADE;
DROP TABLE IF EXISTS orders CASCADE;
DROP TABLE IF EXISTS products CASCADE;
DROP TABLE IF EXISTS categories CASCADE;
DROP TABLE IF EXISTS customers CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS suppliers CASCADE;
DROP TABLE IF EXISTS inventory_transactions CASCADE;

-- ============================================================================
-- SECTION 2: DROP EXISTING ROLES (idempotency)
-- ============================================================================

DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_readonly_user;
DROP ROLE IF EXISTS app_readwrite_user;
DROP ROLE IF EXISTS app_reporting_user;

-- ============================================================================
-- SECTION 3: CREATE ROLES / USERS
-- ============================================================================

CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1' SUPERUSER;
CREATE USER app_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

-- ============================================================================
-- SECTION 4: CREATE TABLES
-- ============================================================================

CREATE TABLE departments (
    department_id BIGINT NOT NULL,
    department_name VARCHAR(150) NOT NULL,
    department_code VARCHAR(20) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_departments PRIMARY KEY (department_id),
    CONSTRAINT uq_departments_code UNIQUE (department_code)
);

CREATE TABLE employees (
    employee_id BIGINT NOT NULL,
    department_id BIGINT,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    manager_id BIGINT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_employees PRIMARY KEY (employee_id),
    CONSTRAINT uq_employees_email UNIQUE (email),
    CONSTRAINT fk_employees_department FOREIGN KEY (department_id) REFERENCES departments (department_id),
    CONSTRAINT fk_employees_manager FOREIGN KEY (manager_id) REFERENCES employees (employee_id)
);

CREATE TABLE categories (
    category_id BIGINT NOT NULL,
    category_name VARCHAR(150) NOT NULL,
    parent_category_id BIGINT,
    description TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_categories PRIMARY KEY (category_id),
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_category_id) REFERENCES categories (category_id)
);

CREATE TABLE suppliers (
    supplier_id BIGINT NOT NULL,
    supplier_name VARCHAR(200) NOT NULL,
    contact_name VARCHAR(150),
    contact_email VARCHAR(255),
    contact_phone VARCHAR(50),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_suppliers PRIMARY KEY (supplier_id)
);

CREATE TABLE products (
    product_id BIGINT NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    category_id BIGINT,
    supplier_id BIGINT,
    sku VARCHAR(100) NOT NULL,
    unit_price NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    units_on_order INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 0,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_products PRIMARY KEY (product_id),
    CONSTRAINT uq_products_sku UNIQUE (sku),
    CONSTRAINT fk_products_category FOREIGN KEY (category_id) REFERENCES categories (category_id),
    CONSTRAINT fk_products_supplier FOREIGN KEY (supplier_id) REFERENCES suppliers (supplier_id)
);

CREATE TABLE customers (
    customer_id BIGINT NOT NULL,
    company_name VARCHAR(200),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone_number VARCHAR(50),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    customer_since DATE NOT NULL DEFAULT CURRENT_DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_customers PRIMARY KEY (customer_id),
    CONSTRAINT uq_customers_email UNIQUE (email)
);

CREATE TABLE orders (
    order_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    employee_id BIGINT,
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    ship_address VARCHAR(255),
    ship_city VARCHAR(100),
    ship_state_province VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100),
    freight NUMERIC(10,2) NOT NULL DEFAULT 0.00,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_orders PRIMARY KEY (order_id),
    CONSTRAINT fk_orders_customer FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT fk_orders_employee FOREIGN KEY (employee_id) REFERENCES employees (employee_id)
);

CREATE TABLE order_items (
    order_item_id BIGINT NOT NULL,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    unit_price NUMERIC(10,2) NOT NULL,
    quantity INTEGER NOT NULL DEFAULT 1,
    discount NUMERIC(5,4) NOT NULL DEFAULT 0.0000,
    line_total NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_order_items PRIMARY KEY (order_item_id),
    CONSTRAINT fk_order_items_order FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT fk_order_items_product FOREIGN KEY (product_id) REFERENCES products (product_id)
);

CREATE TABLE inventory_transactions (
    transaction_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    transaction_type VARCHAR(50) NOT NULL,
    quantity_change INTEGER NOT NULL,
    reference_order_id BIGINT,
    transaction_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    notes TEXT,
    CONSTRAINT pk_inventory_transactions PRIMARY KEY (transaction_id),
    CONSTRAINT fk_inventory_transactions_product FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT fk_inventory_transactions_order FOREIGN KEY (reference_order_id) REFERENCES orders (order_id)
);

CREATE TABLE audit_logs (
    audit_log_id BIGINT NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id BIGINT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(100),
    old_values TEXT,
    new_values TEXT,
    changed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT pk_audit_logs PRIMARY KEY (audit_log_id)
);

-- ============================================================================
-- SECTION 5: ALTER TABLES (AUTOCOMMIT DDL, no check constraints added)
-- ============================================================================

ALTER TABLE employees ADD COLUMN job_title VARCHAR(150);

ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8,3);

ALTER TABLE orders ADD COLUMN internal_notes TEXT;

ALTER TABLE customers ADD COLUMN loyalty_points INTEGER NOT NULL DEFAULT 0;

-- ============================================================================
-- SECTION 6: GRANT / REVOKE PERMISSIONS
-- ============================================================================

REVOKE ALL PRIVILEGES ON departments, employees, categories, suppliers, products, customers, orders, order_items, inventory_transactions, audit_logs FROM app_readonly_user;
REVOKE ALL PRIVILEGES ON departments, employees, categories, suppliers, products, customers, orders, order_items, inventory_transactions, audit_logs FROM app_readwrite_user;
REVOKE ALL PRIVILEGES ON departments, employees, categories, suppliers, products, customers, orders, order_items, inventory_transactions, audit_logs FROM app_reporting_user;

GRANT SELECT ON departments, employees, categories, suppliers, products, customers, orders, order_items, inventory_transactions TO app_readonly_user;

GRANT SELECT ON audit_logs TO app_readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, categories, suppliers, products, customers, orders, order_items, inventory_transactions TO app_readwrite_user;

GRANT INSERT ON audit_logs TO app_readwrite_user;

GRANT SELECT ON products, categories, suppliers, orders, order_items, customers TO app_reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;

GRANT CONNECT ON DATABASE postgres TO app_readonly_user;
GRANT CONNECT ON DATABASE postgres TO app_readwrite_user;
GRANT CONNECT ON DATABASE postgres TO app_reporting_user;
GRANT CONNECT ON DATABASE postgres TO app_admin_user;

GRANT USAGE ON SCHEMA public TO app_readonly_user;
GRANT USAGE ON SCHEMA public TO app_readwrite_user;
GRANT USAGE ON SCHEMA public TO app_reporting_user;
GRANT USAGE ON SCHEMA public TO app_admin_user;