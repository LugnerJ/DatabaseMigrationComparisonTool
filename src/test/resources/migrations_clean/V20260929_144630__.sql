DROP VIEW IF EXISTS customer_revenue_summary;
DROP VIEW IF EXISTS product_sales_performance;

DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS migration_reporting_user;

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    parent_category_id INTEGER REFERENCES categories(category_id),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    quantity_in_stock INTEGER NOT NULL DEFAULT 0,
    category_id INTEGER REFERENCES categories(category_id),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_address_street VARCHAR(255) NOT NULL,
    shipping_address_city VARCHAR(100) NOT NULL,
    shipping_address_state VARCHAR(100) NOT NULL,
    shipping_address_postal_code VARCHAR(20) NOT NULL,
    shipping_address_country VARCHAR(100) NOT NULL,
    order_status VARCHAR(50) DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_cost NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    subtotal_amount NUMERIC(12, 2) NOT NULL
);

CREATE TABLE payment_transactions (
    transaction_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    payment_method VARCHAR(100) NOT NULL,
    transaction_status VARCHAR(50) NOT NULL,
    amount_charged NUMERIC(12, 2) NOT NULL,
    transaction_reference VARCHAR(255),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_log (
    log_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    change_amount INTEGER NOT NULL,
    reason VARCHAR(255),
    logged_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE orders ADD COLUMN promo_code VARCHAR(50);
ALTER TABLE products ADD COLUMN loyalty_points_reward INTEGER DEFAULT 0;

CREATE INDEX idx_products_sku ON products (sku);
CREATE INDEX idx_products_category ON products (category_id);
CREATE INDEX idx_orders_customer ON orders (customer_id);
CREATE INDEX idx_orders_status ON orders (order_status);
CREATE INDEX idx_order_items_order ON order_items (order_id);
CREATE INDEX idx_order_items_product ON order_items (product_id);
CREATE INDEX idx_payment_order ON payment_transactions (order_id);

CREATE VIEW customer_revenue_summary AS
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(DISTINCT o.order_id) AS total_orders_placed,
    COALESCE(SUM(o.total_amount), 0.00) AS lifetime_value,
    COALESCE(AVG(o.total_amount), 0.00) AS average_order_value,
    MAX(o.order_date) AS most_recent_order_date
FROM 
    customers c
LEFT JOIN 
    orders o ON c.customer_id = o.customer_id
WHERE 
    c.is_active = TRUE
GROUP BY 
    c.customer_id, c.first_name, c.last_name, c.email;

CREATE VIEW product_sales_performance AS
SELECT 
    p.product_id,
    p.product_name,
    p.sku,
    cat.category_name,
    p.price AS current_price,
    p.quantity_in_stock,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM(oi.subtotal_amount), 0.00) AS total_revenue_generated,
    COALESCE(SUM(oi.quantity * (p.price - p.cost_price)), 0.00) AS estimated_profit
FROM 
    products p
JOIN 
    categories cat ON p.category_id = cat.category_id
LEFT JOIN 
    order_items oi ON p.product_id = oi.product_id
GROUP BY 
    p.product_id, p.product_name, p.sku, cat.category_name, p.price, p.quantity_in_stock;

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, account_balance) VALUES
('John', 'Doe', 'john.doe@example.com', '555-0100', '1985-05-12', 150.00),
('Jane', 'Smith', 'jane.smith@example.com', '555-0101', '1990-09-23', 0.00),
('Alice', 'Johnson', 'alice.j@example.com', '555-0102', '1978-01-30', 500.50),
('Bob', 'Brown', 'bob.brown@example.com', '555-0103', '1982-11-15', 12.75),
('Charlie', 'Green', 'charlie.g@example.com', '555-0104', '1995-07-04', 0.00);

INSERT INTO categories (category_name, description, parent_category_id) VALUES
('Electronics', 'Gadgets, devices, and accessories', NULL),
('Computers', 'Laptops, desktops, and servers', 1),
('Smartphones', 'Mobile phones and cellular devices', 1),
('Apparel', 'Clothing, shoes, and wearable items', NULL),
('Footwear', 'Shoes, boots, and sneakers', 4);

INSERT INTO products (product_name, sku, description, price, cost_price, quantity_in_stock, category_id, loyalty_points_reward) VALUES
('Quantum Laptop Pro', 'LAP-QNT-001', 'High-performance developer laptop with 32GB RAM.', 1499.99, 950.00, 50, 2, 100),
('LiteBook Air', 'LAP-LIT-002', 'Ultra-thin, lightweight laptop for daily use.', 899.99, 600.00, 120, 2, 50),
('Phablet Nexus X', 'PHN-NEX-005', '6.5-inch smartphone with OLED display and triple camera.', 699.99, 420.00, 80, 3, 40),
('Sonic Bud Pro', 'ACC-SNC-009', 'Active noise cancelling wireless earbuds.', 149.99, 75.00, 300, 1, 10),
('TrailBlazer Run Shoes', 'SHS-TBL-101', 'All-terrain outdoor running shoes.', 120.00, 55.00, 150, 5, 5);

INSERT INTO orders (customer_id, order_date, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_postal_code, shipping_address_country, order_status, total_amount, tax_amount, shipping_cost, promo_code) VALUES
(1, '2023-10-01 10:15:30', '123 Pine St', 'Seattle', 'WA', '98101', 'USA', 'Delivered', 1674.98, 150.00, 24.99, 'WELCOME10'),
(2, '2023-10-02 14:22:11', '456 Oak Ave', 'Portland', 'OR', '97201', 'USA', 'Shipped', 149.99, 0.00, 0.00, NULL),
(3, '2023-10-03 09:05:00', '789 Maple Rd', 'San Francisco', 'CA', '94102', 'USA', 'Pending', 1819.98, 110.00, 10.00, 'FALL23'),
(4, '2023-10-04 16:45:18', '101 Cedar Ln', 'Austin', 'TX', '78701', 'USA', 'Processing', 819.99, 80.00, 40.00, NULL);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, subtotal_amount) VALUES
(1, 1, 1, 1499.99, 0.00, 1499.99),
(1, 4, 1, 149.99, 0.00, 149.99),
(2, 4, 1, 149.99, 0.00, 149.99),
(3, 1, 1, 1499.99, 0.00, 1499.99),
(3, 5, 2, 120.00, 20.00, 220.00),
(4, 3, 1, 699.99, 0.00, 699.99);

INSERT INTO payment_transactions (order_id, payment_method, transaction_status, amount_charged, transaction_reference) VALUES
(1, 'Credit Card', 'Completed', 1674.98, 'TXN-99882211'),
(2, 'Store Credit', 'Completed', 149.99, 'TXN-44551100'),
(3, 'PayPal', 'Pending', 1819.98, 'TXN-77663322');

INSERT INTO inventory_log (product_id, change_amount, reason) VALUES
(1, -1, 'Order #1 sale'),
(4, -1, 'Order #1 sale'),
(4, -1, 'Order #2 sale'),
(1, -1, 'Order #3 sale'),
(5, -2, 'Order #3 sale'),
(3, -1, 'Order #4 sale'),
(1, 10, 'Restock from supplier XYZ');

REVOKE ALL ON SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE payment_transactions TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_log TO migration_app_user;

GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE payment_transactions_transaction_id_seq TO migration_app_user;
GRANT USAGE, SELECT ON SEQUENCE inventory_log_log_id_seq TO migration_app_user;

GRANT SELECT ON TABLE customers TO migration_reporting_user;
GRANT SELECT ON TABLE categories TO migration_reporting_user;
GRANT SELECT ON TABLE products TO migration_reporting_user;
GRANT SELECT ON TABLE orders TO migration_reporting_user;
GRANT SELECT ON TABLE order_items TO migration_reporting_user;
GRANT SELECT ON TABLE customer_revenue_summary TO migration_reporting_user;
GRANT SELECT ON TABLE product_sales_performance TO migration_reporting_user;