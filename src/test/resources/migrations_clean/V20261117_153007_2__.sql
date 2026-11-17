DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    stock_count INTEGER DEFAULT 0,
    manufacturer VARCHAR(255),
    weight_kg NUMERIC(8, 3),
    dimensions VARCHAR(100),
    is_discontinued BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id INTEGER PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    warehouse_location VARCHAR(100),
    quantity_on_hand INTEGER DEFAULT 0,
    last_restock_date DATE,
    reorder_level INTEGER DEFAULT 10
);

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    account_created TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_verified BOOLEAN DEFAULT FALSE
);

CREATE TABLE orders (
    order_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50),
    total_amount NUMERIC(15, 2),
    shipping_address TEXT,
    billing_address TEXT,
    tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id INTEGER PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(20),
    changed_by VARCHAR(50),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;

INSERT INTO categories (category_id, name, description) VALUES (1, 'Electronics', 'Gadgets and hardware');
INSERT INTO categories (category_id, name, description) VALUES (2, 'Furniture', 'Home and office furnishings');
INSERT INTO products (product_id, category_id, sku, name, price) VALUES (101, 1, 'LAP-001', 'Laptop Pro', 1500.00);
INSERT INTO products (product_id, category_id, sku, name, price) VALUES (102, 1, 'MOU-001', 'Wireless Mouse', 25.50);
INSERT INTO products (product_id, category_id, sku, name, price) VALUES (103, 2, 'DESK-001', 'Standing Desk', 450.00);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE products ADD COLUMN brand VARCHAR(100);
ALTER TABLE orders ADD COLUMN priority_shipping BOOLEAN DEFAULT FALSE;
ALTER TABLE inventory ADD COLUMN rack_number VARCHAR(10);
ALTER TABLE categories ADD COLUMN icon_url VARCHAR(500);
ALTER TABLE order_items ADD COLUMN return_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE products ADD COLUMN warranty_months INTEGER;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE orders ADD COLUMN payment_method VARCHAR(50);
ALTER TABLE products ADD COLUMN release_year INTEGER;
ALTER TABLE categories ADD COLUMN display_order INTEGER;
ALTER TABLE inventory ADD COLUMN batch_number VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE orders ADD COLUMN gift_wrap BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN technical_specs TEXT;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE order_items ADD COLUMN gift_message TEXT;
ALTER TABLE inventory ADD COLUMN min_temp NUMERIC(5, 2);
ALTER TABLE inventory ADD COLUMN max_temp NUMERIC(5, 2);
ALTER TABLE products ADD COLUMN power_consumption_watts INTEGER;
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE orders ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE categories ADD COLUMN parent_category_id INTEGER;
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE products ADD COLUMN color_variant VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE orders ADD COLUMN delivery_instructions TEXT;
ALTER TABLE inventory ADD COLUMN safety_stock_level INTEGER;
ALTER TABLE products ADD COLUMN recycled_material_percentage INTEGER;
ALTER TABLE categories ADD COLUMN slug VARCHAR(255);
ALTER TABLE users ADD COLUMN marketing_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE orders ADD COLUMN promo_code VARCHAR(50);
ALTER TABLE inventory ADD COLUMN supplier_contact_info VARCHAR(255);
ALTER TABLE products ADD COLUMN origin_country VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE orders ADD COLUMN expected_delivery_date DATE;
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN state_province VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE orders ADD COLUMN tax_amount NUMERIC(12, 2);
ALTER TABLE products ADD COLUMN material_type VARCHAR(100);
ALTER TABLE inventory ADD COLUMN storage_zone VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN server_id VARCHAR(50);
ALTER TABLE orders ADD COLUMN is_cancelled BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN is_fragile BOOLEAN DEFAULT FALSE;