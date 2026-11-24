DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS product_sales_performance;
DROP TABLE IF EXISTS customer_reviews;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS reporting_analyst;
DROP USER IF EXISTS order_manager;
DROP USER IF EXISTS inventory_specialist;

CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER order_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER inventory_specialist WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone_number VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    account_balance NUMERIC(12, 2) DEFAULT 0.00 CHECK (account_balance >= 0.00),
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    loyalty_points INTEGER DEFAULT 0 NOT NULL CHECK (loyalty_points >= 0),
    customer_metadata JSONB DEFAULT '{}'::jsonb
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    price NUMERIC(10, 2) NOT NULL CHECK (price >= 0.00),
    cost NUMERIC(10, 2) NOT NULL CHECK (cost >= 0.00),
    quantity_in_stock INTEGER DEFAULT 0 NOT NULL CHECK (quantity_in_stock >= 0),
    reorder_level INTEGER DEFAULT 10 NOT NULL,
    category VARCHAR(100) NOT NULL,
    weight_kg NUMERIC(6, 2),
    is_discontinued BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id UUID NOT NULL REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'Pending' NOT NULL,
    shipping_fee NUMERIC(8, 2) DEFAULT 0.00 NOT NULL CHECK (shipping_fee >= 0.00),
    sales_tax NUMERIC(8, 2) DEFAULT 0.00 NOT NULL CHECK (sales_tax >= 0.00),
    total_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL CHECK (total_amount >= 0.00),
    delivery_address_street VARCHAR(255) NOT NULL,
    delivery_address_city VARCHAR(100) NOT NULL,
    delivery_address_state VARCHAR(100) NOT NULL,
    delivery_address_zip VARCHAR(20) NOT NULL,
    delivery_address_country VARCHAR(100) NOT NULL
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID NOT NULL REFERENCES orders(order_id),
    product_id UUID NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10, 2) NOT NULL CHECK (unit_price >= 0.00),
    discount_percentage NUMERIC(5, 2) DEFAULT 0.00 NOT NULL CHECK (discount_percentage >= 0.00 AND discount_percentage <= 100.00)
);

CREATE TABLE inventory_logs (
    log_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_id UUID NOT NULL REFERENCES products(product_id),
    transaction_type VARCHAR(50) NOT NULL,
    quantity_changed INTEGER NOT NULL,
    remaining_quantity INTEGER NOT NULL,
    log_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    notes TEXT
);

CREATE TABLE customer_reviews (
    review_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id UUID NOT NULL REFERENCES customers(customer_id),
    product_id UUID NOT NULL REFERENCES products(product_id),
    rating INTEGER NOT NULL CHECK (rating >= 1 AND rating <= 5),
    review_title VARCHAR(255),
    review_text TEXT,
    helpful_votes INTEGER DEFAULT 0 NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN internal_notes TEXT;

CREATE VIEW customer_order_summary AS
SELECT 
    c.customer_id,
    c.email,
    c.first_name || ' ' || COALESCE(c.middle_name || ' ', '') || c.last_name AS full_name,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.total_amount), 0.00) AS total_spent,
    COALESCE(AVG(o.total_amount), 0.00) AS average_order_value,
    MAX(o.order_date) AS last_order_date,
    CASE 
        WHEN SUM(o.total_amount) >= 1000.00 THEN 'Platinum'
        WHEN SUM(o.total_amount) >= 500.00 THEN 'Gold'
        WHEN SUM(o.total_amount) >= 100.00 THEN 'Silver'
        ELSE 'Bronze'
    END AS customer_tier
FROM 
    customers c
LEFT JOIN 
    orders o ON c.customer_id = o.customer_id
GROUP BY 
    c.customer_id, c.email, c.first_name, c.middle_name, c.last_name;

CREATE VIEW product_sales_performance AS
SELECT 
    p.product_id,
    p.sku,
    p.product_name,
    p.category,
    p.price,
    p.quantity_in_stock,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price * (1.0 - oi.discount_percentage / 100.0)), 0.00) AS total_revenue,
    COALESCE(SUM(oi.quantity * (oi.unit_price * (1.0 - oi.discount_percentage / 100.0) - p.cost)), 0.00) AS total_profit
FROM 
    products p
LEFT JOIN 
    order_items oi ON p.product_id = oi.product_id
GROUP BY 
    p.product_id, p.sku, p.product_name, p.category, p.price, p.quantity_in_stock;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO reporting_analyst;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_analyst;

GRANT USAGE ON SCHEMA public TO order_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO order_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO order_manager;
GRANT SELECT ON customers TO order_manager;
GRANT SELECT ON products TO order_manager;

GRANT USAGE ON SCHEMA public TO inventory_specialist;
GRANT SELECT, INSERT, UPDATE ON products TO inventory_specialist;
GRANT SELECT, INSERT ON inventory_logs TO inventory_specialist;

INSERT INTO customers (email, first_name, middle_name, last_name, phone_number, account_balance, loyalty_points, customer_metadata)
VALUES 
('john.doe@example.com', 'John', 'Fitzgerald', 'Doe', '+15550100', 150.50, 10, '{"preferred_shipping": "Standard", "tags": ["VIP", "EarlyAdopter"]}'::jsonb),
('jane.smith@example.com', 'Jane', NULL, 'Smith', '+15550101', 0.00, 50, '{"preferred_shipping": "Express", "tags": ["Tech"]}'::jsonb),
('robert.johnson@example.com', 'Robert', 'Edward', 'Johnson', NULL, 320.75, 120, '{"preferred_shipping": "Standard", "tags": ["B2B"]}'::jsonb),
('emily.davis@example.com', 'Emily', 'Grace', 'Davis', '+15550103', 45.00, 5, '{"preferred_shipping": "Economy", "tags": []}'::jsonb),
('michael.brown@example.com', 'Michael', NULL, 'Brown', '+15550104', 0.00, 0, '{"preferred_shipping": "Standard", "tags": []}'::jsonb);

INSERT INTO products (sku, product_name, product_description, price, cost, quantity_in_stock, reorder_level, category, weight_kg, internal_notes)
VALUES 
('PROD-EL-001', 'SuperPhone X1', 'High-end smartphone with OLED screen', 999.99, 450.00, 50, 15, 'Electronics', 0.18, 'Supplier contract renewed until end of year.'),
('PROD-EL-002', 'LapTop Pro 15', '15-inch professional laptop', 1499.99, 800.00, 20, 5, 'Electronics', 1.85, 'High demand during back to school season.'),
('PROD-HM-010', 'Ergonomic Office Chair', 'Breathable mesh chair with lumbar support', 249.50, 110.00, 35, 10, 'Home & Office', 15.40, 'Assembly required packages.'),
('PROD-HM-011', 'Standing Desk', 'Adjustable height motorized desk', 499.00, 210.00, 15, 5, 'Home & Office', 32.10, 'Extremely heavy package. Freight delivery only.'),
('PROD-PT-020', 'Organic Coffee Beans 1kg', 'Medium roast arabica coffee beans', 24.99, 8.50, 200, 50, 'Pantry', 1.02, 'Keep in dry dark storage area.');

INSERT INTO orders (customer_id, required_date, shipped_date, status, shipping_fee, sales_tax, total_amount, delivery_address_street, delivery_address_city, delivery_address_state, delivery_address_zip, delivery_address_country)
SELECT 
    customer_id,
    CURRENT_TIMESTAMP + INTERVAL '5 days',
    CURRENT_TIMESTAMP + INTERVAL '1 day',
    'Shipped',
    15.00,
    ROUND((999.99 * 0.0825)::numeric, 2),
    ROUND((999.99 + 15.00 + (999.99 * 0.0825))::numeric, 2),
    '123 Tech Lane',
    'San Francisco',
    'CA',
    '94105',
    'USA'
FROM customers
WHERE email = 'john.doe@example.com';

INSERT INTO orders (customer_id, required_date, shipped_date, status, shipping_fee, sales_tax, total_amount, delivery_address_street, delivery_address_city, delivery_address_state, delivery_address_zip, delivery_address_country)
SELECT 
    customer_id,
    CURRENT_TIMESTAMP + INTERVAL '7 days',
    NULL,
    'Pending',
    5.00,
    ROUND((24.99 * 2 * 0.065)::numeric, 2),
    ROUND((24.99 * 2 + 5.00 + (24.99 * 2 * 0.065))::numeric, 2),
    '456 Coffee Rd',
    'Seattle',
    'WA',
    '98101',
    'USA'
FROM customers
WHERE email = 'jane.smith@example.com';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percentage)
SELECT 
    o.order_id,
    p.product_id,
    1,
    p.price,
    5.00
FROM orders o
CROSS JOIN products p
WHERE o.delivery_address_city = 'San Francisco' 
  AND p.sku = 'PROD-EL-001';

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percentage)
SELECT 
    o.order_id,
    p.product_id,
    2,
    p.price,
    0.00
FROM orders o
CROSS JOIN products p
WHERE o.delivery_address_city = 'Seattle' 
  AND p.sku = 'PROD-PT-020';

INSERT INTO inventory_logs (product_id, transaction_type, quantity_changed, remaining_quantity, notes)
SELECT 
    product_id,
    'RESTOCK',
    50,
    50,
    'Initial automated inventory load'
FROM products 
WHERE sku = 'PROD-EL-001';

INSERT INTO inventory_logs (product_id, transaction_type, quantity_changed, remaining_quantity, notes)
SELECT 
    product_id,
    'SALE',
    -1,
    49,
    'Order execution fulfillment'
FROM products 
WHERE sku = 'PROD-EL-001';

INSERT INTO customer_reviews (customer_id, product_id, rating, review_title, review_text, helpful_votes)
SELECT 
    c.customer_id,
    p.product_id,
    5,
    'Outstanding Smart Phone!',
    'The OLED display is absolutely gorgeous. Battery life is fantastic, and performance is snappy. Highly recommended.',
    12
FROM customers c
CROSS JOIN products p
WHERE c.email = 'john.doe@example.com' AND p.sku = 'PROD-EL-001';