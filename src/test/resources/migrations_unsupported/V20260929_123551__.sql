DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;

DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_admin;

CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    username VARCHAR(150) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    is_staff BOOLEAN NOT NULL DEFAULT FALSE,
    date_joined TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INT DEFAULT 0,
    lockout_until TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL UNIQUE REFERENCES app_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(50),
    birth_date DATE,
    street_address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    avatar_url VARCHAR(512),
    preferences JSONB DEFAULT '{}'::jsonb
);

CREATE TABLE categories (
    category_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    parent_category_id UUID REFERENCES categories(category_id),
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    is_visible BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    category_id UUID NOT NULL REFERENCES categories(category_id),
    sku VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    cost_price NUMERIC(12, 2),
    weight_kg NUMERIC(8, 3),
    dimensions_cm VARCHAR(50),
    is_digital BOOLEAN DEFAULT FALSE,
    status VARCHAR(50) DEFAULT 'draft',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    name VARCHAR(150) NOT NULL,
    code VARCHAR(50) NOT NULL UNIQUE,
    address VARCHAR(255) NOT NULL,
    city VARCHAR(100) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    warehouse_id UUID NOT NULL REFERENCES warehouses(warehouse_id),
    product_id UUID NOT NULL REFERENCES products(product_id),
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    reorder_point INT NOT NULL DEFAULT 10,
    last_stocked_at TIMESTAMP WITH TIME ZONE,
    UNIQUE (warehouse_id, product_id)
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES app_users(user_id),
    order_number VARCHAR(100) NOT NULL UNIQUE,
    status VARCHAR(50) NOT NULL DEFAULT 'pending',
    shipping_method VARCHAR(100),
    shipping_cost NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_discount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    billing_address JSONB NOT NULL,
    shipping_address JSONB NOT NULL,
    payment_status VARCHAR(50) NOT NULL DEFAULT 'unpaid',
    payment_method VARCHAR(100),
    tracking_number VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL REFERENCES orders(order_id),
    product_id UUID REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL,
    sku_at_sale VARCHAR(100) NOT NULL,
    name_at_sale VARCHAR(255) NOT NULL
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES app_users(user_id),
    action VARCHAR(100) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id UUID,
    old_values JSONB,
    new_values JSONB,
    ip_address VARCHAR(45),
    user_agent VARCHAR(512),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_user_id ON orders(user_id);
CREATE INDEX idx_orders_status ON orders(status);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_inventory_product_id ON inventory(product_id);
CREATE INDEX idx_inventory_warehouse_id ON inventory(warehouse_id);
CREATE INDEX idx_user_profiles_user_id ON user_profiles(user_id);

ALTER TABLE app_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN internal_notes TEXT DEFAULT '';

WITH inserted_users AS (
    INSERT INTO app_users (user_id, username, email, password_hash, is_active, is_staff)
    VALUES
    ('a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 'john_doe', 'john.doe@example.com', 'pbkdf2_sha256$260000$supersecurehash', true, false),
    ('b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e', 'jane_smith', 'jane.smith@example.com', 'pbkdf2_sha256$260000$anothersecurehash', true, false),
    ('c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f', 'admin_user', 'admin@example.com', 'pbkdf2_sha256$260000$adminsecurehash', true, true)
    RETURNING user_id, username
),
inserted_profiles AS (
    INSERT INTO user_profiles (user_id, first_name, last_name, phone_number, birth_date, street_address, city, state, postal_code, country, preferences)
    VALUES
    ('a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', 'John', 'Doe', '+15550100', '1990-05-15', '123 Main St', 'Springfield', 'IL', '62701', 'USA', '{"theme": "dark", "notifications": {"email": true, "sms": false}}'::jsonb),
    ('b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e', 'Jane', 'Smith', '+15550200', '1992-08-22', '456 Oak Ave', 'Metropolis', 'NY', '10001', 'USA', '{"theme": "light", "notifications": {"email": true, "sms": true}}'::jsonb),
    ('c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f', 'System', 'Administrator', '+15550900', '1985-01-01', '789 Server Rd', 'Tech City', 'CA', '94016', 'USA', '{"theme": "system"}'::jsonb)
    RETURNING profile_id
),
inserted_categories AS (
    INSERT INTO categories (category_id, parent_category_id, name, slug, description, is_visible)
    VALUES
    ('11111111-1111-1111-1111-111111111111', NULL, 'Electronics', 'electronics', 'Electronic devices and gadgets', true),
    ('22222222-2222-2222-2222-222222222222', NULL, 'Apparel', 'apparel', 'Clothing and fashion accessories', true),
    ('11111111-1111-1111-1111-111111111112', '11111111-1111-1111-1111-111111111111', 'Smartphones', 'smartphones', 'Mobile phones and smart devices', true),
    ('22222222-2222-2222-2222-222222222223', '22222222-2222-2222-2222-222222222222', 'Footwear', 'footwear', 'Shoes, boots, and sneakers', true)
    RETURNING category_id, name
),
inserted_products AS (
    INSERT INTO products (product_id, category_id, sku, name, slug, description, price, compare_at_price, cost_price, weight_kg, dimensions_cm, is_digital, status)
    VALUES
    ('fa111111-1111-1111-1111-111111111111', '11111111-1111-1111-1111-111111111112', 'ELEC-PHONE-001', 'Quantum Phone X', 'quantum-phone-x', 'The next generation quantum computing phone.', 999.99, 1099.99, 450.00, 0.210, '15.5x7.5x0.8', false, 'published'),
    ('fa111111-1111-1111-1111-111111111112', '11111111-1111-1111-1111-111111111112', 'ELEC-PHONE-002', 'Lite Phone 9', 'lite-phone-9', 'Budget friendly smartphone.', 299.99, NULL, 120.00, 0.180, '14.2x6.9x0.7', false, 'published'),
    ('fa222222-2222-2222-2222-222222222221', '22222222-2222-2222-2222-222222222223', 'APP-SHOE-001', 'Stratus Running Shoes', 'stratus-running-shoes', 'Ultra comfortable running shoes.', 129.99, 149.99, 35.00, 0.650, '30x20x12', false, 'published')
    RETURNING product_id, sku
),
inserted_warehouses AS (
    INSERT INTO warehouses (warehouse_id, name, code, address, city, country, is_active)
    VALUES
    ('d1111111-1111-1111-1111-111111111111', 'East Coast Logistics', 'EC-LOG-01', '100 Distribution Way', 'Newark', 'USA', true),
    ('d2222222-2222-2222-2222-222222222222', 'West Coast Fulfillment', 'WC-FUL-02', '500 Portside Blvd', 'Oakland', 'USA', true)
    RETURNING warehouse_id, code
)
INSERT INTO inventory (warehouse_id, product_id, quantity_on_hand, quantity_reserved, reorder_point)
VALUES
('d1111111-1111-1111-1111-111111111111', 'fa111111-1111-1111-1111-111111111111', 150, 10, 20),
('d2222222-2222-2222-2222-222222222222', 'fa111111-1111-1111-1111-111111111111', 80, 5, 20),
('d1111111-1111-1111-1111-111111111111', 'fa111111-1111-1111-1111-111111111112', 300, 0, 50),
('d1111111-1111-1111-1111-111111111111', 'fa222222-2222-2222-2222-222222222221', 45, 12, 15);

WITH inserted_orders AS (
    INSERT INTO orders (order_id, user_id, order_number, status, shipping_method, shipping_cost, tax_amount, total_discount, total_amount, billing_address, shipping_address, payment_status, payment_method)
    VALUES
    (
        '00000000-0000-0000-0000-000000000001',
        'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d',
        'ORD-2023-0001',
        'shipped',
        'Standard Ground',
        9.99,
        82.50,
        50.00,
        1042.48,
        '{"first_name": "John", "last_name": "Doe", "address": "123 Main St", "city": "Springfield", "state": "IL", "zip": "62701", "country": "USA"}'::jsonb,
        '{"first_name": "John", "last_name": "Doe", "address": "123 Main St", "city": "Springfield", "state": "IL", "zip": "62701", "country": "USA"}'::jsonb,
        'paid',
        'Credit Card'
    ),
    (
        '00000000-0000-0000-0000-000000000002',
        'b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e',
        'ORD-2023-0002',
        'pending',
        'Express Overnight',
        24.99,
        24.75,
        0.00,
        349.73,
        '{"first_name": "Jane", "last_name": "Smith", "address": "456 Oak Ave", "city": "Metropolis", "state": "NY", "zip": "10001", "country": "USA"}'::jsonb,
        '{"first_name": "Jane", "last_name": "Smith", "address": "456 Oak Ave", "city": "Metropolis", "state": "NY", "zip": "10001", "country": "USA"}'::jsonb,
        'pending',
        'PayPal'
    )
    RETURNING order_id, order_number
)
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price, sku_at_sale, name_at_sale)
VALUES
(
    '00000000-0000-0000-0000-000000000001',
    'fa111111-1111-1111-1111-111111111111',
    1,
    999.99,
    50.00,
    949.99,
    'ELEC-PHONE-001',
    'Quantum Phone X'
),
(
    '00000000-0000-0000-0000-000000000002',
    'fa111111-1111-1111-1111-111111111112',
    1,
    299.99,
    0.00,
    299.99,
    'ELEC-PHONE-002',
    'Lite Phone 9'
);

INSERT INTO audit_logs (user_id, action, table_name, record_id, old_values, new_values, ip_address, user_agent)
VALUES
('c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f', 'CREATE', 'app_users', 'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d', NULL, '{"username": "john_doe"}'::jsonb, '192.168.1.1', 'Mozilla/5.0'),
('c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f', 'CREATE', 'app_users', 'b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e', NULL, '{"username": "jane_smith"}'::jsonb, '192.168.1.2', 'Mozilla/5.0'),
('c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f', 'UPDATE', 'products', 'fa111111-1111-1111-1111-111111111111', '{"price": 1099.99}'::jsonb, '{"price": 999.99}'::jsonb, '127.0.0.1', 'Console-Admin-Script');

UPDATE products
SET updated_at = CURRENT_TIMESTAMP,
    internal_notes = 'High demand product, verified stock'
WHERE product_id IN (
    SELECT product_id FROM inventory WHERE quantity_on_hand > 100
);

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO migration_readonly;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;