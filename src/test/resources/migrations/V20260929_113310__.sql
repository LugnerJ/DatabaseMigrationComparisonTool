DROP VIEW IF EXISTS customer_lifetime_value_summary;
DROP VIEW IF EXISTS product_sales_performance;
DROP VIEW IF EXISTS financial_quarterly_report;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS discounts;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS shop_admin;
DROP USER IF EXISTS shop_analyst;
DROP USER IF EXISTS shop_api;

CREATE USER shop_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER shop_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER shop_api WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSON
);

CREATE TABLE discounts (
    discount_id SERIAL PRIMARY KEY,
    code VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    discount_percent NUMERIC(5, 2) NOT NULL,
    active_from TIMESTAMP WITH TIME ZONE NOT NULL,
    active_to TIMESTAMP WITH TIME ZONE NOT NULL,
    max_uses INTEGER,
    current_uses INTEGER DEFAULT 0
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    is_taxable BOOLEAN DEFAULT TRUE,
    weight_grams INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT UNIQUE NOT NULL REFERENCES products(product_id),
    quantity_available INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    warehouse_location VARCHAR(100),
    last_stocked_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    discount_id INTEGER REFERENCES discounts(discount_id),
    status VARCHAR(50) NOT NULL DEFAULT 'pending',
    total_tax NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_shipping NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_discount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL,
    shipping_address_street VARCHAR(255) NOT NULL,
    shipping_address_city VARCHAR(100) NOT NULL,
    shipping_address_state VARCHAR(100),
    shipping_address_zip VARCHAR(20) NOT NULL,
    shipping_address_country VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00,
    tax_applied NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE reviews (
    review_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    rating INTEGER NOT NULL,
    title VARCHAR(255),
    comment TEXT,
    is_verified_purchase BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100) NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'label_created',
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE payment_transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    gateway VARCHAR(100) NOT NULL,
    charge_id VARCHAR(255) NOT NULL,
    amount NUMERIC(12, 2) NOT NULL,
    currency VARCHAR(3) NOT NULL DEFAULT 'USD',
    status VARCHAR(50) NOT NULL,
    error_message TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action VARCHAR(50) NOT NULL,
    record_id BIGINT NOT NULL,
    old_values JSON,
    new_values JSON,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE VIEW customer_lifetime_value_summary AS
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(o.total_price), 0.00) AS total_spent,
    COALESCE(AVG(o.total_price), 0.00) AS average_order_value,
    MAX(o.created_at) AS last_order_date,
    MIN(o.created_at) AS first_order_date,
    EXTRACT(DAY FROM (MAX(o.created_at) - MIN(o.created_at))) AS customer_lifespan_days,
    CASE 
        WHEN COALESCE(SUM(o.total_price), 0.00) >= 1000.00 THEN 'VIP Platinum'
        WHEN COALESCE(SUM(o.total_price), 0.00) >= 500.00 THEN 'VIP Gold'
        WHEN COALESCE(SUM(o.total_price), 0.00) >= 100.00 THEN 'Regular'
        ELSE 'New'
    END AS customer_tier
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email;

CREATE VIEW product_sales_performance AS
SELECT 
    p.product_id,
    p.sku,
    p.name AS product_name,
    p.price AS current_price,
    COALESCE(i.quantity_available, 0) AS stock_available,
    COALESCE(SUM(oi.quantity), 0) AS units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS gross_revenue,
    COALESCE(SUM(oi.discount_applied), 0.00) AS total_discounts_given,
    COALESCE(SUM((oi.quantity * oi.unit_price) - oi.discount_applied), 0.00) AS net_revenue,
    COUNT(DISTINCT r.review_id) AS total_reviews,
    ROUND(COALESCE(AVG(r.rating), 0.0), 2) AS average_rating
FROM products p
LEFT JOIN inventory i ON p.product_id = i.product_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN reviews r ON p.product_id = r.product_id
GROUP BY p.product_id, p.sku, p.name, p.price, i.quantity_available;

CREATE VIEW financial_quarterly_report AS
WITH quarterly_sales AS (
    SELECT 
        EXTRACT(YEAR FROM o.created_at) AS sales_year,
        EXTRACT(QUARTER FROM o.created_at) AS sales_quarter,
        COUNT(DISTINCT o.order_id) AS total_orders,
        SUM(o.total_price) AS gross_sales,
        SUM(o.total_tax) AS collected_tax,
        SUM(o.total_shipping) AS collected_shipping,
        SUM(o.total_discount) AS given_discounts,
        SUM(o.total_price - o.total_tax - o.total_shipping) AS net_sales
    FROM orders o
    GROUP BY EXTRACT(YEAR FROM o.created_at), EXTRACT(QUARTER FROM o.created_at)
),
quarterly_refunds AS (
    SELECT 
        EXTRACT(YEAR FROM pt.created_at) AS refund_year,
        EXTRACT(QUARTER FROM pt.created_at) AS refund_quarter,
        SUM(pt.amount) AS total_refunded
    FROM payment_transactions pt
    WHERE pt.status = 'refunded'
    GROUP BY EXTRACT(YEAR FROM pt.created_at), EXTRACT(QUARTER FROM pt.created_at)
)
SELECT 
    qs.sales_year,
    qs.sales_quarter,
    qs.total_orders,
    qs.gross_sales,
    qs.collected_tax,
    qs.collected_shipping,
    qs.given_discounts,
    qs.net_sales,
    COALESCE(qr.total_refunded, 0.00) AS total_refunded,
    (qs.net_sales - COALESCE(qr.total_refunded, 0.00)) AS actual_revenue
FROM quarterly_sales qs
LEFT JOIN quarterly_refunds qr 
    ON qs.sales_year = qr.refund_year 
    AND qs.sales_quarter = qr.refund_quarter;

INSERT INTO customers (first_name, last_name, email, phone, is_active, metadata) VALUES
('John', 'Doe', 'john.doe@example.com', '+15550100', true, '{"source": "organic", "segment": "retail"}'),
('Jane', 'Smith', 'jane.smith@example.com', '+15550101', true, '{"source": "referral", "segment": "wholesale"}'),
('Alice', 'Johnson', 'alice.johnson@example.com', '+15550102', true, '{"source": "google_ads", "segment": "retail"}'),
('Bob', 'Brown', 'bob.brown@example.com', '+15550103', false, '{"source": "direct", "segment": "dormant"}'),
('Charlie', 'Green', 'charlie.green@example.com', '+15550104', true, '{"source": "newsletter", "segment": "retail"}');

INSERT INTO discounts (code, description, discount_percent, active_from, active_to, max_uses, current_uses) VALUES
('WELCOME10', '10% off for new customers', 10.00, CURRENT_TIMESTAMP - INTERVAL '10 days', CURRENT_TIMESTAMP + INTERVAL '30 days', 500, 3),
('SUMMER25', '25% off summer collection', 25.00, CURRENT_TIMESTAMP - INTERVAL '30 days', CURRENT_TIMESTAMP - INTERVAL '1 day', 100, 100),
('VIPBLACK', 'Black Friday VIP early access 30% off', 30.00, CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP + INTERVAL '5 days', 50, 1);

INSERT INTO products (sku, name, description, price, compare_at_price, is_taxable, weight_grams) VALUES
('PROD-TSHIRT-001', 'Classic Cotton T-Shirt', '100% premium cotton t-shirt in black.', 24.99, 29.99, true, 200),
('PROD-JEANS-002', 'Slim Fit Denim Jeans', 'Sturdy and flexible slim fit blue jeans.', 59.99, 79.99, true, 650),
('PROD-HOODIE-003', 'Cozy Fleece Hoodie', 'Warm fleece pullover hoodie with front pocket.', 45.00, NULL, true, 800),
('PROD-SOCKS-004', 'Bamboo Crew Socks (3-Pack)', 'Eco-friendly and breathable bamboo socks.', 14.99, 19.99, true, 100),
('PROD-JACKET-005', 'Water-Resistant Windbreaker', 'Lightweight outdoor windbreaker jacket.', 89.99, 110.00, true, 450);

INSERT INTO inventory (product_id, quantity_available, quantity_reserved, warehouse_location) VALUES
(1, 150, 5, 'Aisle 3, Shelf B1'),
(2, 85, 2, 'Aisle 4, Shelf C2'),
(3, 40, 0, 'Aisle 2, Shelf A3'),
(4, 300, 15, 'Aisle 1, Shelf D1'),
(5, 25, 1, 'Aisle 5, Shelf E2');

INSERT INTO orders (customer_id, discount_id, status, total_tax, total_shipping, total_discount, total_price, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_zip, shipping_address_country, created_at) VALUES
(1, 1, 'completed', 2.25, 5.99, 2.50, 30.73, '123 Pine St', 'Seattle', 'WA', '98101', 'USA', CURRENT_TIMESTAMP - INTERVAL '5 days'),
(2, NULL, 'completed', 5.40, 0.00, 0.00, 65.39, '456 Oak Ave', 'Portland', 'OR', '97201', 'USA', CURRENT_TIMESTAMP - INTERVAL '4 days'),
(3, 3, 'completed', 3.15, 5.99, 13.50, 40.64, '789 Maple Rd', 'San Francisco', 'CA', '94102', 'USA', CURRENT_TIMESTAMP - INTERVAL '2 days'),
(5, NULL, 'pending', 7.20, 8.99, 0.00, 98.98, '101 Cedar Ln', 'Austin', 'TX', '78701', 'USA', CURRENT_TIMESTAMP - INTERVAL '1 hour');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied, tax_applied) VALUES
(1, 1, 1, 24.99, 2.50, 2.25),
(2, 2, 1, 59.99, 0.00, 5.40),
(3, 3, 1, 45.00, 13.50, 3.15),
(4, 5, 1, 89.99, 0.00, 7.20);

INSERT INTO reviews (product_id, customer_id, rating, title, comment, is_verified_purchase) VALUES
(1, 1, 5, 'Great quality', 'Super soft cotton. Fits true to size.', true),
(2, 2, 4, 'Very comfortable', 'Nice stretch, but a bit longer than expected.', true),
(3, 3, 5, 'Warm and cozy', 'Perfect for chilly evenings.', true);

INSERT INTO shipments (order_id, carrier, tracking_number, status, shipped_at, delivered_at) VALUES
(1, 'UPS', '1Z999AA10123456784', 'delivered', CURRENT_TIMESTAMP - INTERVAL '4 days', CURRENT_TIMESTAMP - INTERVAL '2 days'),
(2, 'FedEx', '987654321098', 'delivered', CURRENT_TIMESTAMP - INTERVAL '3 days', CURRENT_TIMESTAMP - INTERVAL '1 day'),
(3, 'USPS', '9400100000000000000000', 'shipped', CURRENT_TIMESTAMP - INTERVAL '1 day', NULL);

INSERT INTO payment_transactions (order_id, gateway, charge_id, amount, currency, status, error_message) VALUES
(1, 'stripe', 'ch_1HhF8h2eZvKYlo2C', 30.73, 'USD', 'succeeded', NULL),
(2, 'paypal', 'PAYID-MLKQJSY678', 65.39, 'USD', 'succeeded', NULL),
(3, 'stripe', 'ch_1HhF9i2eZvKYlo2D', 40.64, 'USD', 'succeeded', NULL),
(4, 'stripe', 'ch_1HhFAj2eZvKYlo2E', 98.98, 'USD', 'succeeded', NULL);

INSERT INTO audit_logs (table_name, action, record_id, old_values, new_values) VALUES
('customers', 'INSERT', 1, NULL, '{"customer_id": 1, "email": "john.doe@example.com"}'),
('products', 'UPDATE', 1, '{"price": 29.99}', '{"price": 24.99}'),
('orders', 'UPDATE', 1, '{"status": "pending"}', '{"status": "completed"}');

REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE inventory FROM PUBLIC;
REVOKE ALL ON TABLE reviews FROM PUBLIC;
REVOKE ALL ON TABLE shipments FROM PUBLIC;
REVOKE ALL ON TABLE payment_transactions FROM PUBLIC;
REVOKE ALL ON TABLE discounts FROM PUBLIC;
REVOKE ALL ON TABLE audit_logs FROM PUBLIC;

GRANT ALL PRIVILEGES ON TABLE customers TO shop_admin;
GRANT ALL PRIVILEGES ON TABLE products TO shop_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO shop_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO shop_admin;
GRANT ALL PRIVILEGES ON TABLE inventory TO shop_admin;
GRANT ALL PRIVILEGES ON TABLE reviews TO shop_admin;
GRANT ALL PRIVILEGES ON TABLE shipments TO shop_admin;
GRANT ALL PRIVILEGES ON TABLE payment_transactions TO shop_admin;
GRANT ALL PRIVILEGES ON TABLE discounts TO shop_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO shop_admin;
GRANT ALL PRIVILEGES ON TABLE customer_lifetime_value_summary TO shop_admin;
GRANT ALL PRIVILEGES ON TABLE product_sales_performance TO shop_admin;
GRANT ALL PRIVILEGES ON TABLE financial_quarterly_report TO shop_admin;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO shop_admin;

GRANT SELECT ON TABLE customers TO shop_analyst;
GRANT SELECT ON TABLE products TO shop_analyst;
GRANT SELECT ON TABLE orders TO shop_analyst;
GRANT SELECT ON TABLE order_items TO shop_analyst;
GRANT SELECT ON TABLE inventory TO shop_analyst;
GRANT SELECT ON TABLE reviews TO shop_analyst;
GRANT SELECT ON TABLE shipments TO shop_analyst;
GRANT SELECT ON TABLE payment_transactions TO shop_analyst;
GRANT SELECT ON TABLE discounts TO shop_analyst;
GRANT SELECT ON TABLE customer_lifetime_value_summary TO shop_analyst;
GRANT SELECT ON TABLE product_sales_performance TO shop_analyst;
GRANT SELECT ON TABLE financial_quarterly_report TO shop_analyst;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO shop_api;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO shop_api;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO shop_api;
GRANT SELECT, INSERT, UPDATE ON TABLE payment_transactions TO shop_api;
GRANT SELECT, INSERT, UPDATE ON TABLE shipments TO shop_api;
GRANT SELECT ON TABLE products TO shop_api;
GRANT SELECT, UPDATE ON TABLE inventory TO shop_api;
GRANT SELECT ON TABLE discounts TO shop_api;
GRANT SELECT, INSERT ON TABLE reviews TO shop_api;
GRANT SELECT, INSERT ON TABLE audit_logs TO shop_api;

GRANT USAGE, SELECT, UPDATE ON SEQUENCE customers_customer_id_seq TO shop_api;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE orders_order_id_seq TO shop_api;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE order_items_order_item_id_seq TO shop_api;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE payment_transactions_transaction_id_seq TO shop_api;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE shipments_shipment_id_seq TO shop_api;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE reviews_review_id_seq TO shop_api;
GRANT USAGE, SELECT, UPDATE ON SEQUENCE audit_logs_log_id_seq TO shop_api;