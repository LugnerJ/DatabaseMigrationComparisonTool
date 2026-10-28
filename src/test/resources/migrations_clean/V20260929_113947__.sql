DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_logs;

DROP ROLE IF EXISTS migration_admin;
DROP ROLE IF EXISTS migration_analyst;

CREATE ROLE migration_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50),
    loyalty_points INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    category VARCHAR(100),
    price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    min_stock_level INTEGER DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_cost NUMERIC(12, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    payment_method VARCHAR(50),
    tracking_number VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    record_id INTEGER NOT NULL,
    changed_by VARCHAR(100) NOT NULL DEFAULT CURRENT_USER,
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value_text TEXT,
    new_value_text TEXT
);

CREATE INDEX idx_customers_email ON customers(email);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer_id ON orders(customer_id);
CREATE INDEX idx_order_items_order_id ON order_items(order_id);
CREATE INDEX idx_order_items_product_id ON order_items(product_id);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN weight_kg NUMERIC(8, 2);

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points, middle_name) 
VALUES ('John', 'Doe', 'john.doe@example.com', '123-456-7890', 120, 'Robert');

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points, middle_name) 
VALUES ('Jane', 'Smith', 'jane.smith@example.com', '987-654-3210', 340, 'Alice');

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points, middle_name) 
VALUES ('Robert', 'Johnson', 'robert.johnson@example.com', '555-123-4567', 50, NULL);

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points, middle_name) 
VALUES ('Emily', 'Williams', 'emily.williams@example.com', '555-987-6543', 890, 'Grace');

INSERT INTO customers (first_name, last_name, email, phone, loyalty_points, middle_name) 
VALUES ('Michael', 'Brown', 'michael.brown@example.com', '444-555-6666', 0, 'David');

INSERT INTO products (sku, name, description, category, price, cost_price, stock_quantity, min_stock_level, weight_kg) 
VALUES ('PROD-001', 'High-Performance Laptop', 'A powerful laptop for developers and creators.', 'Electronics', 1499.99, 950.00, 45, 5, 2.10);

INSERT INTO products (sku, name, description, category, price, cost_price, stock_quantity, min_stock_level, weight_kg) 
VALUES ('PROD-002', 'Wireless Noise-Cancelling Headphones', 'Over-ear headphones with active noise cancellation.', 'Electronics', 299.99, 150.00, 120, 15, 0.35);

INSERT INTO products (sku, name, description, category, price, cost_price, stock_quantity, min_stock_level, weight_kg) 
VALUES ('PROD-003', 'Ergonomic Office Chair', 'Adjustable office chair with lumbar support.', 'Furniture', 349.50, 180.00, 25, 5, 15.00);

INSERT INTO products (sku, name, description, category, price, cost_price, stock_quantity, min_stock_level, weight_kg) 
VALUES ('PROD-004', 'Stainless Steel Water Bottle', 'Double-wall vacuum insulated water bottle.', 'Home & Kitchen', 24.99, 8.50, 500, 50, 0.40);

INSERT INTO products (sku, name, description, category, price, cost_price, stock_quantity, min_stock_level, weight_kg) 
VALUES ('PROD-005', 'Mechanical Gaming Keyboard', 'RGB backlit keyboard with mechanical switches.', 'Electronics', 119.99, 60.00, 80, 10, 1.10);

INSERT INTO orders (customer_id, status, shipping_address, billing_address, tax_amount, shipping_cost, total_amount, payment_method) 
VALUES (1, 'Completed', '123 Elm St, Springfield', '123 Elm St, Springfield', 120.00, 15.00, 1634.98, 'Credit Card');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price) 
VALUES (1, 1, 1, 1499.99, 0.00, 1499.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price) 
VALUES (1, 4, 2, 24.99, 0.00, 49.98);

INSERT INTO orders (customer_id, status, shipping_address, billing_address, tax_amount, shipping_cost, total_amount, payment_method) 
VALUES (2, 'Shipped', '456 Oak Rd, Rivertown', '456 Oak Rd, Rivertown', 48.00, 0.00, 647.99, 'PayPal');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price) 
VALUES (2, 2, 1, 299.99, 0.00, 299.99);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price) 
VALUES (2, 3, 1, 349.50, 1.50, 348.00);

INSERT INTO audit_logs (table_name, operation, record_id, changed_by, old_value_text, new_value_text) 
VALUES ('customers', 'INSERT_MIGRATION', 1, 'migration_system', 'NULL', '{"customer_id": 1, "first_name": "John", "last_name": "Doe"}');

INSERT INTO audit_logs (table_name, operation, record_id, changed_by, old_value_text, new_value_text) 
VALUES ('customers', 'INSERT_MIGRATION', 2, 'migration_system', 'NULL', '{"customer_id": 2, "first_name": "Jane", "last_name": "Smith"}');

INSERT INTO audit_logs (table_name, operation, record_id, changed_by, old_value_text, new_value_text) 
VALUES ('products', 'INSERT_MIGRATION', 1, 'migration_system', 'NULL', '{"product_id": 1, "sku": "PROD-001", "price": 1499.99}');

INSERT INTO audit_logs (table_name, operation, record_id, changed_by, old_value_text, new_value_text) 
VALUES ('products', 'INSERT_MIGRATION', 2, 'migration_system', 'NULL', '{"product_id": 2, "sku": "PROD-002", "price": 299.99}');

GRANT ALL PRIVILEGES ON TABLE customers TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE products TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO migration_admin;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE customers_customer_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE products_product_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE orders_order_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE order_items_order_item_id_seq TO migration_admin;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_logs_log_id_seq TO migration_admin;

GRANT SELECT ON TABLE customers TO migration_analyst;
GRANT SELECT ON TABLE products TO migration_analyst;
GRANT SELECT ON TABLE orders TO migration_analyst;
GRANT SELECT ON TABLE order_items TO migration_analyst;
GRANT SELECT ON TABLE audit_logs TO migration_analyst;

DROP VIEW IF EXISTS customer_revenue_summary_view;

CREATE VIEW customer_revenue_summary_view AS
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(oi.total_price), 0.00) AS gross_revenue,
    COALESCE(SUM(oi.total_price * 0.10), 0.00) AS loyalty_calculated_value,
    CASE 
        WHEN COALESCE(SUM(oi.total_price), 0.00) > 1000 THEN 'VIP'
        WHEN COALESCE(SUM(oi.total_price), 0.00) BETWEEN 500 AND 1000 THEN 'Premium'
        ELSE 'Standard'
    END AS customer_tier,
    MAX(o.order_date) AS last_purchase_date,
    SUM(oi.quantity) AS total_items_purchased,
    ROUND(AVG(oi.total_price), 2) AS average_item_value,
    (
        SELECT p.name 
        FROM order_items oi2 
        JOIN products p ON oi2.product_id = p.product_id
        JOIN orders o2 ON oi2.order_id = o2.order_id
        WHERE o2.customer_id = c.customer_id
        GROUP BY p.name
        ORDER BY COUNT(p.name) DESC, p.name ASC
        LIMIT 1
    ) AS most_frequent_product
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email;

SELECT 
    product_id,
    sku,
    name,
    price,
    cost_price,
    (price - cost_price) AS raw_profit_margin,
    ROUND(((price - cost_price) / price) * 100, 2) AS profit_margin_percentage,
    CASE 
        WHEN ROUND(((price - cost_price) / price) * 100, 2) >= 50.00 THEN 'High Margin'
        WHEN ROUND(((price - cost_price) / price) * 100, 2) BETWEEN 25.00 AND 49.99 THEN 'Medium Margin'
        ELSE 'Low Margin'
    END AS margin_category,
    (stock_quantity * price) AS current_inventory_valuation,
    (stock_quantity * cost_price) AS current_inventory_cost,
    ((stock_quantity * price) - (stock_quantity * cost_price)) AS potential_profit,
    CURRENT_TIMESTAMP AS evaluation_time
FROM products;

UPDATE customers 
SET loyalty_points = loyalty_points + 50 
WHERE customer_id IN (
    SELECT DISTINCT customer_id 
    FROM orders 
    WHERE status = 'Completed'
);

UPDATE products 
SET stock_quantity = stock_quantity - 1 
WHERE product_id IN (
    SELECT DISTINCT product_id 
    FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    WHERE o.status = 'Pending'
);

SELECT 
    o.order_id,
    c.first_name || ' ' || c.last_name AS customer_full_name,
    o.total_amount,
    (
        SELECT SUM(quantity) 
        FROM order_items 
        WHERE order_id = o.order_id
    ) AS items_count,
    ROUND((o.total_amount - o.shipping_cost - o.tax_amount), 2) AS net_revenue
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id;