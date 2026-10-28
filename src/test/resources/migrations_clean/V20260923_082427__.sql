DROP TABLE IF EXISTS customer_reviews;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS app_logs;

DROP USER IF EXISTS app_reader;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_analyst;

CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    loyalty_points INT DEFAULT 0 NOT NULL CHECK (loyalty_points >= 0),
    notes TEXT
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES categories(category_id),
    sku VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL CHECK (price >= 0.00),
    cost_price NUMERIC(12, 2) NOT NULL CHECK (cost_price >= 0.00),
    stock_quantity INT DEFAULT 0 NOT NULL CHECK (stock_quantity >= 0),
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status VARCHAR(50) DEFAULT 'Pending' NOT NULL,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_tax NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (total_tax >= 0.00),
    total_shipping NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (total_shipping >= 0.00),
    total_discount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (total_discount >= 0.00),
    total_amount NUMERIC(12, 2) NOT NULL CHECK (total_amount >= 0.00)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT NOT NULL REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    discount_applied NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (discount_applied >= 0.00),
    total_item_price NUMERIC(12, 2) NOT NULL CHECK (total_item_price >= 0.00)
);

CREATE TABLE customer_reviews (
    review_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    product_id INT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    rating INT NOT NULL CHECK (rating >= 1 AND rating <= 5),
    review_text TEXT,
    is_approved BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE inventory_logs (
    log_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity_change INT NOT NULL,
    reason VARCHAR(255) NOT NULL,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    operator_name VARCHAR(100) DEFAULT 'system' NOT NULL
);

CREATE TABLE app_logs (
    log_id SERIAL PRIMARY KEY,
    log_level VARCHAR(20) NOT NULL,
    message TEXT NOT NULL,
    context VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN date_of_birth DATE;
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 3) DEFAULT 0.000;

INSERT INTO categories (name, description) VALUES
('Electronics', 'Gadgets, devices, and consumer electronics.'),
('Books', 'Physical, digital, and audio books.'),
('Clothing', 'Apparel, footwear, and accessories.'),
('Home & Kitchen', 'Furniture, cookware, and home decor.'),
('Sports & Outdoors', 'Athletic gear, outdoor equipment, and fitness accessories.');

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points, notes, middle_name, date_of_birth) VALUES
('John', 'Doe', 'john.doe@example.com', '123-456-7890', 150, 'VIP customer segment preference', 'Robert', '1985-04-12'),
('Jane', 'Smith', 'jane.smith@example.com', '234-567-8901', 320, 'Premium segment preference', 'Marie', '1990-08-23'),
('Alice', 'Johnson', 'alice.j@example.com', NULL, 50, 'Standard customer tier', 'Grace', '1993-11-05'),
('Bob', 'Brown', 'bob.brown@example.com', '456-789-0123', 0, 'Newly registered user account', 'William', '1988-01-30'),
('Charlie', 'Davis', 'charlie.d@example.com', '567-890-1234', 890, 'High value repeat buyer', 'Edward', '1979-06-15');

INSERT INTO products (category_id, sku, name, description, price, cost_price, stock_quantity, weight_kg)
SELECT 
    category_id,
    'SKU-' || UPPER(SUBSTRING(name FROM 1 FOR 3)) || '-' || (1000 + category_id * 150),
    'Premium ' || name || ' Item Model-X',
    'A professional grade product carefully selected from our range of ' || name || ' products.',
    (category_id * 42.75 + 15.00),
    (category_id * 18.50 + 6.00),
    (category_id * 30 + 15),
    (category_id * 0.45 + 0.10)
FROM categories;

INSERT INTO orders (customer_id, status, shipping_address, billing_address, total_tax, total_shipping, total_discount, total_amount)
SELECT 
    c.customer_id,
    'Completed',
    '100' || c.customer_id || ' Market Boulevard, Suite ' || c.customer_id || 'B, Metro City, MC 90210',
    '100' || c.customer_id || ' Market Boulevard, Suite ' || c.customer_id || 'B, Metro City, MC 90210',
    (4.25 * c.customer_id),
    (9.99),
    (3.50 * c.customer_id),
    (120.00 * c.customer_id)
FROM customers c
WHERE c.loyalty_points > 100;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, total_item_price)
SELECT 
    o.order_id,
    p.product_id,
    3,
    p.price,
    2.50,
    (3 * p.price - 2.50)
FROM orders o
CROSS JOIN LATERAL (
    SELECT product_id, price 
    FROM products 
    ORDER BY product_id ASC 
    LIMIT 1
) p;

INSERT INTO customer_reviews (customer_id, product_id, rating, review_text, is_approved)
SELECT 
    o.customer_id,
    oi.product_id,
    5,
    'Outstanding experience with this purchase. The product quality is top tier and matches the description perfectly.',
    TRUE
FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id;

INSERT INTO inventory_logs (product_id, quantity_change, reason, operator_name)
SELECT 
    product_id,
    -3,
    'Automatic inventory deduction for completed order fulfillment',
    'system_job_processor'
FROM order_items;

INSERT INTO app_logs (log_level, message, context) VALUES
('INFO', 'Database migration executing tables recreation script.', 'migration'),
('DEBUG', 'Loaded category definitions and structural constraints.', 'seeding'),
('WARN', 'Customer record for Alice Johnson contains empty phone field.', 'validation'),
('INFO', 'Products dynamic creation from categories accomplished successfully.', 'seeding'),
('ERROR', 'System notification transmission timeout on outbound gateway.', 'telemetry');

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;

GRANT USAGE ON SCHEMA public TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT USAGE ON SCHEMA public TO app_analyst;
GRANT SELECT ON customers TO app_analyst;
GRANT SELECT ON orders TO app_analyst;
GRANT SELECT ON order_items TO app_analyst;
GRANT SELECT ON products TO app_analyst;
GRANT SELECT ON categories TO app_analyst;