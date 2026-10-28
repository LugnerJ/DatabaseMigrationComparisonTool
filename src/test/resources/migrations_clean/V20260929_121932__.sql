DROP VIEW IF EXISTS view_product_performance_report;
DROP VIEW IF EXISTS view_order_analytics;
DROP VIEW IF EXISTS view_customer_lifetime_value;

DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP SEQUENCE IF EXISTS seq_shipping_details;
DROP SEQUENCE IF EXISTS seq_reviews;
DROP SEQUENCE IF EXISTS seq_inventory_logs;
DROP SEQUENCE IF EXISTS seq_order_items;
DROP SEQUENCE IF EXISTS seq_orders;
DROP SEQUENCE IF EXISTS seq_products;
DROP SEQUENCE IF EXISTS seq_categories;
DROP SEQUENCE IF EXISTS seq_customers;

DROP USER IF EXISTS migration_reporting_user;
DROP USER IF EXISTS migration_app_user;

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SEQUENCE seq_customers START WITH 1000;
CREATE SEQUENCE seq_categories START WITH 1000;
CREATE SEQUENCE seq_products START WITH 1000;
CREATE SEQUENCE seq_orders START WITH 1000;
CREATE SEQUENCE seq_order_items START WITH 1000;
CREATE SEQUENCE seq_inventory_logs START WITH 1000;
CREATE SEQUENCE seq_reviews START WITH 1000;
CREATE SEQUENCE seq_shipping_details START WITH 1000;

CREATE TABLE customers (
    customer_id BIGINT PRIMARY KEY DEFAULT nextval('seq_customers'),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    account_status VARCHAR(20) DEFAULT 'active' NOT NULL,
    loyalty_points INTEGER DEFAULT 0 NOT NULL,
    metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE categories (
    category_id BIGINT PRIMARY KEY DEFAULT nextval('seq_categories'),
    parent_category_id BIGINT REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL,
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id BIGINT PRIMARY KEY DEFAULT nextval('seq_products'),
    category_id BIGINT REFERENCES categories(category_id),
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    compare_at_price NUMERIC(12, 2),
    cost_price NUMERIC(12, 2),
    quantity_in_stock INTEGER DEFAULT 0 NOT NULL,
    low_stock_threshold INTEGER DEFAULT 10 NOT NULL,
    is_published BOOLEAN DEFAULT FALSE NOT NULL,
    weight_kg NUMERIC(8, 3),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id BIGINT PRIMARY KEY DEFAULT nextval('seq_orders'),
    customer_id BIGINT REFERENCES customers(customer_id),
    order_status VARCHAR(50) DEFAULT 'pending' NOT NULL,
    payment_status VARCHAR(50) DEFAULT 'unpaid' NOT NULL,
    total_discount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    total_tax NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    total_shipping NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    total_price NUMERIC(12, 2) NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD' NOT NULL,
    shipping_address_street VARCHAR(255) NOT NULL,
    shipping_address_city VARCHAR(100) NOT NULL,
    shipping_address_state VARCHAR(100),
    shipping_address_postal_code VARCHAR(20) NOT NULL,
    shipping_address_country VARCHAR(100) NOT NULL,
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE order_items (
    order_item_id BIGINT PRIMARY KEY DEFAULT nextval('seq_order_items'),
    order_id BIGINT REFERENCES orders(order_id),
    product_id BIGINT REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    tax_amount NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    total_item_price NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE reviews (
    review_id BIGINT PRIMARY KEY DEFAULT nextval('seq_reviews'),
    product_id BIGINT REFERENCES products(product_id),
    customer_id BIGINT REFERENCES customers(customer_id),
    rating INTEGER NOT NULL,
    title VARCHAR(255),
    comment TEXT,
    is_approved BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE inventory_logs (
    log_id BIGINT PRIMARY KEY DEFAULT nextval('seq_inventory_logs'),
    product_id BIGINT REFERENCES products(product_id),
    transaction_type VARCHAR(50) NOT NULL,
    quantity_change INTEGER NOT NULL,
    reason TEXT,
    performed_by VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE shipping_details (
    shipping_id BIGINT PRIMARY KEY DEFAULT nextval('seq_shipping_details'),
    order_id BIGINT REFERENCES orders(order_id),
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    shipping_status VARCHAR(50) DEFAULT 'label_created' NOT NULL,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE VIEW view_customer_lifetime_value AS
WITH customer_orders AS (
    SELECT 
        c.customer_id,
        c.first_name,
        c.last_name,
        c.email,
        c.loyalty_points,
        COUNT(o.order_id) AS total_orders_placed,
        COALESCE(SUM(o.total_price), 0.00) AS absolute_spend,
        COALESCE(SUM(o.total_discount), 0.00) AS total_discounts_received,
        COALESCE(AVG(o.total_price), 0.00) AS average_order_value,
        MAX(o.placed_at) AS last_order_date,
        MIN(o.placed_at) AS first_order_date
    FROM customers c
    LEFT JOIN orders o ON c.customer_id = o.customer_id
    GROUP BY c.customer_id, c.first_name, c.last_name, c.email, c.loyalty_points
),
calculated_metrics AS (
    SELECT 
        co.customer_id,
        co.first_name,
        co.last_name,
        co.email,
        co.loyalty_points,
        co.total_orders_placed,
        co.absolute_spend,
        co.total_discounts_received,
        co.average_order_value,
        co.first_order_date,
        co.last_order_date,
        EXTRACT(DAY FROM (COALESCE(co.last_order_date, CURRENT_TIMESTAMP) - co.first_order_date)) AS customer_relationship_days,
        CASE 
            WHEN co.total_orders_placed > 10 THEN 'VIP Platinum'
            WHEN co.total_orders_placed > 5 THEN 'VIP Gold'
            WHEN co.total_orders_placed > 2 THEN 'Regular Loyal'
            WHEN co.total_orders_placed = 1 THEN 'One-time Buyer'
            ELSE 'Prospect'
        END AS customer_tier
    FROM customer_orders co
)
SELECT 
    cm.customer_id,
    cm.first_name,
    cm.last_name,
    cm.email,
    cm.loyalty_points,
    cm.total_orders_placed,
    cm.absolute_spend,
    cm.total_discounts_received,
    cm.average_order_value,
    cm.customer_relationship_days,
    cm.customer_tier,
    CASE 
        WHEN cm.customer_relationship_days > 0 
        THEN ROUND(CAST((cm.absolute_spend / cm.customer_relationship_days) * 365.25 AS NUMERIC), 2)
        ELSE cm.absolute_spend 
    END AS projected_annual_value
FROM calculated_metrics cm;

CREATE VIEW view_order_analytics AS
SELECT 
    o.order_id,
    o.placed_at,
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_full_name,
    p.product_id,
    p.product_name,
    cat.category_name,
    oi.quantity,
    oi.unit_price,
    oi.discount_amount,
    oi.tax_amount,
    oi.total_item_price,
    (oi.quantity * (oi.unit_price - COALESCE(p.cost_price, 0.00))) - oi.discount_amount AS estimated_item_profit,
    SUM(oi.total_item_price) OVER (PARTITION BY o.order_id) AS computed_order_total_price,
    AVG(oi.total_item_price) OVER (PARTITION BY cat.category_id) AS avg_category_item_spend,
    DENSE_RANK() OVER (PARTITION BY c.customer_id ORDER BY o.placed_at DESC) AS customer_order_sequence,
    LEAD(o.placed_at) OVER (PARTITION BY c.customer_id ORDER BY o.placed_at ASC) AS next_order_date
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN categories cat ON p.category_id = cat.category_id;

CREATE VIEW view_product_performance_report AS
WITH sales_summary AS (
    SELECT 
        p.product_id,
        p.product_name,
        p.sku,
        p.price AS current_retail_price,
        p.cost_price,
        COALESCE(SUM(oi.quantity), 0) AS units_sold,
        COALESCE(SUM(oi.total_item_price), 0.00) AS gross_revenue,
        COALESCE(SUM(oi.discount_amount), 0.00) AS total_discounts_applied
    FROM products p
    LEFT JOIN order_items oi ON p.product_id = oi.product_id
    GROUP BY p.product_id, p.product_name, p.sku, p.price, p.cost_price
),
calculated_gross_profits AS (
    SELECT 
        ss.product_id,
        ss.product_name,
        ss.sku,
        ss.current_retail_price,
        ss.cost_price,
        ss.units_sold,
        ss.gross_revenue,
        ss.total_discounts_applied,
        (ss.units_sold * COALESCE(ss.cost_price, 0.00)) AS total_cost_of_goods_sold,
        (ss.gross_revenue - (ss.units_sold * COALESCE(ss.cost_price, 0.00))) AS calculated_net_profit
    FROM sales_summary ss
)
SELECT 
    cgp.product_id,
    cgp.product_name,
    cgp.sku,
    cgp.current_retail_price,
    cgp.cost_price,
    cgp.units_sold,
    cgp.gross_revenue,
    cgp.total_discounts_applied,
    cgp.total_cost_of_goods_sold,
    cgp.calculated_net_profit,
    CASE 
        WHEN cgp.gross_revenue > 0 
        THEN ROUND(CAST((cgp.calculated_net_profit / cgp.gross_revenue) * 100.0 AS NUMERIC), 2)
        ELSE 0.00 
    END AS profit_margin_percentage
FROM calculated_gross_profits cgp;

INSERT INTO categories (category_id, parent_category_id, category_name, description, is_active)
VALUES 
(1, NULL, 'Electronics', 'Consumer electronics and smart gadgets', TRUE),
(2, 1, 'Smartphones', 'Mobile phones and high-end smartphones', TRUE),
(3, 1, 'Laptops', 'Portable personal computers and notebooks', TRUE),
(4, NULL, 'Apparel', 'Clothing, footwear, and fashion accessories', TRUE),
(5, 4, 'Activewear', 'Athletic apparel and sportswear', TRUE);

INSERT INTO customers (customer_id, first_name, last_name, email, phone_number, date_of_birth, account_status, loyalty_points)
VALUES 
(1, 'Alice', 'Smith', 'alice.smith@example.com', '+1555010011', '1990-05-15', 'active', 150),
(2, 'Bob', 'Johnson', 'bob.johnson@example.com', '+1555010022', '1985-11-23', 'active', 450),
(3, 'Charlie', 'Brown', 'charlie.brown@example.com', '+1555010033', '1993-02-09', 'active', 50),
(4, 'Diana', 'Prince', 'diana.prince@example.com', '+1555010044', '1988-08-18', 'active', 1200),
(5, 'Evan', 'Wright', 'evan.wright@example.com', '+1555010055', '1995-12-01', 'suspended', 0);

INSERT INTO products (product_id, category_id, product_name, sku, description, price, compare_at_price, cost_price, quantity_in_stock, low_stock_threshold, is_published, weight_kg)
VALUES 
(1, 2, 'Quantum Phone Pro', 'PHN-QT-PRO-09', 'Flagship model with next-gen processor.', 999.99, 1099.99, 550.00, 150, 20, TRUE, 0.220),
(2, 2, 'Quantum Phone Lite', 'PHN-QT-LTE-08', 'Budget friendly smartphone.', 499.99, 549.99, 280.00, 80, 15, TRUE, 0.190),
(3, 3, 'AeroBook Pro 15', 'LAP-AB-PRO-15', 'Ultra-thin laptop for power users.', 1499.99, 1699.99, 850.00, 45, 10, TRUE, 1.450),
(4, 5, 'VaporWeave Running Tee', 'APP-VW-RT-M', 'Moisture-wicking athletic running shirt.', 45.00, 50.00, 15.00, 300, 50, TRUE, 0.150),
(5, 5, 'ThermalGrip Training Pants', 'APP-TG-TP-L', 'Insulated cold-weather training pants.', 75.00, 85.00, 25.00, 200, 40, TRUE, 0.350);

INSERT INTO orders (order_id, customer_id, order_status, payment_status, total_discount, total_tax, total_shipping, total_price, currency, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_postal_code, shipping_address_country, placed_at)
VALUES 
(1, 1, 'completed', 'paid', 50.00, 76.00, 15.00, 1040.99, 'USD', '123 Pine St', 'Seattle', 'WA', '98101', 'USA', CURRENT_TIMESTAMP - INTERVAL '30 days'),
(2, 2, 'completed', 'paid', 0.00, 38.00, 10.00, 547.99, 'USD', '456 Oak Ave', 'Portland', 'OR', '97201', 'USA', CURRENT_TIMESTAMP - INTERVAL '20 days'),
(3, 4, 'completed', 'paid', 100.00, 114.00, 0.00, 1513.99, 'USD', '789 Maple Rd', 'San Francisco', 'CA', '94101', 'USA', CURRENT_TIMESTAMP - INTERVAL '10 days'),
(4, 1, 'pending', 'unpaid', 0.00, 3.42, 5.00, 53.42, 'USD', '123 Pine St', 'Seattle', 'WA', '98101', 'USA', CURRENT_TIMESTAMP - INTERVAL '1 day');

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, discount_amount, tax_amount, total_item_price)
VALUES 
(1, 1, 1, 1, 999.99, 50.00, 76.00, 1025.99),
(2, 2, 2, 1, 499.99, 0.00, 38.00, 537.99),
(3, 3, 3, 1, 1499.99, 100.00, 114.00, 1513.99),
(4, 4, 4, 1, 45.00, 0.00, 3.42, 48.42);

INSERT INTO reviews (review_id, product_id, customer_id, rating, title, comment, is_approved)
VALUES 
(1, 1, 1, 5, 'Incredible phone', 'The camera is next level. Fast delivery too.', TRUE),
(2, 2, 2, 4, 'Good value', 'Decent performance for the price.', TRUE),
(3, 3, 4, 5, 'Flawless performance', 'Compiles code in seconds. Best laptop I have owned.', TRUE);

INSERT INTO inventory_logs (log_id, product_id, transaction_type, quantity_change, reason, performed_by)
VALUES 
(1, 1, 'initial_stocking', 151, 'Initial warehouse delivery', 'system_admin'),
(2, 1, 'sale', -1, 'Order #1 fulfillment', 'order_processor'),
(3, 2, 'initial_stocking', 81, 'Initial warehouse delivery', 'system_admin'),
(4, 2, 'sale', -1, 'Order #2 fulfillment', 'order_processor');

INSERT INTO shipping_details (shipping_id, order_id, carrier, tracking_number, shipping_status, estimated_delivery, actual_delivery)
VALUES 
(1, 1, 'FedEx', '123456789012', 'delivered', CURRENT_TIMESTAMP - INTERVAL '27 days', CURRENT_TIMESTAMP - INTERVAL '27 days'),
(2, 2, 'UPS', '987654321098', 'delivered', CURRENT_TIMESTAMP - INTERVAL '17 days', CURRENT_TIMESTAMP - INTERVAL '18 days'),
(3, 3, 'DHL', '456123789', 'delivered', CURRENT_TIMESTAMP - INTERVAL '8 days', CURRENT_TIMESTAMP - INTERVAL '7 days'),
(4, 4, 'USPS', 'TRACK-PENDING-01', 'label_created', CURRENT_TIMESTAMP + INTERVAL '3 days', NULL);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN internal_notes TEXT;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_reporting_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_app_user;