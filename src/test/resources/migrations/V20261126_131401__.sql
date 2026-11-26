DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS employee_profiles;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    total_lifetime_value NUMERIC(15, 2) DEFAULT 0.00,
    preferred_language VARCHAR(5) DEFAULT 'en'
);
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INTEGER REFERENCES categories(category_id)
);
CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    category_id INTEGER REFERENCES categories(category_id),
    unit_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(255) NOT NULL,
    contact_email VARCHAR(255),
    region VARCHAR(100)
);
CREATE TABLE warehouse (
    warehouse_id SERIAL PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    capacity INTEGER
);
CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    warehouse_id INTEGER REFERENCES warehouse(warehouse_id),
    quantity INTEGER NOT NULL,
    last_restock_date DATE
);
CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'pending',
    total_amount NUMERIC(15, 2) NOT NULL,
    shipping_address TEXT
);
CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price_at_purchase NUMERIC(12, 2) NOT NULL
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    user_name VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE employee_profiles (
    employee_id SERIAL PRIMARY KEY,
    full_name VARCHAR(255),
    department VARCHAR(100),
    hire_date DATE,
    salary NUMERIC(15, 2)
);
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user;
ALTER TABLE customers ADD COLUMN IF NOT EXISTS middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN IF NOT EXISTS birth_date DATE;
ALTER TABLE products ADD COLUMN IF NOT EXISTS weight_kg NUMERIC(8, 3);
ALTER TABLE products ADD COLUMN IF NOT EXISTS is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS discount_applied NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE orders ADD COLUMN IF NOT EXISTS tracking_number VARCHAR(100);
ALTER TABLE warehouse ADD COLUMN IF NOT EXISTS contact_person VARCHAR(255);
ALTER TABLE warehouse ADD COLUMN IF NOT EXISTS floor_space_sqft INTEGER;
ALTER TABLE suppliers ADD COLUMN IF NOT EXISTS website_url VARCHAR(255);
ALTER TABLE suppliers ADD COLUMN IF NOT EXISTS credit_limit NUMERIC(15, 2);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS client_ip VARCHAR(45);
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS session_id UUID;
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS manager_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN IF NOT EXISTS performance_rating INTEGER;
ALTER TABLE categories ADD COLUMN IF NOT EXISTS slug VARCHAR(100);
ALTER TABLE categories ADD COLUMN IF NOT EXISTS display_order INTEGER;
ALTER TABLE inventory ADD COLUMN IF NOT EXISTS aisle_number VARCHAR(10);
ALTER TABLE inventory ADD COLUMN IF NOT EXISTS shelf_number VARCHAR(10);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS tax_amount NUMERIC(10, 2);
ALTER TABLE order_items ADD COLUMN IF NOT EXISTS discount_amount NUMERIC(10, 2);
ALTER TABLE customers ALTER COLUMN preferred_language SET DEFAULT 'en';
ALTER TABLE products ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE orders ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE employee_profiles ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE audit_logs ALTER COLUMN timestamp SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE warehouse ALTER COLUMN capacity SET DEFAULT 0;
ALTER TABLE suppliers ALTER COLUMN credit_limit SET DEFAULT 0;
ALTER TABLE inventory ALTER COLUMN quantity SET DEFAULT 0;
ALTER TABLE order_items ALTER COLUMN unit_price_at_purchase SET DEFAULT 0.00;
ALTER TABLE categories ALTER COLUMN display_order SET DEFAULT 0;
CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_inventory_product ON inventory(product_id);
CREATE INDEX idx_categories_parent ON categories(parent_category_id);
CREATE INDEX idx_audit_logs_action ON audit_logs(action_type);
CREATE INDEX idx_employee_department ON employee_profiles(department);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_date ON orders(order_date);