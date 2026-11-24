DROP VIEW IF EXISTS extreme_sales_analytics_view;
DROP VIEW IF EXISTS product_performance_metrics_view;
DROP VIEW IF EXISTS customer_financial_summary_view;

DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS customer_reviews;
DROP TABLE IF EXISTS inventory_log;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_readwrite;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSONB,
    loyalty_points INTEGER DEFAULT 0
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(6, 2) DEFAULT 0.00,
    is_taxable BOOLEAN DEFAULT TRUE,
    category_path VARCHAR(500),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL,
    shipping_method VARCHAR(100),
    tax_rate NUMERIC(5, 2) DEFAULT 0.05,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    special_instructions TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    tax_amount NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE inventory_log (
    log_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES products(product_id),
    transaction_type VARCHAR(50) NOT NULL,
    quantity_changed INTEGER NOT NULL,
    adjusted_by VARCHAR(100),
    notes TEXT,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_reviews (
    review_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    product_id INTEGER REFERENCES products(product_id),
    rating INTEGER,
    review_text TEXT,
    is_verified_purchase BOOLEAN DEFAULT FALSE,
    submitted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipping_details (
    shipping_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES orders(order_id),
    recipient_name VARCHAR(255) NOT NULL,
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE
);

ALTER TABLE customers ADD COLUMN notes TEXT;

CREATE VIEW customer_financial_summary_view AS
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS gross_revenue,
    COALESCE(SUM(oi.discount_applied), 0.00) AS total_discounts_received,
    COALESCE(SUM((oi.quantity * oi.unit_price) - oi.discount_applied + oi.tax_amount), 0.00) AS net_revenue_with_tax,
    CASE
        WHEN COUNT(DISTINCT o.order_id) = 0 THEN 0.00
        ELSE COALESCE(SUM((oi.quantity * oi.unit_price) - oi.discount_applied + oi.tax_amount), 0.00) / COUNT(DISTINCT o.order_id)
    END AS average_order_value,
    MAX(o.order_date) AS last_order_date,
    MIN(o.order_date) AS first_order_date,
    EXTRACT(DAY FROM (MAX(o.order_date) - MIN(o.order_date))) AS customer_lifetime_days
FROM
    customers c
LEFT JOIN
    orders o ON c.customer_id = o.customer_id
LEFT JOIN
    order_items oi ON o.order_id = oi.order_id
GROUP BY
    c.customer_id, c.first_name, c.last_name, c.email;

CREATE VIEW product_performance_metrics_view AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    p.price,
    p.cost,
    (p.price - p.cost) AS unit_margin,
    CASE
        WHEN p.price = 0 THEN 0.00
        ELSE ((p.price - p.cost) / p.price) * 100.00
    END AS margin_percentage,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS total_sales_revenue,
    COALESCE(SUM(oi.quantity * p.cost), 0.00) AS total_cost_of_goods_sold,
    COALESCE(SUM(oi.quantity * (oi.unit_price - p.cost)), 0.00) AS total_profit,
    AVG(cr.rating) AS average_customer_rating,
    COUNT(DISTINCT cr.review_id) AS total_reviews_received,
    SUM(CASE WHEN cr.is_verified_purchase = TRUE THEN 1 ELSE 0 END) AS verified_reviews_count
FROM
    products p
LEFT JOIN
    order_items oi ON p.product_id = oi.product_id
LEFT JOIN
    customer_reviews cr ON p.product_id = cr.product_id
GROUP BY
    p.product_id, p.sku, p.product_name, p.price, p.cost;

CREATE VIEW extreme_sales_analytics_view AS
WITH order_summaries AS (
    SELECT
        o.order_id,
        o.customer_id,
        o.order_date,
        o.discount_amount,
        COUNT(oi.order_item_id) as item_count,
        SUM(oi.quantity) as total_qty,
        SUM(oi.quantity * oi.unit_price) as raw_subtotal,
        SUM(oi.tax_amount) as total_taxes,
        SUM(oi.discount_applied) as item_discounts
    FROM
        orders o
    JOIN
        order_items oi ON o.order_id = oi.order_id
    GROUP BY
        o.order_id, o.customer_id, o.order_date, o.discount_amount
),
customer_ranks AS (
    SELECT
        customer_id,
        order_id,
        raw_subtotal,
        RANK() OVER (PARTITION BY customer_id ORDER BY raw_subtotal DESC, order_date DESC) as financial_rank,
        AVG(raw_subtotal) OVER (PARTITION BY customer_id) as avg_cust_subtotal
    FROM
        order_summaries
)
SELECT
    os.order_id,
    os.customer_id,
    c.first_name || ' ' || c.last_name AS customer_full_name,
    os.order_date,
    os.item_count,
    os.total_qty,
    os.raw_subtotal,
    os.total_taxes,
    os.item_discounts,
    (os.raw_subtotal - os.item_discounts - os.discount_amount + os.total_taxes) AS final_calculated_total,
    cr.financial_rank,
    cr.avg_cust_subtotal,
    CASE
        WHEN os.raw_subtotal > cr.avg_cust_subtotal THEN 'ABOVE_AVERAGE'
        WHEN os.raw_subtotal < cr.avg_cust_subtotal THEN 'BELOW_AVERAGE'
        ELSE 'EXACT_AVERAGE'
    END AS order_tier_status,
    TO_CHAR(os.order_date, 'YYYY-MM-DD"T"HH24:MI:SS"Z"') as formatted_iso_date,
    SUBSTRING(c.email FROM position('@' in c.email) + 1) as email_domain
FROM
    order_summaries os
JOIN
    customers c ON os.customer_id = c.customer_id
JOIN
    customer_ranks cr ON os.order_id = cr.order_id AND os.customer_id = cr.customer_id;

INSERT INTO customers (first_name, last_name, email, phone_number, loyalty_points, metadata, notes)
VALUES
('John', 'Doe', 'john.doe@example.com', '+15550100', 120, '{"preferred_shipping": "Standard", "tags": ["vip", "tech"]}'::jsonb, 'Premium subscriber'),
('Jane', 'Smith', 'jane.smith@example.com', '+15550101', 340, '{"preferred_shipping": "Express", "tags": ["books", "gardening"]}'::jsonb, NULL),
('Alice', 'Johnson', 'alice.j@example.com', NULL, 50, '{"referred_by": "John Doe"}'::jsonb, 'Requires phone callback'),
('Bob', 'Brown', 'bob.brown@example.com', '+15550103', 0, NULL, NULL),
('Charlie', 'Green', 'charlie.g@example.com', '+15550104', 850, '{"newsletter_opt_in": true}'::jsonb, 'VIP Client');

INSERT INTO products (sku, product_name, description, price, cost, weight_kg, is_taxable, category_path)
VALUES
('PROD-001', 'Ergonomic Office Chair', 'High-back ergonomic chair with lumbar support', 299.99, 120.00, 15.50, TRUE, 'Furniture / Office'),
('PROD-002', 'Mechanical Keyboard', 'RGB mechanical keyboard with blue switches', 89.99, 35.00, 1.20, TRUE, 'Electronics / Accessories'),
('PROD-003', 'Wireless Noise-Cancelling Headphones', 'Over-ear headphones with active noise cancellation', 199.99, 80.00, 0.35, TRUE, 'Electronics / Audio'),
('PROD-004', 'Stainless Steel Water Bottle', 'Double-walled vacuum insulated bottle 1L', 24.99, 8.00, 0.45, FALSE, 'Home / Kitchen'),
('PROD-005', 'Yoga Mat Premium', 'Non-slip eco-friendly yoga mat 6mm', 45.00, 15.00, 1.10, TRUE, 'Sports / Fitness');

INSERT INTO orders (customer_id, status, shipping_method, tax_rate, discount_amount, special_instructions)
VALUES
(1, 'Completed', 'Standard', 0.08, 10.00, 'Leave near the front door please.'),
(2, 'Completed', 'Express', 0.08, 0.00, 'Deliver after 5 PM.'),
(3, 'Pending', 'Standard', 0.05, 5.00, NULL),
(5, 'Completed', 'Express', 0.08, 25.00, 'Signature required upon delivery.'),
(1, 'Processing', 'Standard', 0.08, 0.00, NULL);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, tax_amount, discount_applied)
VALUES
(1, 1, 1, 299.99, 24.00, 10.00),
(1, 4, 2, 24.99, 0.00, 0.00),
(2, 2, 1, 89.99, 7.20, 0.00),
(2, 3, 1, 199.99, 16.00, 0.00),
(3, 5, 1, 45.00, 2.25, 5.00),
(4, 1, 2, 299.99, 47.98, 25.00),
(4, 3, 1, 199.99, 16.00, 0.00),
(5, 2, 1, 89.99, 7.20, 0.00);

INSERT INTO inventory_log (product_id, transaction_type, quantity_changed, adjusted_by, notes)
VALUES
(1, 'RESTOCK', 50, 'Admin', 'Initial inventory setup'),
(2, 'RESTOCK', 100, 'Admin', 'Initial inventory setup'),
(3, 'RESTOCK', 75, 'Admin', 'Initial inventory setup'),
(4, 'RESTOCK', 200, 'Admin', 'Initial inventory setup'),
(5, 'RESTOCK', 80, 'Admin', 'Initial inventory setup'),
(1, 'SALE', -1, 'System', 'Order #1 fulfillment'),
(4, 'SALE', -2, 'System', 'Order #1 fulfillment'),
(2, 'SALE', -1, 'System', 'Order #2 fulfillment'),
(3, 'SALE', -1, 'System', 'Order #2 fulfillment'),
(5, 'SALE', -1, 'System', 'Order #3 reservation');

INSERT INTO customer_reviews (customer_id, product_id, rating, review_text, is_verified_purchase)
VALUES
(1, 1, 5, 'Absolutely love this ergonomic chair. Best purchase of the year!', TRUE),
(1, 4, 4, 'Good bottle, keeps things cold, but a bit heavy when full.', TRUE),
(2, 2, 3, 'Keyboards keys feel great, but the RGB lighting is a bit dim.', TRUE),
(2, 3, 5, 'Incredible sound cancellation. Used it on a 10-hour flight and heard nothing.', TRUE),
(5, 1, 5, 'Bought two for my office. Excellent quality and easy to assemble.', TRUE);

INSERT INTO shipping_details (order_id, recipient_name, address_line1, address_line2, city, state_province, postal_code, country, tracking_number, shipped_at, delivered_at)
VALUES
(1, 'John Doe', '123 Pine St', 'Apt 4B', 'Seattle', 'WA', '98101', 'USA', 'TRK123456789', '2023-10-01 10:00:00+00', '2023-10-03 14:30:00+00'),
(2, 'Jane Smith', '456 Oak Ave', NULL, 'Portland', 'OR', '97201', 'USA', 'TRK987654321', '2023-10-02 09:15:00+00', '2023-10-03 11:00:00+00'),
(4, 'Charlie Green', '789 Maple Rd', 'Suite 100', 'Los Angeles', 'CA', '90001', 'USA', 'TRK112233445', '2023-10-05 16:00:00+00', '2023-10-07 09:00:00+00');

GRANT USAGE ON SCHEMA public TO migration_readonly, migration_readwrite, migration_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_readwrite;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;