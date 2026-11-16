-- ============================================================
-- COMPLEX MIGRATION: Multi-table schema with users and permissions
-- PostgreSQL 16 Compatible
-- ============================================================

-- ============================================================
-- SECTION 1: DROP EXISTING ENTITIES (idempotent recreation)
-- ============================================================

DROP TABLE IF EXISTS audit_logs CASCADE;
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

-- ============================================================
-- SECTION 2: DROP EXISTING ROLES/USERS IF THEY EXIST
-- ============================================================

DROP ROLE IF EXISTS app_read_only_user;
DROP ROLE IF EXISTS app_read_write_user;
DROP ROLE IF EXISTS app_admin_user;
DROP ROLE IF EXISTS app_reporting_group;
DROP ROLE IF EXISTS app_operations_group;

-- ============================================================
-- SECTION 3: CREATE ROLES / GROUPS
-- ============================================================

CREATE ROLE app_reporting_group NOLOGIN;
CREATE ROLE app_operations_group NOLOGIN;

-- ============================================================
-- SECTION 4: CREATE USERS WITH SECURE PASSWORD
-- ============================================================

CREATE ROLE app_read_only_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    CONNECTION LIMIT 20;

CREATE ROLE app_read_write_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    CONNECTION LIMIT 50;

CREATE ROLE app_admin_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    CONNECTION LIMIT 10;

GRANT app_reporting_group TO app_read_only_user;
GRANT app_operations_group TO app_read_write_user;
GRANT app_operations_group TO app_admin_user;
GRANT app_reporting_group TO app_admin_user;

-- ============================================================
-- SECTION 5: CREATE CORE TABLES - ORGANIZATIONAL STRUCTURE
-- ============================================================

CREATE TABLE departments (
    department_id BIGSERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL UNIQUE,
    department_code VARCHAR(20) NOT NULL UNIQUE,
    description TEXT,
    budget_allocation NUMERIC(15,2) DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id BIGSERIAL PRIMARY KEY,
    department_id BIGINT REFERENCES departments(department_id) ON DELETE RESTRICT,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    salary NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    manager_id BIGINT REFERENCES employees(employee_id) ON DELETE RESTRICT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_roles (
    role_id BIGSERIAL PRIMARY KEY,
    employee_id BIGINT NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    role_name VARCHAR(100) NOT NULL,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    expiry_date DATE,
    is_primary_role BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- SECTION 6: CUSTOMER RELATED TABLES
-- ============================================================

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(30),
    date_of_birth DATE,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    is_vip BOOLEAN NOT NULL DEFAULT FALSE,
    registered_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    address_line_1 VARCHAR(255) NOT NULL,
    address_line_2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_default_shipping BOOLEAN NOT NULL DEFAULT FALSE,
    is_default_billing BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- SECTION 7: PRODUCT CATALOG TABLES
-- ============================================================

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    parent_category_id BIGINT REFERENCES categories(category_id) ON DELETE RESTRICT,
    description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    unit_price NUMERIC(12,2) NOT NULL DEFAULT 0.00,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories (
    product_category_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    category_id BIGINT NOT NULL REFERENCES categories(category_id) ON DELETE CASCADE,
    assigned_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_product_category UNIQUE (product_id, category_id)
);

-- ============================================================
-- SECTION 8: ORDER MANAGEMENT TABLES
-- ============================================================

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE RESTRICT,
    employee_id BIGINT REFERENCES employees(employee_id) ON DELETE RESTRICT,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    total_amount NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    shipping_address_id BIGINT REFERENCES customer_addresses(address_id) ON DELETE RESTRICT,
    billing_address_id BIGINT REFERENCES customer_addresses(address_id) ON DELETE RESTRICT,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE RESTRICT,
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price_at_order NUMERIC(12,2) NOT NULL,
    discount_percentage NUMERIC(5,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(15,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- SECTION 9: AUDIT / LOGGING TABLE
-- ============================================================

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id BIGINT NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    changed_by VARCHAR(150),
    change_description TEXT,
    old_value TEXT,
    new_value TEXT,
    logged_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- SECTION 10: INDEXES FOR PERFORMANCE OPTIMIZATION
-- ============================================================

CREATE INDEX idx_employees_department_id ON employees (department_id);
CREATE INDEX idx_employees_manager_id ON employees (manager_id);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_orders_employee_id ON orders (employee_id);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_order_items_product_id ON order_items (product_id);
CREATE INDEX idx_product_categories_product_id ON product_categories (product_id);
CREATE INDEX idx_product_categories_category_id ON product_categories (category_id);
CREATE INDEX idx_customer_addresses_customer_id ON customer_addresses (customer_id);
CREATE INDEX idx_audit_logs_table_record ON audit_logs (table_name, record_id);

-- ============================================================
-- SECTION 11: GRANT SCHEMA USAGE PERMISSIONS
-- ============================================================

GRANT USAGE ON SCHEMA public TO app_read_only_user;
GRANT USAGE ON SCHEMA public TO app_read_write_user;
GRANT USAGE ON SCHEMA public TO app_admin_user;
GRANT USAGE ON SCHEMA public TO app_reporting_group;
GRANT USAGE ON SCHEMA public TO app_operations_group;

-- ============================================================
-- SECTION 12: GRANT TABLE-LEVEL PERMISSIONS - READ ONLY GROUP
-- ============================================================

GRANT SELECT ON departments, employees, employee_roles, customers,
    customer_addresses, categories, products, product_categories,
    orders, order_items, audit_logs
TO app_reporting_group;

-- ============================================================
-- SECTION 13: GRANT TABLE-LEVEL PERMISSIONS - OPERATIONS GROUP
-- ============================================================

GRANT SELECT, INSERT, UPDATE ON departments, employees, employee_roles,
    customers, customer_addresses, categories, products, product_categories,
    orders, order_items
TO app_operations_group;

GRANT SELECT, INSERT ON audit_logs TO app_operations_group;

-- ============================================================
-- SECTION 14: GRANT FULL PERMISSIONS - ADMIN USER
-- ============================================================

GRANT ALL PRIVILEGES ON departments TO app_admin_user;
GRANT ALL PRIVILEGES ON employees TO app_admin_user;
GRANT ALL PRIVILEGES ON employee_roles TO app_admin_user;
GRANT ALL PRIVILEGES ON customers TO app_admin_user;
GRANT ALL PRIVILEGES ON customer_addresses TO app_admin_user;
GRANT ALL PRIVILEGES ON categories TO app_admin_user;
GRANT ALL PRIVILEGES ON products TO app_admin_user;
GRANT ALL PRIVILEGES ON product_categories TO app_admin_user;
GRANT ALL PRIVILEGES ON orders TO app_admin_user;
GRANT ALL PRIVILEGES ON order_items TO app_admin_user;
GRANT ALL PRIVILEGES ON audit_logs TO app_admin_user;

-- ============================================================
-- SECTION 15: GRANT SEQUENCE USAGE PERMISSIONS
-- ============================================================

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_operations_group;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_reporting_group;

-- ============================================================
-- SECTION 16: REVOKE UNSAFE DEFAULT PUBLIC PERMISSIONS
-- ============================================================

REVOKE ALL ON departments, employees, employee_roles, customers,
    customer_addresses, categories, products, product_categories,
    orders, order_items, audit_logs
FROM PUBLIC;

-- ============================================================
-- SECTION 17: ADD ADDITIONAL FOREIGN-KEY BACKED CONSTRAINTS
-- ============================================================

ALTER TABLE orders
    ADD CONSTRAINT fk_orders_shipping_customer_match
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id);

ALTER TABLE employees
    ADD CONSTRAINT uq_employee_email_department UNIQUE (email, department_id);

-- ============================================================
-- SECTION 18: FINAL COMMENTS FOR DOCUMENTATION PURPOSES
-- ============================================================

COMMENT ON TABLE departments IS 'Stores organizational department information including budget allocation.';
COMMENT ON TABLE employees IS 'Stores employee records including hierarchical manager relationships.';
COMMENT ON TABLE customers IS 'Stores customer profile information for order management.';
COMMENT ON TABLE products IS 'Stores product catalog information including pricing and inventory.';
COMMENT ON TABLE orders IS 'Stores customer order headers linked to employees and addresses.';
COMMENT ON TABLE order_items IS 'Stores individual line items associated with each order.';
COMMENT ON TABLE audit_logs IS 'Stores generic audit trail entries for tracked table changes.';