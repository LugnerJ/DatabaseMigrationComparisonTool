DROP VIEW IF EXISTS customer_order_summary;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;

CREATE ROLE app_reader WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    category_description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT REFERENCES categories(category_id),
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(50) NOT NULL UNIQUE,
    price NUMERIC(12, 2) NOT NULL,
    discount_price NUMERIC(12, 2),
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    product_weight_kg NUMERIC(6, 2),
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) DEFAULT 'Pending',
    shipping_address_line1 VARCHAR(255) NOT NULL,
    shipping_address_line2 VARCHAR(255),
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(100) NOT NULL,
    shipping_postal_code VARCHAR(20) NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    subtotal_amount NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    shipping_cost NUMERIC(12, 2) NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    tracking_number VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id),
    product_id BIGINT REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    total_item_price NUMERIC(12, 2) NOT NULL
);

CREATE TABLE inventory_logs (
    log_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id),
    quantity_change INTEGER NOT NULL,
    reason VARCHAR(255) NOT NULL,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_inventory_logs_product ON inventory_logs(product_id);

INSERT INTO categories (category_name, category_description) VALUES
('Electronics', 'Devices, gadgets, and consumer electronics including smartphones, laptops, and accessories.'),
('Home & Kitchen', 'Furniture, appliances, kitchenware, and home decor items for daily use.'),
('Apparel', 'Clothing, footwear, and fashion accessories for men, women, and children.'),
('Books', 'Physical books, e-books, and audiobooks across various genres and categories.'),
('Sports & Outdoors', 'Sporting goods, outdoor gear, fitness equipment, and athletic apparel.');

INSERT INTO products (category_id, product_name, sku, price, discount_price, stock_quantity, product_weight_kg)
SELECT 
    c.category_id,
    p.name,
    p.sku,
    p.base_price,
    CASE 
        WHEN p.base_price > 100 THEN p.base_price * 0.90
        ELSE p.base_price * 0.95
    END AS discount_price,
    p.stock,
    p.weight
FROM (
    VALUES 
    ('Electronics', 'SuperPhone X1', 'ELEC-SP-X1', 999.99, 150, 0.22),
    ('Electronics', 'LapTop Pro 15', 'ELEC-LP-15', 1499.50, 45, 1.85),
    ('Electronics', 'Wireless Earbuds', 'ELEC-WE-02', 89.99, 300, 0.05),
    ('Home & Kitchen', 'Chef Knife 8 inch', 'KIT-CK-08', 49.95, 120, 0.35),
    ('Home & Kitchen', 'Air Fryer XL', 'KIT-AF-XL', 129.99, 80, 5.20),
    ('Apparel', 'Running Shoes', 'APP-RS-M9', 79.99, 200, 0.80),
    ('Apparel', 'Waterproof Jacket', 'APP-WJ-L', 110.00, 95, 0.95),
    ('Books', 'Introduction to SQL', 'BOK-SQL-01', 34.99, 500, 0.60),
    ('Sports & Outdoors', 'Yoga Mat Premium', 'SPT-YM-01', 29.99, 150, 1.10),
    ('Sports & Outdoors', 'Mountain Bike', 'SPT-MB-26', 450.00, 15, 14.50)
) AS p(category_name, name, sku, base_price, stock, weight)
JOIN categories c ON c.category_name = p.category_name;

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, loyalty_points) VALUES
('John', 'Doe', 'john.doe@example.com', '+1-555-0199', '1985-04-12', 150),
('Jane', 'Smith', 'jane.smith@example.com', '+1-555-0120', '1990-09-23', 340),
('Robert', 'Johnson', 'robert.j@example.com', NULL, '1978-11-05', 50),
('Emily', 'Davis', 'emily.davis@example.com', '+1-555-0143', '1995-02-18', 1200),
('Michael', 'Wilson', 'm.wilson@example.com', '+1-555-0177', '1982-07-30', 0);

WITH order_details AS (
    SELECT 
        c.customer_id,
        p.product_id,
        p.price AS base_unit_price,
        COALESCE(p.discount_price, p.price) AS actual_unit_price,
        2 AS qty,
        (p.price - COALESCE(p.discount_price, p.price)) AS discount_per_item
    FROM customers c
    CROSS JOIN products p
    WHERE c.email = 'john.doe@example.com' AND p.sku = 'ELEC-WE-02'
),
inserted_order AS (
    INSERT INTO orders (
        customer_id,
        order_date,
        order_status,
        shipping_address_line1,
        shipping_city,
        shipping_state,
        shipping_postal_code,
        shipping_country,
        subtotal_amount,
        tax_amount,
        shipping_cost,
        total_amount
    )
    SELECT 
        customer_id,
        CURRENT_TIMESTAMP - INTERVAL '10 days',
        'Completed',
        '123 Main St',
        'Springfield',
        'IL',
        '62701',
        'USA',
        (actual_unit_price * qty),
        ROUND((actual_unit_price * qty) * 0.08, 2),
        5.99,
        ROUND((actual_unit_price * qty) * 1.08 + 5.99, 2)
    FROM order_details
    RETURNING order_id
)
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_item_price)
SELECT 
    io.order_id,
    od.product_id,
    od.qty,
    od.base_unit_price,
    od.discount_per_item * od.qty,
    od.actual_unit_price * od.qty
FROM inserted_order io
CROSS JOIN order_details od;

WITH order_details AS (
    SELECT 
        c.customer_id,
        p.product_id,
        p.price AS base_unit_price,
        COALESCE(p.discount_price, p.price) AS actual_unit_price,
        1 AS qty,
        (p.price - COALESCE(p.discount_price, p.price)) AS discount_per_item
    FROM customers c
    CROSS JOIN products p
    WHERE c.email = 'emily.davis@example.com' AND p.sku = 'SPT-MB-26'
),
inserted_order AS (
    INSERT INTO orders (
        customer_id,
        order_date,
        order_status,
        shipping_address_line1,
        shipping_city,
        shipping_state,
        shipping_postal_code,
        shipping_country,
        subtotal_amount,
        tax_amount,
        shipping_cost,
        total_amount
    )
    SELECT 
        customer_id,
        CURRENT_TIMESTAMP - INTERVAL '2 days',
        'Processing',
        '456 Oak Ave',
        'Seattle',
        'WA',
        '98101',
        'USA',
        (actual_unit_price * qty),
        ROUND((actual_unit_price * qty) * 0.10, 2),
        25.00,
        ROUND((actual_unit_price * qty) * 1.10 + 25.00, 2)
    FROM order_details
    RETURNING order_id
)
INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_item_price)
SELECT 
    io.order_id,
    od.product_id,
    od.qty,
    od.base_unit_price,
    od.discount_per_item * od.qty,
    od.actual_unit_price * od.qty
FROM inserted_order io
CROSS JOIN order_details od;

INSERT INTO inventory_logs (product_id, quantity_change, reason)
SELECT 
    product_id,
    -2,
    'Order shipment execution'
FROM products 
WHERE sku = 'ELEC-WE-02';

INSERT INTO inventory_logs (product_id, quantity_change, reason)
SELECT 
    product_id,
    -1,
    'Order shipment execution'
FROM products 
WHERE sku = 'SPT-MB-26';

UPDATE products
SET stock_quantity = stock_quantity - 2
WHERE sku = 'ELEC-WE-02';

UPDATE products
SET stock_quantity = stock_quantity - 1
WHERE sku = 'SPT-MB-26';

UPDATE customers c
SET loyalty_points = COALESCE((
    SELECT CAST(SUM(o.total_amount) / 10 AS INTEGER)
    FROM orders o
    WHERE o.customer_id = c.customer_id
), 0)
WHERE c.is_active = TRUE;

CREATE VIEW customer_order_summary AS
SELECT 
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_full_name,
    c.email AS customer_email,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.total_amount), 0.00) AS total_spent,
    COALESCE(AVG(o.total_amount), 0.00) AS average_order_value,
    MAX(o.order_date) AS most_recent_order_date
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
GRANT SELECT ON customer_order_summary TO app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer;