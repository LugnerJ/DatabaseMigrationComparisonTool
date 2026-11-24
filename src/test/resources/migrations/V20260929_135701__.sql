DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS product_sales_analytics;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS customer_profiles;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP ROLE IF EXISTS migration_backend_user;
DROP ROLE IF EXISTS migration_analytics_user;

CREATE ROLE migration_backend_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_analytics_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    birth_date DATE,
    status VARCHAR(50) DEFAULT 'ACTIVE',
    loyalty_tier VARCHAR(20) DEFAULT 'BRONZE',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_profiles (
    customer_id BIGINT PRIMARY KEY REFERENCES customers(customer_id) ON DELETE CASCADE,
    bio TEXT,
    loyalty_points INTEGER DEFAULT 0,
    preferred_language VARCHAR(10) DEFAULT 'en',
    newsletter_subscribed BOOLEAN DEFAULT TRUE,
    last_login_at TIMESTAMP WITHOUT TIME ZONE,
    street_address VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 10,
    category VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PENDING',
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    delivery_address VARCHAR(500),
    estimated_delivery_date DATE
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00
);

CREATE TABLE inventory_logs (
    log_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity_changed INTEGER NOT NULL,
    reason VARCHAR(255) NOT NULL,
    logged_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE VIEW customer_order_summary AS
SELECT 
    c.customer_id,
    c.first_name || ' ' || c.last_name AS full_name,
    c.email,
    cp.loyalty_points,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.total_amount), 0.00) AS total_spent,
    COALESCE(AVG(o.total_amount), 0.00) AS average_order_value,
    MAX(o.order_date) AS last_order_date,
    CASE 
        WHEN COUNT(o.order_id) >= 10 AND SUM(o.total_amount) >= 1000.00 THEN 'VIP Platinum'
        WHEN COUNT(o.order_id) >= 5 OR SUM(o.total_amount) >= 500.00 THEN 'VIP Gold'
        ELSE 'Standard'
    END AS dynamic_customer_tier,
    (
        SELECT p.name 
        FROM order_items oi
        JOIN orders o2 ON oi.order_id = o2.order_id
        JOIN products p ON oi.product_id = p.product_id
        WHERE o2.customer_id = c.customer_id
        GROUP BY p.product_id, p.name
        ORDER BY COUNT(oi.order_item_id) DESC, SUM(oi.quantity) DESC
        LIMIT 1
    ) AS most_purchased_product
FROM customers c
LEFT JOIN customer_profiles cp ON c.customer_id = cp.customer_id
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email, cp.loyalty_points;

CREATE VIEW product_sales_analytics AS
SELECT 
    p.product_id,
    p.sku,
    p.name AS product_name,
    p.category,
    p.price AS current_retail_price,
    p.cost_price,
    (p.price - p.cost_price) AS unit_margin,
    ((p.price - p.cost_price) / NULLIF(p.price, 0)) * 100 AS margin_percentage,
    p.stock_quantity,
    COALESCE(SUM(oi.quantity), 0) AS units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS gross_revenue,
    COALESCE(SUM(oi.quantity * (oi.unit_price - oi.discount_amount)), 0.00) AS net_revenue,
    COALESCE(SUM(oi.quantity * p.cost_price), 0.00) AS total_cost_of_goods_sold,
    COALESCE(SUM(oi.quantity * (oi.unit_price - oi.discount_amount)), 0.00) - COALESCE(SUM(oi.quantity * p.cost_price), 0.00) AS total_profit,
    CASE 
        WHEN p.stock_quantity = 0 THEN 'OUT OF STOCK'
        WHEN p.stock_quantity <= p.reorder_level THEN 'REORDER REQUIRED'
        ELSE 'HEALTHY'
    END AS stock_status,
    CASE
        WHEN COALESCE(SUM(oi.quantity), 0) > 100 THEN 'BEST SELLER'
        WHEN COALESCE(SUM(oi.quantity), 0) > 50 THEN 'HIGH DEMAND'
        WHEN COALESCE(SUM(oi.quantity), 0) > 10 THEN 'MODERATE DEMAND'
        ELSE 'LOW DEMAND'
    END AS demand_classification
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.sku, p.name, p.category, p.price, p.cost_price, p.stock_quantity, p.reorder_level;

INSERT INTO customers (email, first_name, last_name, birth_date, status, loyalty_tier) VALUES
('john.doe@example.com', 'John', 'Doe', '1985-05-15', 'ACTIVE', 'GOLD'),
('jane.smith@example.com', 'Jane', 'Smith', '1990-09-20', 'ACTIVE', 'PLATINUM'),
('bob.johnson@example.com', 'Bob', 'Johnson', '1978-12-02', 'ACTIVE', 'BRONZE'),
('alice.williams@example.com', 'Alice', 'Williams', '1995-03-12', 'ACTIVE', 'SILVER'),
('charlie.brown@example.com', 'Charlie', 'Brown', '2000-01-01', 'SUSPENDED', 'BRONZE');

INSERT INTO customer_profiles (customer_id, bio, loyalty_points, preferred_language, newsletter_subscribed, last_login_at, street_address, city, postal_code, country) VALUES
(1, 'Tech enthusiast and avid reader.', 150, 'en', TRUE, TIMESTAMP '2023-10-25 14:30:00', '123 Main St', 'Boston', '02108', 'USA'),
(2, 'Fitness coach and traveler.', 450, 'en', TRUE, TIMESTAMP '2023-10-26 09:15:00', '456 Oak Ave', 'San Francisco', '94102', 'USA'),
(3, 'Gardening lover.', 10, 'en', FALSE, TIMESTAMP '2023-10-20 18:45:00', '789 Pine Rd', 'Seattle', '98101', 'USA'),
(4, 'Musician and coffee lover.', 75, 'fr', TRUE, TIMESTAMP '2023-10-26 11:00:00', '101 Maple Blvd', 'Montreal', 'H2W 1Y8', 'Canada'),
(5, 'Casual gamer.', 0, 'en', FALSE, TIMESTAMP '2023-09-15 08:00:00', '202 Elm St', 'Austin', '78701', 'USA');

INSERT INTO products (sku, name, description, price, cost_price, stock_quantity, reorder_level, category, is_active) VALUES
('PROD-LAPTOP-01', 'Quantum X1 Laptop', 'High performance laptop with 16GB RAM and 512GB SSD', 1299.99, 850.00, 50, 5, 'Electronics', TRUE),
('PROD-PHONE-02', 'Apex Pro Smartphone', '6.5 inch display, triple camera setup, 128GB', 899.99, 600.00, 120, 15, 'Electronics', TRUE),
('PROD-HEADPHONE-03', 'AcousticWave Wireless Headphones', 'Active noise cancelling over-ear headphones', 199.99, 110.00, 200, 25, 'Audio', TRUE),
('PROD-KEYBOARD-04', 'ClickyKeys Mechanical Keyboard', 'RGB backlit, tactile switches', 89.99, 45.00, 8, 10, 'Accessories', TRUE),
('PROD-MOUSE-05', 'PrecisionTrack Wireless Mouse', 'Ergonomic design with high DPI sensor', 49.99, 20.00, 300, 50, 'Accessories', TRUE);

INSERT INTO orders (customer_id, order_date, status, shipping_cost, tax_amount, total_amount, delivery_address, estimated_delivery_date) VALUES
(1, TIMESTAMP '2023-10-01 10:00:00', 'DELIVERED', 15.00, 105.20, 1420.19, '123 Main St, Boston, MA 02108, USA', '2023-10-05'),
(1, TIMESTAMP '2023-10-24 15:30:00', 'SHIPPED', 5.00, 4.45, 59.44, '123 Main St, Boston, MA 02108, USA', '2023-10-28'),
(2, TIMESTAMP '2023-10-15 14:00:00', 'DELIVERED', 0.00, 89.10, 1189.08, '456 Oak Ave, San Francisco, CA 94102, USA', '2023-10-18'),
(3, TIMESTAMP '2023-10-20 16:30:00', 'PENDING', 9.99, 4.50, 64.48, '789 Pine Rd, Seattle, WA 98101, USA', '2023-10-25'),
(4, TIMESTAMP '2023-10-26 09:00:00', 'PROCESSING', 12.50, 24.30, 326.78, '101 Maple Blvd, Montreal, QC H2W 1Y8, Canada', '2023-11-01');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount) VALUES
(1, 1, 1, 1299.99, 0.00),
(1, 5, 2, 49.99, 10.00),
(2, 5, 1, 49.99, 0.00),
(3, 2, 1, 899.99, 0.00),
(3, 3, 1, 199.99, 0.00),
(4, 5, 1, 49.99, 0.00),
(5, 3, 1, 199.99, 0.00),
(5, 4, 1, 89.99, 0.00);

INSERT INTO inventory_logs (product_id, quantity_changed, reason, logged_at) VALUES
(1, -1, 'Order #1 Fulfillment', TIMESTAMP '2023-10-01 10:05:00'),
(5, -2, 'Order #1 Fulfillment', TIMESTAMP '2023-10-01 10:05:00'),
(5, -1, 'Order #2 Fulfillment', TIMESTAMP '2023-10-24 15:35:00'),
(2, -1, 'Order #3 Fulfillment', TIMESTAMP '2023-10-15 14:05:00'),
(3, -1, 'Order #3 Fulfillment', TIMESTAMP '2023-10-15 14:05:00'),
(5, -1, 'Order #4 Fulfillment', TIMESTAMP '2023-10-20 16:35:00'),
(3, -1, 'Order #5 Fulfillment', TIMESTAMP '2023-10-26 09:05:00'),
(4, -1, 'Order #5 Fulfillment', TIMESTAMP '2023-10-26 09:05:00'),
(4, 50, 'Restock from Supplier', TIMESTAMP '2023-10-26 12:00:00');

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM public;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM public;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO migration_backend_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customer_profiles TO migration_backend_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO migration_backend_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO migration_backend_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO migration_backend_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_logs TO migration_backend_user;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_backend_user;

GRANT SELECT ON TABLE customers TO migration_analytics_user;
GRANT SELECT ON TABLE customer_profiles TO migration_analytics_user;
GRANT SELECT ON TABLE products TO migration_analytics_user;
GRANT SELECT ON TABLE orders TO migration_analytics_user;
GRANT SELECT ON TABLE order_items TO migration_analytics_user;
GRANT SELECT ON TABLE inventory_logs TO migration_analytics_user;
GRANT SELECT ON TABLE customer_order_summary TO migration_analytics_user;
GRANT SELECT ON TABLE product_sales_analytics TO migration_analytics_user;