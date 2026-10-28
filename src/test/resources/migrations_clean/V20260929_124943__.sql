DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customer_profiles;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS employees;

DROP SCHEMA IF EXISTS public;
CREATE SCHEMA public;

DROP USER IF EXISTS app_read_only_user;
DROP USER IF EXISTS app_read_write_user;
DROP USER IF EXISTS app_admin_user;

CREATE USER app_read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    category_name VARCHAR(150) NOT NULL,
    category_slug VARCHAR(180) UNIQUE NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC'),
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC'),
    is_active BOOLEAN DEFAULT TRUE,
    display_order INTEGER DEFAULT 0,
    CONSTRAINT chk_display_order CHECK (display_order >= 0),
    CONSTRAINT chk_category_name_len CHECK (char_length(category_name) >= 3)
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    category_id UUID REFERENCES categories(category_id) ON DELETE CASCADE,
    product_sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(14, 4) NOT NULL,
    compare_at_price NUMERIC(14, 4),
    cost_price NUMERIC(14, 4),
    quantity_in_stock INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    is_sellable BOOLEAN DEFAULT TRUE,
    weight_kg NUMERIC(8, 3) DEFAULT 0.000,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC'),
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC'),
    CONSTRAINT chk_unit_price CHECK (unit_price >= 0.0000),
    CONSTRAINT chk_cost_price CHECK (cost_price >= 0.0000),
    CONSTRAINT chk_compare_price CHECK (compare_at_price IS NULL OR compare_at_price >= unit_price),
    CONSTRAINT chk_quantity CHECK (quantity_in_stock >= 0),
    CONSTRAINT chk_reorder_level CHECK (reorder_level >= 0)
);

CREATE TABLE employees (
    employee_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    job_title VARCHAR(100) NOT NULL,
    department_name VARCHAR(100) NOT NULL,
    salary_amount NUMERIC(12, 2) NOT NULL,
    manager_id UUID REFERENCES employees(employee_id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC'),
    CONSTRAINT chk_salary CHECK (salary_amount > 0.00),
    CONSTRAINT chk_email_at CHECK (email LIKE '%@%')
);

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INTEGER DEFAULT 0,
    referred_by_customer_id UUID REFERENCES customers(customer_id),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC'),
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC'),
    CONSTRAINT chk_loyalty CHECK (loyalty_points >= 0),
    CONSTRAINT chk_cust_email CHECK (email LIKE '%@%')
);

CREATE TABLE customer_profiles (
    profile_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id UUID UNIQUE REFERENCES customers(customer_id) ON DELETE CASCADE,
    preferred_shipping_address TEXT,
    preferred_billing_address TEXT,
    preferred_payment_method VARCHAR(50),
    marketing_opt_in BOOLEAN DEFAULT FALSE,
    gender VARCHAR(20),
    occupation VARCHAR(100),
    annual_income NUMERIC(15, 2) DEFAULT 0.00,
    profile_notes TEXT,
    CONSTRAINT chk_income CHECK (annual_income >= 0.00)
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id UUID REFERENCES customers(customer_id),
    employee_id UUID REFERENCES employees(employee_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC'),
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    shipping_status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    shipping_carrier VARCHAR(100),
    tracking_number VARCHAR(100),
    freight_charge NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    subtotal_amount NUMERIC(14, 2) NOT NULL,
    total_discount_amount NUMERIC(14, 2) DEFAULT 0.00,
    final_total_amount NUMERIC(14, 2) NOT NULL,
    shipping_address_street VARCHAR(255) NOT NULL,
    shipping_address_city VARCHAR(100) NOT NULL,
    shipping_address_state VARCHAR(100),
    shipping_address_postal_code VARCHAR(20) NOT NULL,
    shipping_address_country VARCHAR(100) NOT NULL,
    CONSTRAINT chk_subtotal CHECK (subtotal_amount >= 0.00),
    CONSTRAINT chk_final_total CHECK (final_total_amount >= 0.00),
    CONSTRAINT chk_dates CHECK (required_date IS NULL OR required_date >= order_date)
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id UUID REFERENCES products(product_id),
    quantity_ordered INTEGER NOT NULL,
    unit_price NUMERIC(14, 4) NOT NULL,
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00,
    line_item_subtotal NUMERIC(14, 2) NOT NULL,
    line_item_tax NUMERIC(14, 2) DEFAULT 0.00,
    line_item_total NUMERIC(14, 2) NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'Pending',
    CONSTRAINT chk_quantity_ordered CHECK (quantity_ordered > 0),
    CONSTRAINT chk_item_price CHECK (unit_price >= 0.0000),
    CONSTRAINT chk_item_discount CHECK (discount_percentage >= 0.00 AND discount_percentage <= 100.00)
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    table_name VARCHAR(100) NOT NULL,
    action_performed VARCHAR(50) NOT NULL,
    record_id UUID NOT NULL,
    performed_by_user VARCHAR(100) DEFAULT CURRENT_USER,
    action_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT (CURRENT_TIMESTAMP AT TIME ZONE 'UTC'),
    old_values TEXT,
    new_values TEXT,
    client_ip_address VARCHAR(45)
);

CREATE INDEX IF NOT EXISTS idx_categories_slug ON categories(category_slug);
CREATE INDEX IF NOT EXISTS idx_products_sku ON products(product_sku);
CREATE INDEX IF NOT EXISTS idx_products_category ON products(category_id);
CREATE INDEX IF NOT EXISTS idx_products_price ON products(unit_price);
CREATE INDEX IF NOT EXISTS idx_employees_email ON employees(email);
CREATE INDEX IF NOT EXISTS idx_employees_manager ON employees(manager_id);
CREATE INDEX IF NOT EXISTS idx_customers_email ON customers(email);
CREATE INDEX IF NOT EXISTS idx_customers_referred ON customers(referred_by_customer_id);
CREATE INDEX IF NOT EXISTS idx_customer_profiles_customer ON customer_profiles(customer_id);
CREATE INDEX IF NOT EXISTS idx_orders_customer ON orders(customer_id);
CREATE INDEX IF NOT EXISTS idx_orders_employee ON orders(employee_id);
CREATE INDEX IF NOT EXISTS idx_orders_date ON orders(order_date);
CREATE INDEX IF NOT EXISTS idx_order_items_order ON order_items(order_id);
CREATE INDEX IF NOT EXISTS idx_order_items_product ON order_items(product_id);
CREATE INDEX IF NOT EXISTS idx_audit_logs_table_action ON audit_logs(table_name, action_performed);

GRANT USAGE ON SCHEMA public TO app_read_only_user;
GRANT SELECT ON categories TO app_read_only_user;
GRANT SELECT ON products TO app_read_only_user;
GRANT SELECT ON employees TO app_read_only_user;
GRANT SELECT ON customers TO app_read_only_user;
GRANT SELECT ON customer_profiles TO app_read_only_user;
GRANT SELECT ON orders TO app_read_only_user;
GRANT SELECT ON order_items TO app_read_only_user;

GRANT USAGE ON SCHEMA public TO app_read_write_user;
GRANT SELECT, INSERT, UPDATE ON categories TO app_read_write_user;
GRANT SELECT, INSERT, UPDATE ON products TO app_read_write_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_read_write_user;
GRANT SELECT, INSERT, UPDATE ON customers TO app_read_write_user;
GRANT SELECT, INSERT, UPDATE ON customer_profiles TO app_read_write_user;
GRANT SELECT, INSERT, UPDATE ON orders TO app_read_write_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO app_read_write_user;
GRANT SELECT, INSERT ON audit_logs TO app_read_write_user;

GRANT USAGE ON SCHEMA public TO app_admin_user;
GRANT ALL PRIVILEGES ON categories TO app_admin_user;
GRANT ALL PRIVILEGES ON products TO app_admin_user;
GRANT ALL PRIVILEGES ON employees TO app_admin_user;
GRANT ALL PRIVILEGES ON customers TO app_admin_user;
GRANT ALL PRIVILEGES ON customer_profiles TO app_admin_user;
GRANT ALL PRIVILEGES ON orders TO app_admin_user;
GRANT ALL PRIVILEGES ON order_items TO app_admin_user;
GRANT ALL PRIVILEGES ON audit_logs TO app_admin_user;