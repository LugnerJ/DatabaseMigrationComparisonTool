DROP VIEW IF EXISTS view_product_profitability;
DROP VIEW IF EXISTS view_customer_lifetime_value;

DROP TABLE IF EXISTS order_coupons;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS product_reviews;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS coupons;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_analyst;
DROP USER IF EXISTS api_service;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER api_service WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    parent_category_id INTEGER REFERENCES categories(category_id),
    is_visible BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id INTEGER REFERENCES categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    quantity_in_stock INTEGER DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    is_discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(6, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id),
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'Pending',
    shipping_fee NUMERIC(10, 2) DEFAULT 0.00,
    sales_tax NUMERIC(10, 2) DEFAULT 0.00,
    ship_address TEXT,
    ship_city VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id),
    product_id BIGINT REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    tax_rate NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE product_reviews (
    review_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id),
    customer_id BIGINT REFERENCES customers(customer_id),
    rating INTEGER NOT NULL,
    review_title VARCHAR(200),
    review_body TEXT,
    is_verified_purchase BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_logs (
    log_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id),
    transaction_type VARCHAR(50) NOT NULL,
    quantity_changed INTEGER NOT NULL,
    reason TEXT,
    logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE coupons (
    coupon_id SERIAL PRIMARY KEY,
    coupon_code VARCHAR(50) UNIQUE NOT NULL,
    discount_type VARCHAR(20) NOT NULL,
    discount_value NUMERIC(10, 2) NOT NULL,
    min_purchase_amount NUMERIC(12, 2) DEFAULT 0.00,
    max_discount_amount NUMERIC(12, 2),
    start_date TIMESTAMP NOT NULL,
    end_date TIMESTAMP NOT NULL,
    usage_limit INTEGER DEFAULT 1,
    times_used INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE order_coupons (
    order_id BIGINT REFERENCES orders(order_id),
    coupon_id INTEGER REFERENCES coupons(coupon_id),
    PRIMARY KEY (order_id, coupon_id)
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id BIGINT NOT NULL,
    old_data TEXT,
    new_data TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN barcode VARCHAR(100);
ALTER TABLE orders ADD COLUMN estimated_delivery_date TIMESTAMP;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO report_analyst;
GRANT USAGE ON SCHEMA public TO api_service;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON TABLE customers TO report_analyst;
GRANT SELECT ON TABLE categories TO report_analyst;
GRANT SELECT ON TABLE products TO report_analyst;
GRANT SELECT ON TABLE orders TO report_analyst;
GRANT SELECT ON TABLE order_items TO report_analyst;
GRANT SELECT ON TABLE product_reviews TO report_analyst;
GRANT SELECT ON TABLE inventory_logs TO report_analyst;
GRANT SELECT ON TABLE coupons TO report_analyst;
GRANT SELECT ON TABLE order_coupons TO report_analyst;
GRANT SELECT ON TABLE audit_logs TO report_analyst;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO api_service;
GRANT SELECT ON TABLE categories TO api_service;
GRANT SELECT, UPDATE ON TABLE products TO api_service;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO api_service;
GRANT SELECT, INSERT ON TABLE order_items TO api_service;
GRANT SELECT, INSERT ON TABLE product_reviews TO api_service;
GRANT SELECT, INSERT ON TABLE inventory_logs TO api_service;
GRANT SELECT, UPDATE ON TABLE coupons TO api_service;
GRANT SELECT, INSERT ON TABLE order_coupons TO api_service;
GRANT SELECT, INSERT ON TABLE audit_logs TO api_service;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO api_service;

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, loyalty_points, is_active, created_at, updated_at)
VALUES
('John', 'Doe', 'john.doe@example.com', '+1-555-0199', '1985-05-12', (100 * 2) + 50 - (10 / 2), TRUE, CURRENT_TIMESTAMP - INTERVAL '30 days', CURRENT_TIMESTAMP),
('Jane', 'Smith', 'jane.smith@example.com', '+1-555-0120', '1990-09-23', FLOOR(RANDOM() * 500) + 100, TRUE, CURRENT_TIMESTAMP - INTERVAL '15 days', CURRENT_TIMESTAMP),
('Alice', 'Johnson', 'alice.j@example.com', '+1-555-0143', '1978-12-01', CASE WHEN TRUE THEN 1000 ELSE 0 END, TRUE, CURRENT_TIMESTAMP - INTERVAL '60 days', CURRENT_TIMESTAMP),
('Bob', 'Brown', 'bob.brown@example.com', '+1-555-0188', '1995-03-15', COALESCE(NULL, 150, 0) + (5 * 5), FALSE, CURRENT_TIMESTAMP - INTERVAL '90 days', CURRENT_TIMESTAMP);

INSERT INTO categories (category_name, description, parent_category_id, is_visible)
VALUES
('Electronics', 'Devices, gadgets, and components', NULL, TRUE),
('Computers', 'Laptops, desktops, and accessories', 1, TRUE),
('Smartphones', 'Mobile devices and accessories', 1, TRUE),
('Home Appliances', 'Kitchen and household appliances', NULL, TRUE);

INSERT INTO products (category_id, sku, product_name, product_description, price, cost_price, quantity_in_stock, reorder_level, is_discontinued, weight_kg)
VALUES
(2, 'LAP-DLX-001', 'Deluxe Laptop 15', 'High-end gaming and productivity laptop with 16GB RAM', 1299.99, 850.00, 45, 5, FALSE, 2.30),
(2, 'MON-HDR-027', '27-inch HDR Monitor', 'Ultra-wide monitor with 144Hz refresh rate', 349.99, 210.00, 20, 3, FALSE, 5.10),
(3, 'PHN-PRO-128', 'ProPhone 128GB', 'Next-generation flagship smartphone with dual cameras', 899.99, 550.00, 110, 15, FALSE, 0.18),
(4, 'BLN-SPD-1000', 'Super Blender 1000W', 'High-speed blender with multi-function attachments', 129.99, 65.00, 0, 10, FALSE, 3.50);

INSERT INTO orders (customer_id, order_date, required_date, shipped_date, status, shipping_fee, sales_tax, ship_address, ship_city, ship_postal_code, ship_country)
VALUES
(1, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP - INTERVAL '3 days', 'Shipped', 15.00, (1299.99 * 0.08), '123 Tech Lane', 'San Francisco', '94101', 'USA'),
(2, CURRENT_TIMESTAMP - INTERVAL '2 days', CURRENT_TIMESTAMP + INTERVAL '2 days', NULL, 'Pending', 5.00, (899.99 * 0.08), '456 Mobile Way', 'Austin', '73301', 'USA'),
(3, CURRENT_TIMESTAMP - INTERVAL '1 days', CURRENT_TIMESTAMP + INTERVAL '3 days', NULL, 'Processing', 0.00, (349.99 * 0.08) + (129.99 * 0.08), '789 App Avenue', 'Seattle', '98101', 'USA');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, tax_rate)
VALUES
(1, 1, 1, 1299.99, (1299.99 * 0.05), 8.00),
(2, 3, 1, 899.99, 0.00, 8.00),
(3, 2, 2, 349.99, (349.99 * 2 * 0.10), 8.00),
(3, 4, 1, 129.99, 0.00, 8.00);

INSERT INTO product_reviews (product_id, customer_id, rating, review_title, review_body, is_verified_purchase)
VALUES
(1, 1, 5, 'Absolute Beast!', 'This laptop handles everything I throw at it. The compile times are extremely fast and gaming is buttery smooth.', TRUE),
(3, 2, 4, 'Great phone, battery life could be better', 'The display is beautiful and the camera takes stunning photos. However, the battery barely lasts a full day of heavy usage.', TRUE);

INSERT INTO inventory_logs (product_id, transaction_type, quantity_changed, reason)
VALUES
(1, 'Restock', 50, 'Monthly inventory replenishment from distributor.'),
(1, 'Sale', -1, 'Order #1 fulfillment.'),
(3, 'Restock', 120, 'Initial launch shipment.'),
(3, 'Sale', -1, 'Order #2 fulfillment.');

INSERT INTO coupons (coupon_code, discount_type, discount_value, min_purchase_amount, max_discount_amount, start_date, end_date, usage_limit, times_used, is_active)
VALUES
('WELCOME10', 'Percentage', 10.00, 50.00, 100.00, CURRENT_TIMESTAMP - INTERVAL '30 days', CURRENT_TIMESTAMP + INTERVAL '365 days', 1000, 45, TRUE),
('BIGDEAL50', 'Flat', 50.00, 500.00, 50.00, CURRENT_TIMESTAMP - INTERVAL '10 days', CURRENT_TIMESTAMP + INTERVAL '10 days', 100, 12, TRUE),
('FREESHIP', 'Percentage', 100.00, 20.00, 15.00, CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP + INTERVAL '5 days', 500, 210, TRUE);

INSERT INTO order_coupons (order_id, coupon_id)
VALUES
(1, 1),
(2, 2);

INSERT INTO audit_logs (table_name, operation_type, record_id, old_data, new_data)
VALUES
('products', 'UPDATE', 1, '{"quantity_in_stock": 50}', '{"quantity_in_stock": 45}'),
('orders', 'INSERT', 3, NULL, '{"customer_id": 3, "status": "Processing"}');

CREATE OR REPLACE VIEW view_customer_lifetime_value AS
SELECT
    c.customer_id,
    UPPER(CONCAT(c.last_name, ', ', c.first_name)) AS customer_full_name,
    c.email,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.shipping_fee), 0) AS total_shipping_spent,
    COALESCE(SUM(o.sales_tax), 0) AS total_tax_paid,
    COALESCE(SUM((oi.quantity * oi.unit_price) - oi.discount_amount), 0) AS net_revenue,
    COALESCE(SUM((oi.quantity * oi.unit_price) - oi.discount_amount + o.shipping_fee + o.sales_tax), 0) AS gross_revenue,
    CASE
        WHEN COALESCE(SUM((oi.quantity * oi.unit_price) - oi.discount_amount), 0) > 1000 THEN 'VIP Tier 1'
        WHEN COALESCE(SUM((oi.quantity * oi.unit_price) - oi.discount_amount), 0) > 500 THEN 'VIP Tier 2'
        ELSE 'Standard'
    END AS customer_tier
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email;

CREATE OR REPLACE VIEW view_product_profitability AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    p.price,
    p.cost_price,
    (p.price - p.cost_price) AS unit_margin,
    ROUND(((p.price - p.cost_price) / NULLIF(p.price, 0)) * 100, 2) AS margin_percentage,
    COALESCE(SUM(oi.quantity), 0) AS units_sold,
    COALESCE(SUM(oi.quantity * (p.price - p.cost_price)), 0) AS total_profit
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.sku, p.product_name, p.price, p.cost_price;