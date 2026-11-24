DROP VIEW IF EXISTS product_performance;
DROP VIEW IF EXISTS order_summaries;

DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS users;

DROP USER IF EXISTS app_read_write;
DROP USER IF EXISTS app_read_only;

CREATE USER app_read_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    id BIGSERIAL PRIMARY KEY,
    username VARCHAR(150) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    is_staff BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT email_length_check CHECK (char_length(email) >= 5),
    CONSTRAINT username_length_check CHECK (char_length(username) >= 3)
);

CREATE TABLE user_profiles (
    user_id BIGINT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(50),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state_province VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    birth_date DATE,
    preferences JSONB DEFAULT '{}'::jsonb,
    CONSTRAINT fk_user_profile_users FOREIGN KEY (user_id) REFERENCES users (id) ON DELETE CASCADE
);

CREATE TABLE categories (
    id BIGSERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    slug VARCHAR(120) NOT NULL UNIQUE,
    description TEXT,
    parent_id BIGINT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_categories_parent FOREIGN KEY (parent_id) REFERENCES categories (id)
);

CREATE TABLE products (
    id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL,
    name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL UNIQUE,
    sku VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    discount_price NUMERIC(12, 2),
    quantity_in_stock INTEGER NOT NULL DEFAULT 0,
    is_published BOOLEAN NOT NULL DEFAULT FALSE,
    attributes JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_products_categories FOREIGN KEY (category_id) REFERENCES categories (id),
    CONSTRAINT check_positive_price CHECK (price > 0.00),
    CONSTRAINT check_discount_price CHECK (discount_price IS NULL OR discount_price >= 0.00),
    CONSTRAINT check_stock_non_negative CHECK (quantity_in_stock >= 0)
);

CREATE TABLE orders (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'pending',
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    payment_method VARCHAR(50),
    shipping_address JSONB NOT NULL,
    billing_address JSONB NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_orders_users FOREIGN KEY (user_id) REFERENCES users (id),
    CONSTRAINT check_order_total CHECK (total_amount >= 0.00)
);

CREATE TABLE order_items (
    id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    CONSTRAINT fk_order_items_orders FOREIGN KEY (order_id) REFERENCES orders (id) ON DELETE CASCADE,
    CONSTRAINT fk_order_items_products FOREIGN KEY (product_id) REFERENCES products (id),
    CONSTRAINT check_item_quantity CHECK (quantity > 0),
    CONSTRAINT check_item_price CHECK (unit_price >= 0.00)
);

CREATE TABLE inventory_log (
    id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    quantity_changed INTEGER NOT NULL,
    reason VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_inventory_log_products FOREIGN KEY (product_id) REFERENCES products (id) ON DELETE CASCADE
);

CREATE TABLE audit_logs (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT,
    action VARCHAR(100) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    row_id BIGINT,
    old_values JSONB,
    new_values JSONB,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_audit_logs_users FOREIGN KEY (user_id) REFERENCES users (id)
);

CREATE VIEW order_summaries AS
SELECT
    o.id AS order_id,
    u.id AS user_id,
    u.username,
    o.status,
    o.total_amount,
    (o.total_amount + o.tax_amount + o.shipping_amount) AS grand_total,
    count(oi.id) AS unique_items_count,
    sum(oi.quantity) AS total_items_quantity,
    o.created_at
FROM orders o
JOIN users u ON o.user_id = u.id
LEFT JOIN order_items oi ON o.id = oi.order_id
GROUP BY o.id, u.id, u.username, o.status, o.total_amount, o.tax_amount, o.shipping_amount, o.created_at;

CREATE VIEW product_performance AS
SELECT
    p.id AS product_id,
    p.name AS product_name,
    p.sku,
    c.name AS category_name,
    COALESCE(SUM(oi.quantity), 0) AS units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS gross_revenue,
    p.quantity_in_stock
FROM products p
JOIN categories c ON p.category_id = c.id
LEFT JOIN order_items oi ON p.id = oi.product_id
GROUP BY p.id, p.name, p.sku, c.name, p.quantity_in_stock;

ALTER TABLE users ADD COLUMN last_login_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE products ADD COLUMN internal_notes TEXT;

COMMENT ON TABLE users IS 'Master table storing user account credentials and system status details';
COMMENT ON COLUMN users.password_hash IS 'Securely hashed password using bcrypt algorithm';
COMMENT ON TABLE user_profiles IS 'Supplementary demographic and preference information for registered users';
COMMENT ON TABLE products IS 'In-depth catalog details including pricing, categorization, and physical inventory stock';
COMMENT ON TABLE orders IS 'High-level transactional details mapping customers to purchases';
COMMENT ON TABLE order_items IS 'Granular line-item breakdown of individual products associated with each order';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_read_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_read_write;

INSERT INTO users (username, email, password_hash, is_active, is_staff) VALUES
('admin_user', 'admin@example.com', '$2b$12$ExAmPlEhAsH1234567890e1u9.3r.vF7B2u9v2pYmR7GzVpD4oR7K', true, true),
('john_doe', 'john.doe@example.com', '$2b$12$ExAmPlEhAsH1234567890e1u9.3r.vF7B2u9v2pYmR7GzVpD4oR7K', true, false),
('jane_smith', 'jane.smith@example.com', '$2b$12$ExAmPlEhAsH1234567890e1u9.3r.vF7B2u9v2pYmR7GzVpD4oR7K', true, false);

INSERT INTO user_profiles (user_id, first_name, last_name, phone_number, address_line1, city, state_province, postal_code, country) VALUES
(1, 'Admin', 'User', '123-456-7890', '123 Main St', 'Capital City', 'StateA', '12345', 'CountryX'),
(2, 'John', 'Doe', '234-567-8901', '456 Oak Ave', 'Townsville', 'StateB', '67890', 'CountryY'),
(3, 'Jane', 'Smith', '345-678-9012', '789 Pine Rd', 'Cityville', 'StateC', '54321', 'CountryZ');

INSERT INTO categories (name, slug, description, parent_id) VALUES
('Electronics', 'electronics', 'Electronic devices and gadgets', NULL),
('Laptops', 'laptops', 'Portable personal computers', 1),
('Smartphones', 'smartphones', 'Mobile cellular devices', 1),
('Home Appliances', 'home-appliances', 'Appliances for home and kitchen use', NULL);

INSERT INTO products (category_id, name, slug, sku, description, price, discount_price, quantity_in_stock, is_published) VALUES
(2, 'ProBook 15', 'probook-15', 'LP-PB15-001', 'High performance professional laptop', 1299.99, 1199.99, 50, true),
(2, 'AirBook 13', 'airbook-13', 'LP-AB13-002', 'Ultra-thin and lightweight laptop', 999.99, NULL, 35, true),
(3, 'Phonex Pro', 'phonex-pro', 'SP-PXPRO-003', 'Flagship smartphone with advanced camera', 899.99, 849.99, 100, true),
(4, 'Super Blender', 'super-blender', 'HA-SBLND-004', 'High-speed multi-function kitchen blender', 149.99, NULL, 15, true);

INSERT INTO orders (user_id, status, total_amount, tax_amount, shipping_amount, payment_method, shipping_address, billing_address) VALUES
(2, 'completed', 2049.98, 164.00, 15.00, 'credit_card', '{"street": "456 Oak Ave", "city": "Townsville", "country": "CountryY"}'::jsonb, '{"street": "456 Oak Ave", "city": "Townsville", "country": "CountryY"}'::jsonb),
(3, 'pending', 149.99, 12.00, 0.00, 'paypal', '{"street": "789 Pine Rd", "city": "Cityville", "country": "CountryZ"}'::jsonb, '{"street": "789 Pine Rd", "city": "Cityville", "country": "CountryZ"}'::jsonb);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount) VALUES
(1, 1, 1, 1199.99, 100.00),
(1, 3, 1, 849.99, 50.00),
(2, 4, 1, 149.99, 0.00);

INSERT INTO inventory_log (product_id, quantity_changed, reason) VALUES
(1, -1, 'Order fulfillment #1'),
(3, -1, 'Order fulfillment #1'),
(4, -1, 'Order fulfillment #2');

INSERT INTO audit_logs (user_id, action, table_name, row_id, new_values) VALUES
(1, 'INSERT', 'products', 1, '{"name": "ProBook 15", "price": 1299.99}'::jsonb),
(1, 'INSERT', 'products', 2, '{"name": "AirBook 13", "price": 999.99}'::jsonb),
(1, 'INSERT', 'products', 3, '{"name": "Phonex Pro", "price": 899.99}'::jsonb),
(1, 'INSERT', 'products', 4, '{"name": "Super Blender", "price": 149.99}'::jsonb);