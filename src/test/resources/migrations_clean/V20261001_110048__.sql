DROP VIEW IF EXISTS sales_summary_view;
DROP VIEW IF EXISTS customer_value_view;
DROP TABLE IF EXISTS migration_audit_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS shipping_addresses;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_analyst;
DROP USER IF EXISTS migration_app;

CREATE USER migration_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL CHECK (price >= 0),
    stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    sku VARCHAR(100) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipping_addresses (
    address_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    street_address TEXT NOT NULL,
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_default BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    shipping_address_id INT REFERENCES shipping_addresses(address_id),
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending' CHECK (status IN ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled')),
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00 CHECK (total_amount >= 0)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0),
    discount NUMERIC(5, 2) DEFAULT 0.00 CHECK (discount >= 0.00 AND discount <= 100.00)
);

CREATE TABLE payment_transactions (
    transaction_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    amount NUMERIC(12, 2) NOT NULL CHECK (amount >= 0),
    payment_method VARCHAR(50) NOT NULL,
    status VARCHAR(50) NOT NULL CHECK (status IN ('Success', 'Failed', 'Refunded', 'Pending')),
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE migration_audit_log (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100) NOT NULL,
    event_description TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO categories (name, description) VALUES
('Electronics', 'Gadgets, devices, and computing equipment'),
('Home & Kitchen', 'Appliances, cookware, and home decor items'),
('Apparel', 'Clothing, footwear, and fashion accessories'),
('Books', 'Physical and electronic books across genres');

INSERT INTO customers (first_name, last_name, email, phone) VALUES
('John', 'Doe', 'john.doe@example.com', '1-555-0192'),
('Jane', 'Smith', 'jane.smith@example.com', '1-555-0193'),
('Alice', 'Johnson', 'alice.johnson@example.com', '1-555-0194'),
('Bob', 'Brown', 'bob.brown@example.com', '1-555-0195');

INSERT INTO products (category_id, name, description, price, stock_quantity, sku) VALUES
(1, 'SuperPhone X', 'Flagship smartphone with next-gen processor', 999.99, 150, 'PH-SPX-001'),
(1, 'NoiseCancelling Headphones', 'Over-ear headphones with active noise cancelling', 249.99, 300, 'HP-NC-002'),
(2, 'Smart Blender Pro', 'High speed blender with custom smart presets', 129.50, 80, 'HB-SBP-003'),
(3, 'Classic Denim Jacket', 'Unisex premium denim jacket', 79.90, 200, 'AP-CDJ-004'),
(4, 'Database Systems Design', 'Comprehensive guide to advanced databases', 59.95, 50, 'BK-DSD-005');

INSERT INTO shipping_addresses (customer_id, street_address, city, state_province, postal_code, country, is_default) VALUES
(1, '123 Pine St', 'Seattle', 'WA', '98101', 'USA', TRUE),
(2, '456 Oak Ave', 'Portland', 'OR', '97201', 'USA', TRUE),
(3, '789 Maple Rd', 'San Francisco', 'CA', '94102', 'USA', TRUE),
(4, '101 Birch Ln', 'Austin', 'TX', '78701', 'USA', TRUE);

INSERT INTO orders (customer_id, shipping_address_id, order_date, status, total_amount) VALUES
(1, 1, CURRENT_TIMESTAMP - INTERVAL '10 days', 'Delivered', 1249.98),
(2, 2, CURRENT_TIMESTAMP - INTERVAL '5 days', 'Shipped', 249.99),
(3, 3, CURRENT_TIMESTAMP - INTERVAL '2 days', 'Processing', 189.45),
(4, 4, CURRENT_TIMESTAMP - INTERVAL '1 day', 'Pending', 79.90);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount) VALUES
(1, 1, 1, 999.99, 0.00),
(1, 2, 1, 249.99, 0.00),
(2, 2, 1, 249.99, 0.00),
(3, 3, 1, 129.50, 0.00),
(3, 5, 1, 59.95, 0.00),
(4, 4, 1, 79.90, 0.00);

INSERT INTO payment_transactions (order_id, amount, payment_method, status) VALUES
(1, 1249.98, 'Credit Card', 'Success'),
(2, 249.99, 'PayPal', 'Success'),
(3, 189.45, 'Credit Card', 'Pending'),
(4, 79.90, 'Debit Card', 'Success');

CREATE VIEW customer_value_view AS
SELECT
    c.customer_id,
    UPPER(c.last_name) || ', ' || c.first_name AS full_name,
    c.email,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(oi.quantity * oi.unit_price * (1.0 - (oi.discount / 100.0))), 0.00) AS net_revenue,
    AVG(COALESCE(oi.quantity * oi.unit_price * (1.0 - (oi.discount / 100.0)), 0.00)) AS average_order_item_value,
    CASE
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price * (1.0 - (oi.discount / 100.0))), 0.00) >= 1000.00 THEN 'Gold Tier Customer'
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price * (1.0 - (oi.discount / 100.0))), 0.00) >= 200.00 THEN 'Silver Tier Customer'
        ELSE 'Bronze Tier Customer'
    END AS customer_segmentation,
    MAX(o.order_date) AS most_recent_purchase
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email;

CREATE VIEW sales_summary_view AS
SELECT
    cat.name AS category_name,
    p.name AS product_name,
    p.price AS current_unit_price,
    SUM(oi.quantity) AS total_quantity_sold,
    SUM(oi.quantity * oi.unit_price) AS gross_revenue,
    SUM(oi.quantity * oi.unit_price * (oi.discount / 100.0)) AS total_discounts_applied,
    SUM(oi.quantity * oi.unit_price * (1.0 - (oi.discount / 100.0))) AS net_revenue,
    CASE 
        WHEN SUM(oi.quantity) IS NULL THEN 'No Sales Record'
        WHEN SUM(oi.quantity) > 100 THEN 'High Velocity Product'
        ELSE 'Standard Velocity Product'
    END AS sales_performance_tag
FROM products p
JOIN categories cat ON p.category_id = cat.category_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY cat.name, p.name, p.price;

ALTER TABLE customers ADD COLUMN last_login_at TIMESTAMP DEFAULT NULL;
ALTER TABLE products ADD COLUMN discount_eligibility_flag BOOLEAN DEFAULT TRUE;

INSERT INTO migration_audit_log (event_type, event_description) VALUES
('SCHEMA_UPGRADE', 'Created tables: customers, categories, products, shipping_addresses, orders, order_items, payment_transactions, migration_audit_log.'),
('SECURITY_UPDATE', 'Created database roles: migration_analyst and migration_app with configured system access privileges.'),
('VIEW_CREATION', 'Configured Analytical Views: customer_value_view, sales_summary_view for real-time aggregation.');

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_analyst;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_app;

GRANT SELECT ON customer_value_view TO migration_analyst;
GRANT SELECT ON sales_summary_view TO migration_analyst;