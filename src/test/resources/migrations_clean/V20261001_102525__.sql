DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS coupons;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS customers;

DROP ROLE IF EXISTS ecommerce_admin;
DROP ROLE IF EXISTS ecommerce_app;
DROP ROLE IF EXISTS ecommerce_reporting;

CREATE ROLE ecommerce_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE ecommerce_app WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE ecommerce_reporting WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSONB DEFAULT '{}'::jsonb
);

CREATE TABLE addresses (
    address_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) ON DELETE CASCADE,
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_default_billing BOOLEAN DEFAULT FALSE,
    is_default_shipping BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    name VARCHAR(100) NOT NULL,
    description TEXT,
    slug VARCHAR(150) UNIQUE NOT NULL,
    is_visible BOOLEAN DEFAULT TRUE,
    display_order INT DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2),
    discount_price NUMERIC(12, 2),
    weight_kg NUMERIC(8, 3),
    is_taxable BOOLEAN DEFAULT TRUE,
    status VARCHAR(50) DEFAULT 'draft',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories (
    product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
    category_id INT REFERENCES categories(category_id) ON DELETE CASCADE,
    PRIMARY KEY (product_id, category_id)
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT UNIQUE REFERENCES products(product_id) ON DELETE CASCADE,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    reorder_point INT DEFAULT 10,
    last_stocked_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE coupons (
    coupon_id SERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    discount_type VARCHAR(20) NOT NULL,
    discount_value NUMERIC(10, 2) NOT NULL,
    min_spend NUMERIC(10, 2) DEFAULT 0.00,
    max_discount NUMERIC(10, 2),
    starts_at TIMESTAMP WITH TIME ZONE,
    expires_at TIMESTAMP WITH TIME ZONE,
    usage_limit INT,
    usage_count INT DEFAULT 0
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    shipping_address_id INT REFERENCES addresses(address_id),
    billing_address_id INT REFERENCES addresses(address_id),
    coupon_id INT REFERENCES coupons(coupon_id),
    status VARCHAR(50) DEFAULT 'pending',
    subtotal NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_cost NUMERIC(12, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL
);

CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    payment_method VARCHAR(50) NOT NULL,
    transaction_reference VARCHAR(100) UNIQUE,
    amount NUMERIC(12, 2) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    processed_at TIMESTAMP WITH TIME ZONE,
    error_message TEXT
);

CREATE TABLE reviews (
    review_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id) ON DELETE CASCADE,
    product_id INT REFERENCES products(product_id) ON DELETE CASCADE,
    rating INT NOT NULL,
    title VARCHAR(150),
    comment TEXT,
    is_approved BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN loyalty_points INT DEFAULT 0;
ALTER TABLE products ADD COLUMN internal_notes TEXT;
ALTER TABLE orders ADD COLUMN estimated_delivery_date DATE;

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, loyalty_points, metadata) VALUES
('John', 'Doe', 'john.doe@example.com', '+15550199', '1985-05-12', (100 + 50) * 2, '{"tags": ["premium", "newsletter"], "preferred_payment": "card"}'::jsonb),
('Jane', 'Smith', 'jane.smith@example.com', '+15550200', '1990-09-23', FLOOR(45.50 * 1.5)::INT, '{"tags": ["loyalty"], "preferred_payment": "paypal"}'::jsonb),
('Robert', 'Johnson', 'robert.j@example.com', '+15550201', '1978-11-02', 0, '{"tags": [], "preferred_payment": "apple_pay"}'::jsonb);

INSERT INTO addresses (customer_id, address_line1, address_line2, city, state_province, postal_code, country, is_default_billing, is_default_shipping) VALUES
(1, '123 Main Street', 'Suite 400', 'New York', 'NY', '10001', 'United States', TRUE, TRUE),
(2, '456 Oak Avenue', NULL, 'San Francisco', 'CA', '94102', 'United States', TRUE, TRUE);

INSERT INTO categories (name, description, slug, display_order) VALUES
('Electronics', 'Devices, gadgets, and accessories', 'electronics', 1),
('Books', 'Physical and electronic books', 'books', 2);

INSERT INTO products (sku, name, description, price, cost_price, discount_price, weight_kg, status) VALUES
('PROD-ELEC-001', 'Smart Wireless Earbuds', 'Noise cancelling in-ear earbuds', ROUND((79.99 * 1.15), 2), 30.00, 69.99, 0.050, 'active'),
('PROD-BOOK-001', 'PostgreSQL Internals Guide', 'In-depth database administration manual', ROUND((45.00 * 1.00), 2), 15.00, NULL, 0.850, 'active');

INSERT INTO product_categories (product_id, category_id) VALUES
(1, 1),
(2, 2);

INSERT INTO inventory (product_id, quantity_on_hand, reorder_point) VALUES
(1, 150 - 30, 20),
(2, 50, 5);

INSERT INTO coupons (code, discount_type, discount_value, min_spend, max_discount, starts_at, expires_at) VALUES
('SAVE10', 'percent', 10.00, 50.00, 20.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP + INTERVAL '30 days'),
('FLAT15', 'fixed', 15.00, 100.00, 15.00, CURRENT_TIMESTAMP, CURRENT_TIMESTAMP + INTERVAL '15 days');

INSERT INTO orders (customer_id, shipping_address_id, billing_address_id, coupon_id, status, subtotal, discount_amount, tax_amount, shipping_cost, total_amount) VALUES
(1, 1, 1, 1, 'completed', 79.99, ROUND((79.99 * 0.10), 2), ROUND((79.99 * 0.08), 2), 5.00, ROUND((79.99 - (79.99 * 0.10) + (79.99 * 0.08) + 5.00), 2));

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price) VALUES
(1, 1, 1, 79.99, ROUND((79.99 * 0.10), 2), ROUND((79.99 - (79.99 * 0.10)), 2));

INSERT INTO payments (order_id, payment_method, transaction_reference, amount, status, processed_at) VALUES
(1, 'Credit Card', 'TXN-9988223311', ROUND((79.99 - (79.99 * 0.10) + (79.99 * 0.08) + 5.00), 2), 'approved', CURRENT_TIMESTAMP);

INSERT INTO reviews (customer_id, product_id, rating, title, comment, is_approved) VALUES
(1, 1, 5, 'Excellent quality!', 'The active noise cancellation works wonders. Highly recommended!', TRUE);

GRANT ALL PRIVILEGES ON TABLE customers TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE addresses TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE categories TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE products TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE product_categories TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE inventory TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE coupons TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE payments TO ecommerce_admin;
GRANT ALL PRIVILEGES ON TABLE reviews TO ecommerce_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE addresses TO ecommerce_app;
GRANT SELECT ON TABLE categories TO ecommerce_app;
GRANT SELECT ON TABLE products TO ecommerce_app;
GRANT SELECT ON TABLE product_categories TO ecommerce_app;
GRANT SELECT, UPDATE ON TABLE inventory TO ecommerce_app;
GRANT SELECT, UPDATE ON TABLE coupons TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO ecommerce_app;
GRANT SELECT, INSERT ON TABLE order_items TO ecommerce_app;
GRANT SELECT, INSERT, UPDATE ON TABLE payments TO ecommerce_app;
GRANT SELECT, INSERT ON TABLE reviews TO ecommerce_app;

GRANT SELECT ON TABLE customers TO ecommerce_reporting;
GRANT SELECT ON TABLE addresses TO ecommerce_reporting;
GRANT SELECT ON TABLE categories TO ecommerce_reporting;
GRANT SELECT ON TABLE products TO ecommerce_reporting;
GRANT SELECT ON TABLE product_categories TO ecommerce_reporting;
GRANT SELECT ON TABLE inventory TO ecommerce_reporting;
GRANT SELECT ON TABLE coupons TO ecommerce_reporting;
GRANT SELECT ON TABLE orders TO ecommerce_reporting;
GRANT SELECT ON TABLE order_items TO ecommerce_reporting;
GRANT SELECT ON TABLE payments TO ecommerce_reporting;
GRANT SELECT ON TABLE reviews TO ecommerce_reporting;