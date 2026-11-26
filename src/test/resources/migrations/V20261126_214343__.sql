DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_sessions;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS product_tags;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS inventory_locations;
DROP TABLE IF EXISTS supplier_contacts;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS payment_methods;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    first_name TEXT,
    last_name TEXT,
    bio TEXT,
    date_of_birth DATE,
    address_line1 TEXT,
    city TEXT,
    postal_code TEXT
);

CREATE TABLE user_sessions (
    session_id TEXT PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    login_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address TEXT,
    user_agent TEXT
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    parent_id INTEGER REFERENCES categories(category_id),
    slug TEXT NOT NULL UNIQUE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    sku TEXT UNIQUE NOT NULL,
    price DECIMAL(12, 2) NOT NULL,
    stock_count INTEGER DEFAULT 0,
    category_id INTEGER REFERENCES categories(category_id),
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_tags (
    tag_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    tag_name TEXT NOT NULL
);

CREATE TABLE inventory_locations (
    location_id SERIAL PRIMARY KEY,
    warehouse_name TEXT NOT NULL,
    shelf_code TEXT,
    aisle_number INTEGER,
    is_climate_controlled BOOLEAN DEFAULT FALSE
);

CREATE TABLE supplier_contacts (
    supplier_id SERIAL PRIMARY KEY,
    company_name TEXT NOT NULL,
    contact_email TEXT,
    phone_number TEXT,
    website_url TEXT
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(12, 2) NOT NULL,
    status TEXT NOT NULL
);

CREATE TABLE order_items (
    item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    price_at_purchase DECIMAL(12, 2) NOT NULL
);

CREATE TABLE payment_methods (
    payment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    card_type TEXT,
    last_four_digits TEXT,
    expiry_date TEXT,
    is_default BOOLEAN DEFAULT FALSE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name TEXT,
    action_type TEXT,
    executed_by TEXT,
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON users, user_profiles, user_sessions, orders, order_items, payment_methods TO app_user;
GRANT SELECT ON products, categories, inventory_locations TO app_user;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE products ADD COLUMN discount_price DECIMAL(12, 2);
ALTER TABLE orders ADD COLUMN shipping_address TEXT;
ALTER TABLE user_profiles ADD COLUMN preferred_language TEXT;
ALTER TABLE categories ADD COLUMN display_order INTEGER;
ALTER TABLE inventory_locations ADD COLUMN floor_level INTEGER;
ALTER TABLE supplier_contacts ADD COLUMN notes TEXT;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE user_sessions ADD COLUMN is_persistent BOOLEAN;
ALTER TABLE order_items ADD COLUMN tax_amount DECIMAL(10, 2);

INSERT INTO categories (name, slug) VALUES ('Electronics', 'electronics'), ('Books', 'books'), ('Home Decor', 'home-decor');
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com'), ('test_user', 'user@example.com');
INSERT INTO products (name, sku, price, category_id) VALUES ('Laptop', 'LAP-001', 999.99, 1), ('Coffee Table', 'TAB-001', 150.00, 3);
INSERT INTO inventory_locations (warehouse_name, aisle_number) VALUES ('Main Warehouse', 1), ('Secondary Hub', 5);
INSERT INTO supplier_contacts (company_name) VALUES ('Tech Corp'), ('Furniture Inc');
INSERT INTO orders (user_id, total_amount, status) VALUES (2, 1149.99, 'PENDING');
INSERT INTO payment_methods (user_id, card_type) VALUES (2, 'VISA');
INSERT INTO audit_logs (table_name, action_type, severity_level) VALUES ('products', 'INSERT', 1);
INSERT INTO user_profiles (user_id, first_name) VALUES (1, 'SysAdmin');