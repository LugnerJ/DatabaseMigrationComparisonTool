DROP TABLE IF EXISTS sales_performance_report;
DROP TABLE IF EXISTS audit_trail;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    date_of_birth DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    loyalty_points INTEGER DEFAULT 0,
    customer_metadata JSONB DEFAULT '{}'::jsonb
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER DEFAULT 0,
    is_available BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    complex_hash VARCHAR(64) DEFAULT NULL
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    billing_address TEXT,
    discount_code VARCHAR(50),
    discount_amount NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    subtotal NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE inventory_log (
    log_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    transaction_type VARCHAR(20) NOT NULL,
    quantity_changed INTEGER NOT NULL,
    previous_quantity INTEGER NOT NULL,
    new_quantity INTEGER NOT NULL,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER
);

CREATE TABLE audit_trail (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id BIGINT NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE TABLE sales_performance_report (
    report_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT,
    product_name VARCHAR(255),
    total_quantity_sold BIGINT,
    gross_revenue NUMERIC(15, 2),
    average_discount_percentage NUMERIC(5, 2),
    net_revenue NUMERIC(15, 2),
    calculated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO customers (first_name, last_name, email, date_of_birth, loyalty_points, customer_metadata) 
VALUES
('John', 'Doe', 'john.doe@example.com', '1985-05-15', 120, '{"preferred_channel": "email", "segments": ["tech", "early_adopter"]}'::jsonb),
('Jane', 'Smith', 'jane.smith@example.com', '1990-08-22', 450, '{"preferred_channel": "sms", "segments": ["lifestyle", "VIP"]}'::jsonb),
('Robert', 'Johnson', 'robert.j@example.com', '1978-11-02', 50, '{"preferred_channel": "email", "segments": ["budget"]}'::jsonb),
('Emily', 'Davis', 'emily.d@example.com', '1995-03-30', 230, '{"preferred_channel": "push", "segments": ["students", "fashion"]}'::jsonb),
('Michael', 'Brown', 'michael.b@example.com', '1982-12-12', 0, '{"preferred_channel": "email", "segments": []}'::jsonb);

INSERT INTO products (sku, product_name, description, price, cost_price, stock_quantity, is_available) 
VALUES
('PROD-NK-001', 'Nike Air Max', 'Premium running shoes with air cushioning', 129.99, 65.00, 150, TRUE),
('PROD-AD-002', 'Adidas UltraBoost', 'High-performance running shoes with boost sole', 179.99, 90.00, 120, TRUE),
('PROD-AP-003', 'iPhone 15 Pro', 'Latest model with titanium body and A17 chip', 999.99, 600.00, 50, TRUE),
('PROD-SS-004', 'Samsung Galaxy S24', 'Flagship Android smartphone with AI capabilities', 899.99, 520.00, 45, TRUE),
('PROD-DE-005', 'Dell XPS 13', 'Ultra-thin laptop with OLED infinity-edge display', 1199.99, 800.00, 30, TRUE),
('PROD-HP-006', 'HP Spectre x360', 'Convertible 2-in-1 laptop with stylus support', 1099.99, 750.00, 25, TRUE),
('PROD-SO-007', 'Sony WH-1000XM5', 'Industry-leading noise cancelling wireless headphones', 349.99, 180.00, 80, TRUE),
('PROD-BO-008', 'Bose QuietComfort Ultra', 'Immersive audio noise cancelling headphones', 379.99, 200.00, 75, TRUE),
('PROD-AP-009', 'Apple Watch Series 9', 'Smartwatch with advanced health sensors', 399.99, 220.00, 60, TRUE),
('PROD-GA-010', 'Garmin Fenix 7', 'Multisport GPS watch for outdoor athletes', 649.99, 400.00, 40, TRUE);

INSERT INTO orders (customer_id, order_date, status, total_amount, tax_amount, shipping_address, billing_address, discount_code, discount_amount)
SELECT
    c.customer_id,
    CURRENT_TIMESTAMP - (INTERVAL '1 day' * (random() * 30)::integer) - (INTERVAL '1 hour' * (random() * 24)::integer),
    CASE
        WHEN (random() * 10)::integer < 2 THEN 'Pending'
        WHEN (random() * 10)::integer < 5 THEN 'Processing'
        WHEN (random() * 10)::integer < 8 THEN 'Shipped'
        ELSE 'Delivered'
    END,
    0.00,
    0.00,
    'Street No ' || (random() * 500)::integer::text || ', Springfield, OR ' || (97000 + (random() * 999)::integer)::text,
    'Street No ' || (random() * 500)::integer::text || ', Springfield, OR ' || (97000 + (random() * 999)::integer)::text,
    CASE WHEN (random() * 10)::integer > 7 THEN 'SAVE10' ELSE NULL END,
    0.00
FROM customers c, generate_series(1, 3);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, subtotal, discount_applied)
SELECT
    o.order_id,
    p.product_id,
    ((random() * 3)::integer + 1) AS quantity,
    p.price,
    0.00,
    0.00
FROM orders o
JOIN products p ON p.product_id = ((o.order_id * 3 + 1) % 10) + 1;

UPDATE order_items
SET
    discount_applied = CASE
        WHEN order_id % 2 = 0 THEN ROUND((unit_price * quantity * 0.10)::numeric, 2)
        ELSE 0.00
    END,
    subtotal = ROUND((unit_price * quantity)::numeric, 2) - CASE
        WHEN order_id % 2 = 0 THEN ROUND((unit_price * quantity * 0.10)::numeric, 2)
        ELSE 0.00
    END;

UPDATE orders o
SET
    discount_amount = CASE
        WHEN o.discount_code = 'SAVE10' THEN ROUND((COALESCE((
            SELECT SUM(oi.subtotal)
            FROM order_items oi
            WHERE oi.order_id = o.order_id
        ), 0.00) * 0.10)::numeric, 2)
        ELSE 0.00
    END,
    total_amount = COALESCE((
        SELECT SUM(oi.subtotal)
        FROM order_items oi
        WHERE oi.order_id = o.order_id
    ), 0.00) - CASE
        WHEN o.discount_code = 'SAVE10' THEN ROUND((COALESCE((
            SELECT SUM(oi.subtotal)
            FROM order_items oi
            WHERE oi.order_id = o.order_id
        ), 0.00) * 0.10)::numeric, 2)
        ELSE 0.00
    END,
    tax_amount = ROUND((COALESCE((
        SELECT SUM(oi.subtotal)
        FROM order_items oi
        WHERE oi.order_id = o.order_id
    ), 0.00) * 0.0825)::numeric, 2);

UPDATE products
SET complex_hash = md5(product_name || sku || price::text || cost_price::text);

INSERT INTO inventory_log (product_id, transaction_type, quantity_changed, previous_quantity, new_quantity, changed_by)
SELECT
    p.product_id,
    CASE WHEN (p.product_id % 2 = 0) THEN 'STOCK_IN' ELSE 'STOCK_OUT' END,
    CASE WHEN (p.product_id % 2 = 0) THEN 50 ELSE -20 END,
    p.stock_quantity,
    p.stock_quantity + (CASE WHEN (p.product_id % 2 = 0) THEN 50 ELSE -20 END),
    'migration_system'
FROM products p;

UPDATE customers c
SET loyalty_points = COALESCE(c.loyalty_points, 0) + COALESCE((
    SELECT CAST(SUM(o.total_amount) / 10 AS INTEGER)
    FROM orders o
    WHERE o.customer_id = c.customer_id
), 0)
WHERE c.is_active = TRUE;

INSERT INTO sales_performance_report (product_id, product_name, total_quantity_sold, gross_revenue, average_discount_percentage, net_revenue)
SELECT
    p.product_id,
    p.product_name,
    COALESCE(SUM(oi.quantity), 0) AS total_quantity_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS gross_revenue,
    CASE
        WHEN SUM(oi.quantity * oi.unit_price) > 0
        THEN ROUND((SUM(oi.discount_applied) / SUM(oi.quantity * oi.unit_price) * 100)::numeric, 2)
        ELSE 0.00
    END AS average_discount_percentage,
    COALESCE(SUM(oi.subtotal), 0.00) AS net_revenue
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name;

INSERT INTO audit_trail (table_name, operation_type, record_id, old_values, new_values, ip_address)
VALUES
('customers', 'INSERT', 1, NULL, '{"customer_id": 1, "email": "john.doe@example.com"}'::jsonb, '192.168.1.100'),
('customers', 'INSERT', 2, NULL, '{"customer_id": 2, "email": "jane.smith@example.com"}'::jsonb, '192.168.1.101'),
('products', 'UPDATE', 3, '{"price": 999.99}'::jsonb, '{"price": 1049.99}'::jsonb, '127.0.0.1'),
('orders', 'INSERT', 1, NULL, '{"order_id": 1, "customer_id": 1, "total": 259.98}'::jsonb, '10.0.0.15');

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE customers ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE products ADD COLUMN warranty_months INTEGER DEFAULT 12;
ALTER TABLE orders ADD COLUMN estimated_delivery_date TIMESTAMP WITH TIME ZONE;

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

GRANT SELECT ON customers TO app_reader;
GRANT SELECT ON products TO app_reader;
GRANT SELECT ON orders TO app_reader;
GRANT SELECT ON order_items TO app_reader;
GRANT SELECT ON inventory_log TO app_reader;
GRANT SELECT ON audit_trail TO app_reader;
GRANT SELECT ON sales_performance_report TO app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_log TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_trail TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON sales_performance_report TO app_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;