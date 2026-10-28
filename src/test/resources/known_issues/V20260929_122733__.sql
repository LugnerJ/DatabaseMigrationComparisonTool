DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS app_users;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_write_user;
DROP ROLE IF EXISTS app_read_only;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_write_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_read_only WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_users (
    user_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(150) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    parent_category_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
    description TEXT,
    slug VARCHAR(150) UNIQUE NOT NULL
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    inventory_qty INTEGER DEFAULT 0,
    category_id INTEGER REFERENCES categories(category_id) ON DELETE CASCADE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE reviews (
    review_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    user_id BIGINT REFERENCES app_users(user_id) ON DELETE CASCADE,
    rating INTEGER NOT NULL,
    review_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT REFERENCES app_users(user_id) ON DELETE CASCADE,
    order_status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    old_value TEXT,
    new_value TEXT,
    performed_by VARCHAR(100) NOT NULL,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP INDEX IF EXISTS idx_products_sku;
DROP INDEX IF EXISTS idx_products_category;
DROP INDEX IF EXISTS idx_orders_user;
DROP INDEX IF EXISTS idx_order_items_order;
DROP INDEX IF EXISTS idx_reviews_product;

CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_user ON orders(user_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_reviews_product ON reviews(product_id);

ALTER TABLE app_users ADD COLUMN profile_picture_url VARCHAR(512);

INSERT INTO app_users (username, email, password_hash, first_name, last_name, is_active)
VALUES 
('john_doe', 'john.doe@example.com', '$2b$12$eImiTXuWVxfM37uY4JANjOL.oYFf2G56vIdv6O590.2m', 'John', 'Doe', TRUE),
('jane_smith', 'jane.smith@example.com', '$2b$12$vOxzNlA7sY5UvI8lXzOeI.vHkG3S0jF0rYtT6X519u', 'Jane', 'Smith', TRUE),
('bob_johnson', 'bob.johnson@example.com', '$2b$12$Z0bB8YvO6bZ8vX3yJ0fOe.7y8T0K8v8sD9xF3Y11u', 'Bob', 'Johnson', FALSE);

INSERT INTO categories (category_name, parent_category_id, description, slug)
VALUES 
('Electronics', NULL, 'Devices, gadgets, hardware and digital accessories', 'electronics'),
('Computers', 1, 'Laptops, desktops, servers, and computing units', 'computers-and-laptops'),
('Smartphones', 1, 'Mobile telephones and smart portable communication devices', 'smartphones-and-mobiles'),
('Apparel', NULL, 'Clothing, footwear, accessories and outerwear', 'apparel'),
('Mens Wear', 4, 'Clothing designed and styled specifically for men', 'mens-wear');

INSERT INTO products (sku, title, description, price, compare_at_price, inventory_qty, category_id)
VALUES 
(
    'PROD-LAP-001', 
    'SuperBook Pro 15', 
    'A high-performance development laptop equipped with a cutting-edge processor and solid state storage.', 
    ROUND((1299.99 * 1.10) - 0.01, 2), 
    1599.99, 
    45, 
    (SELECT category_id FROM categories WHERE slug = 'computers-and-laptops')
),
(
    'PROD-PHN-002', 
    'SmartV Phone X', 
    'Flagship standard smartphone with an outstanding display capability and advanced multi-lens camera module.', 
    ROUND((849.00 * 1.05), 2), 
    999.00, 
    120, 
    (SELECT category_id FROM categories WHERE slug = 'smartphones-and-mobiles')
),
(
    'PROD-SHI-003', 
    'Classic Denim Shirt', 
    'Premium quality tailored denim shirt suitable for semi-casual wear.', 
    49.99, 
    59.99, 
    300, 
    (SELECT category_id FROM categories WHERE slug = 'mens-wear')
);

INSERT INTO reviews (product_id, user_id, rating, review_text)
VALUES 
(
    (SELECT product_id FROM products WHERE sku = 'PROD-LAP-001'), 
    (SELECT user_id FROM app_users WHERE username = 'john_doe'), 
    5, 
    'Absolutely remarkable machine! The execution speed is phenomenal and battery capacity surpasses my expectations.'
),
(
    (SELECT product_id FROM products WHERE sku = 'PROD-PHN-002'), 
    (SELECT user_id FROM app_users WHERE username = 'jane_smith'), 
    4, 
    'Excellent camera features but the software update cycle could have been slightly faster.'
);

INSERT INTO orders (user_id, order_status, total_amount, tax_amount, shipping_address, billing_address)
VALUES 
(
    (SELECT user_id FROM app_users WHERE username = 'john_doe'), 
    'Completed', 
    ROUND((1429.98 + (1429.98 * 0.08)), 2), 
    ROUND((1429.98 * 0.08), 2), 
    '123 Main Street, Suite 4B, New York, NY 10001', 
    '123 Main Street, Suite 4B, New York, NY 10001'
),
(
    (SELECT user_id FROM app_users WHERE username = 'jane_smith'), 
    'Pending', 
    ROUND((891.45 + (891.45 * 0.08)), 2), 
    ROUND((891.45 * 0.08), 2), 
    '456 Oak Avenue, Apt 12, San Francisco, CA 94102', 
    '456 Oak Avenue, Apt 12, San Francisco, CA 94102'
);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount)
VALUES 
(
    (SELECT order_id FROM orders WHERE user_id = (SELECT user_id FROM app_users WHERE username = 'john_doe') LIMIT 1), 
    (SELECT product_id FROM products WHERE sku = 'PROD-LAP-001'), 
    1, 
    (SELECT price FROM products WHERE sku = 'PROD-LAP-001'), 
    0.00
),
(
    (SELECT order_id FROM orders WHERE user_id = (SELECT user_id FROM app_users WHERE username = 'jane_smith') LIMIT 1), 
    (SELECT product_id FROM products WHERE sku = 'PROD-PHN-002'), 
    1, 
    (SELECT price FROM products WHERE sku = 'PROD-PHN-002'), 
    0.00
);

INSERT INTO audit_logs (table_name, operation, old_value, new_value, performed_by)
VALUES 
('products', 'INSERT', NULL, '{"product_id": 1, "sku": "PROD-LAP-001", "price": 1429.98}', 'system_migration'),
('products', 'INSERT', NULL, '{"product_id": 2, "sku": "PROD-PHN-002", "price": 891.45}', 'system_migration');

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_write_user;
GRANT USAGE ON SCHEMA public TO app_read_only;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_write_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_write_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_read_only;