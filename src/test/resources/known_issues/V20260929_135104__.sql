DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS app_reporter;

CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    country_code VARCHAR(5) DEFAULT 'US',
    loyalty_points INTEGER DEFAULT 0 CHECK (loyalty_points >= 0),
    is_active BOOLEAN DEFAULT TRUE,
    meta_data JSONB,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id INTEGER REFERENCES categories(category_id),
    is_visible BOOLEAN DEFAULT TRUE,
    display_order INTEGER DEFAULT 0 CHECK (display_order >= 0)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL CHECK (price >= 0.00),
    compare_at_price NUMERIC(12, 2) CHECK (compare_at_price IS NULL OR compare_at_price >= price),
    quantity_in_stock INTEGER NOT NULL DEFAULT 0 CHECK (quantity_in_stock >= 0),
    is_virtual BOOLEAN DEFAULT FALSE,
    weight_grams NUMERIC(10, 2) CHECK (weight_grams >= 0.00),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'pending',
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00 CHECK (total_amount >= 0.00),
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00 CHECK (tax_amount >= 0.00),
    shipping_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00 CHECK (shipping_amount >= 0.00),
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00 CHECK (discount_amount >= 0.00),
    payment_method VARCHAR(50),
    shipping_address_street VARCHAR(255),
    shipping_address_city VARCHAR(100),
    shipping_address_state VARCHAR(100),
    shipping_address_postal_code VARCHAR(20),
    shipping_address_country VARCHAR(100),
    ip_address_hash VARCHAR(64),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id),
    product_id BIGINT REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    discount_applied NUMERIC(12, 2) DEFAULT 0.00 CHECK (discount_applied >= 0.00)
);

CREATE TABLE inventory_log (
    log_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id),
    change_amount INTEGER NOT NULL,
    reason VARCHAR(255),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipping_details (
    shipping_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id),
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    shipping_status VARCHAR(50) DEFAULT 'label_created'
);

ALTER TABLE products ADD COLUMN last_stocked_at TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE shipping_details ADD COLUMN warehouse_notes TEXT;

INSERT INTO categories (category_name, description, display_order) VALUES
('Electronics', 'Modern consumer electronics and smart gadgets', 1),
('Home & Kitchen', 'Appliances, furniture, and decorative items', 2),
('Books', 'Physical, digital, and audiobooks', 3);

INSERT INTO categories (category_name, description, parent_category_id, display_order) VALUES
('Smartphones', 'Mobile phones and handheld devices', (SELECT category_id FROM categories WHERE category_name = 'Electronics'), 1),
('Laptops', 'Portable personal computers', (SELECT category_id FROM categories WHERE category_name = 'Electronics'), 2);

INSERT INTO customers (first_name, last_name, email, phone, country_code, loyalty_points, meta_data) VALUES
('Alice', 'Smith', 'alice.smith@example.com', '+15550192', 'US', 120, '{"referred_by": "organic", "preferred_language": "en"}'::jsonb),
('Bob', 'Jones', 'bob.jones@example.com', '+15550193', 'CA', 45, '{"referred_by": "google_ads", "preferred_language": "en"}'::jsonb),
('Charlie', 'Brown', 'charlie.brown@example.com', '+15550194', 'US', 350, '{"referred_by": "friend_invite", "preferred_language": "en"}'::jsonb);

INSERT INTO products (category_id, sku, product_name, description, price, compare_at_price, quantity_in_stock, weight_grams) VALUES
((SELECT category_id FROM categories WHERE category_name = 'Smartphones'), 'SKU-PHONE-123', 'Quantum Phone X', 'Flagship smartphone with stellar hardware specifications', 999.99, 1099.99, 45, 185.50),
((SELECT category_id FROM categories WHERE category_name = 'Laptops'), 'SKU-LAP-789', 'Horizon Book Pro', 'Lightweight aluminum laptop for professional tasks', 1499.00, 1699.00, 15, 1350.00),
((SELECT category_id FROM categories WHERE category_name = 'Books'), 'SKU-BOOK-001', 'Database Architectures', 'Comprehensive guide to modern high performance databases', 59.99, NULL, 120, 450.00);

INSERT INTO orders (customer_id, order_status, total_amount, tax_amount, shipping_amount, discount_amount, payment_method, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_postal_code, shipping_address_country) VALUES
((SELECT customer_id FROM customers WHERE email = 'alice.smith@example.com'), 'completed', 1059.98, 50.00, 15.00, 5.00, 'credit_card', '123 Pine St', 'Seattle', 'WA', '98101', 'US');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied) VALUES
((SELECT order_id FROM orders LIMIT 1), (SELECT product_id FROM products WHERE sku = 'SKU-PHONE-123'), 1, 999.99, 5.00),
((SELECT order_id FROM orders LIMIT 1), (SELECT product_id FROM products WHERE sku = 'SKU-BOOK-001'), 1, 59.99, 0.00);

INSERT INTO inventory_log (product_id, change_amount, reason) VALUES
((SELECT product_id FROM products WHERE sku = 'SKU-PHONE-123'), -1, 'Order #1 fulfillment'),
((SELECT product_id FROM products WHERE sku = 'SKU-BOOK-001'), -1, 'Order #1 fulfillment');

INSERT INTO shipping_details (order_id, carrier, tracking_number, estimated_delivery, shipping_status) VALUES
((SELECT order_id FROM orders LIMIT 1), 'Global物流', 'TRK1029384756', CURRENT_TIMESTAMP + INTERVAL '3 days', 'in_transit');

REVOKE ALL ON SCHEMA public FROM public;

GRANT USAGE ON SCHEMA public TO app_developer;
GRANT USAGE ON SCHEMA public TO app_reporter;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_developer;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reporter;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_developer;