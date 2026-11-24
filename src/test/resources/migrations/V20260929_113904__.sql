DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS accounts;

DROP USER IF EXISTS app_read_user;
DROP USER IF EXISTS app_write_user;
DROP USER IF EXISTS app_reporting_user;

CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE accounts (
    account_id UUID PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    last_login_at TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0 NOT NULL,
    lockout_until TIMESTAMP WITH TIME ZONE,
    metadata JSONB
);

CREATE TABLE user_profiles (
    profile_id UUID PRIMARY KEY,
    account_id UUID NOT NULL REFERENCES accounts(account_id) ON DELETE CASCADE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    date_of_birth DATE,
    phone_number VARCHAR(50),
    avatar_url VARCHAR(512),
    bio TEXT,
    preferred_language VARCHAR(10) DEFAULT 'en' NOT NULL,
    theme VARCHAR(20) DEFAULT 'light' NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE categories (
    category_id UUID PRIMARY KEY,
    parent_category_id UUID REFERENCES categories(category_id) ON DELETE CASCADE,
    name VARCHAR(150) NOT NULL,
    slug VARCHAR(150) UNIQUE NOT NULL,
    description TEXT,
    is_visible BOOLEAN DEFAULT TRUE NOT NULL,
    display_order INTEGER DEFAULT 0 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY,
    category_id UUID REFERENCES categories(category_id) ON DELETE CASCADE,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    cost_price NUMERIC(12, 2),
    quantity_in_stock INTEGER DEFAULT 0 NOT NULL,
    low_stock_threshold INTEGER DEFAULT 10 NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    weight_kg NUMERIC(8, 3),
    dimensions_json JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY,
    account_id UUID REFERENCES accounts(account_id) ON DELETE CASCADE,
    stripe_customer_id VARCHAR(150),
    shipping_address_line1 VARCHAR(255),
    shipping_address_line2 VARCHAR(255),
    shipping_city VARCHAR(100),
    shipping_state VARCHAR(100),
    shipping_postal_code VARCHAR(20),
    shipping_country VARCHAR(100),
    billing_address_line1 VARCHAR(255),
    billing_address_line2 VARCHAR(255),
    billing_city VARCHAR(100),
    billing_state VARCHAR(100),
    billing_postal_code VARCHAR(20),
    billing_country VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY,
    customer_id UUID NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_number VARCHAR(100) UNIQUE NOT NULL,
    status VARCHAR(50) DEFAULT 'pending' NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    shipping_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    promo_code VARCHAR(50),
    shipping_method VARCHAR(100),
    tracking_number VARCHAR(150),
    payment_intent_id VARCHAR(150),
    payment_status VARCHAR(50) DEFAULT 'unpaid' NOT NULL,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY,
    order_id UUID NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id UUID NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY,
    actor_id UUID REFERENCES accounts(account_id) ON DELETE CASCADE,
    action VARCHAR(100) NOT NULL,
    entity_type VARCHAR(100) NOT NULL,
    entity_id UUID,
    old_values JSONB,
    new_values JSONB,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

INSERT INTO accounts (account_id, username, email, password_hash, is_active, metadata) VALUES
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'johndoe', 'john.doe@example.com', '$2b$12$6K0nO/vX.0jIqXUUXzO6e.7vXmR9zT9XvXvXvXvXvXvXvXvXvXvXv', TRUE, '{"role": "admin", "department": "IT"}'),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 'janedoe', 'jane.doe@example.com', '$2b$12$6K0nO/vX.0jIqXUUXzO6e.7vXmR9zT9XvXvXvXvXvXvXvXvXvXvXv', TRUE, '{"role": "manager", "department": "Sales"}'),
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a33', 'customersupport', 'support@example.com', '$2b$12$6K0nO/vX.0jIqXUUXzO6e.7vXmR9zT9XvXvXvXvXvXvXvXvXvXvXv', TRUE, '{"role": "support", "tier": 2}');

INSERT INTO user_profiles (profile_id, account_id, first_name, last_name, date_of_birth, phone_number, avatar_url, bio, preferred_language, theme) VALUES
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380a44', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'John', 'Doe', '1985-06-15', '+15551234567', 'https://example.com/avatars/johndoe.png', 'Software Engineer and DB administrator.', 'en', 'dark'),
('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a55', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 'Jane', 'Doe', '1990-11-23', '+15557654321', 'https://example.com/avatars/janedoe.png', 'Marketing manager with 10 years of experience.', 'en', 'light');

INSERT INTO categories (category_id, parent_category_id, name, slug, description, is_visible, display_order) VALUES
('f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a66', NULL, 'Electronics', 'electronics', 'Electronic devices and accessories', TRUE, 1),
('a1eebc99-9c0b-4ef8-bb6d-6bb9bd380a77', 'f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a66', 'Smartphones', 'smartphones', 'Mobile phones and smart devices', TRUE, 1),
('b2eebc99-9c0b-4ef8-bb6d-6bb9bd380a88', 'f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a66', 'Laptops', 'laptops', 'Notebooks and portable computers', TRUE, 2);

INSERT INTO products (product_id, category_id, sku, name, description, price, compare_at_price, cost_price, quantity_in_stock, low_stock_threshold, is_active, weight_kg, dimensions_json) VALUES
('c3eebc99-9c0b-4ef8-bb6d-6bb9bd380a99', 'a1eebc99-9c0b-4ef8-bb6d-6bb9bd380a77', 'IPHONE-15-PRO', 'iPhone 15 Pro', 'Apple flagship smartphone with 128GB storage', 999.99, 1099.99, 450.00, 50, 5, TRUE, 0.187, '{"width": 70.6, "height": 146.6, "depth": 8.25}'),
('d4eebc99-9c0b-4ef8-bb6d-6bb9bd380b11', 'b2eebc99-9c0b-4ef8-bb6d-6bb9bd380a88', 'MACBOOK-AIR-M3', 'MacBook Air M3', '13-inch lightweight laptop with M3 chip', 1099.00, 1199.00, 600.00, 30, 3, TRUE, 1.240, '{"width": 304.1, "height": 215.0, "depth": 11.3}');

INSERT INTO customers (customer_id, account_id, stripe_customer_id, shipping_address_line1, shipping_city, shipping_state, shipping_postal_code, shipping_country, billing_address_line1, billing_city, billing_state, billing_postal_code, billing_country) VALUES
('e5eebc99-9c0b-4ef8-bb6d-6bb9bd380b22', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'cus_H1abc2def3ghi', '123 Tech Lane', 'San Francisco', 'CA', '94107', 'USA', '123 Tech Lane', 'San Francisco', 'CA', '94107', 'USA');

INSERT INTO orders (order_id, customer_id, order_number, status, total_amount, tax_amount, shipping_amount, discount_amount, payment_status) VALUES
('f6eebc99-9c0b-4ef8-bb6d-6bb9bd380b33', 'e5eebc99-9c0b-4ef8-bb6d-6bb9bd380b22', 'ORD-2023-1001', 'completed', 2118.98, 119.00, 0.00, 0.00, 'paid');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, discount_amount, tax_amount, total_amount) VALUES
('a7eebc99-9c0b-4ef8-bb6d-6bb9bd380b44', 'f6eebc99-9c0b-4ef8-bb6d-6bb9bd380b33', 'c3eebc99-9c0b-4ef8-bb6d-6bb9bd380a99', 1, 999.99, 0.00, 60.00, 1059.99),
('b8eebc99-9c0b-4ef8-bb6d-6bb9bd380b55', 'f6eebc99-9c0b-4ef8-bb6d-6bb9bd380b33', 'd4eebc99-9c0b-4ef8-bb6d-6bb9bd380b11', 1, 1099.00, 0.00, 59.00, 1158.00);

GRANT SELECT ON accounts TO app_read_user;
GRANT SELECT ON user_profiles TO app_read_user;
GRANT SELECT ON categories TO app_read_user;
GRANT SELECT ON products TO app_read_user;
GRANT SELECT ON customers TO app_read_user;
GRANT SELECT ON orders TO app_read_user;
GRANT SELECT ON order_items TO app_read_user;
GRANT SELECT ON audit_logs TO app_read_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON accounts TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_write_user;
GRANT SELECT, INSERT ON audit_logs TO app_write_user;

GRANT SELECT ON categories TO app_reporting_user;
GRANT SELECT ON products TO app_reporting_user;
GRANT SELECT ON orders TO app_reporting_user;
GRANT SELECT ON order_items TO app_reporting_user;