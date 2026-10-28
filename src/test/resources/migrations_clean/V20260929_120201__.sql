DROP VIEW IF EXISTS customer_lifetime_value_v;
DROP VIEW IF EXISTS product_performance_v;

DROP TABLE IF EXISTS analytics_reports;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS customer_segments;
DROP TABLE IF EXISTS suppliers;

DROP USER IF EXISTS migration_analyst;
DROP USER IF EXISTS migration_manager;

CREATE USER migration_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(255) NOT NULL,
    contact_email VARCHAR(255) UNIQUE NOT NULL CHECK (contact_email LIKE '%@%.%'),
    contact_phone VARCHAR(50),
    country VARCHAR(100) DEFAULT 'USA',
    rating NUMERIC(3, 2) DEFAULT 5.00 CHECK (rating >= 0.00 AND rating <= 5.00),
    is_preferred BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_segments (
    segment_id SERIAL PRIMARY KEY,
    segment_name VARCHAR(100) UNIQUE NOT NULL,
    min_spent NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    discount_percent NUMERIC(5, 2) NOT NULL DEFAULT 0.00 CHECK (discount_percent >= 0.00 AND discount_percent <= 100.00),
    description TEXT
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL CHECK (email LIKE '%@%.%'),
    segment_id INT REFERENCES customer_segments(segment_id),
    date_of_birth DATE,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    supplier_id INT REFERENCES suppliers(supplier_id),
    price NUMERIC(12, 2) NOT NULL CHECK (price >= 0.00),
    cost_price NUMERIC(12, 2) NOT NULL CHECK (cost_price >= 0.00),
    stock_quantity INT NOT NULL DEFAULT 0 CHECK (stock_quantity >= 0),
    category VARCHAR(150),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_cost NUMERIC(12, 2) DEFAULT 0.00 CHECK (shipping_cost >= 0.00),
    tax_rate NUMERIC(5, 2) DEFAULT 0.08 CHECK (tax_rate >= 0.00 AND tax_rate <= 1.00),
    status VARCHAR(50) DEFAULT 'Pending' CHECK (status IN ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled')),
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    discount NUMERIC(12, 2) DEFAULT 0.00 CHECK (discount >= 0.00)
);

CREATE TABLE analytics_reports (
    report_id SERIAL PRIMARY KEY,
    report_date DATE UNIQUE NOT NULL,
    total_revenue NUMERIC(15, 2) NOT NULL,
    total_profit NUMERIC(15, 2) NOT NULL,
    total_orders INT NOT NULL,
    average_order_value NUMERIC(15, 2) NOT NULL,
    top_category VARCHAR(150),
    efficiency_ratio NUMERIC(10, 4)
);

CREATE VIEW product_performance_v AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    p.category,
    p.price as retail_price,
    p.cost_price,
    (p.price - p.cost_price) as unit_markup,
    CASE
        WHEN p.cost_price > 0 THEN ((p.price - p.cost_price) / p.cost_price * 100.00)::NUMERIC(10,2)
        ELSE 0.00
    END as markup_percentage,
    p.stock_quantity,
    COALESCE(SUM(oi.quantity), 0) as units_sold,
    COALESCE(SUM(oi.quantity * (oi.unit_price - oi.discount)), 0.00)::NUMERIC(12,2) as gross_sales,
    COALESCE(SUM(oi.quantity * p.cost_price), 0.00)::NUMERIC(12,2) as total_cost,
    (COALESCE(SUM(oi.quantity * (oi.unit_price - oi.discount)), 0.00) - COALESCE(SUM(oi.quantity * p.cost_price), 0.00))::NUMERIC(12,2) as net_profit,
    RANK() OVER (PARTITION BY p.category ORDER BY COALESCE(SUM(oi.quantity * (oi.unit_price - oi.discount)), 0.00) DESC) as category_rank
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN orders o ON oi.order_id = o.order_id AND o.status != 'Cancelled'
GROUP BY p.product_id, p.sku, p.product_name, p.category, p.price, p.cost_price, p.stock_quantity;

CREATE VIEW customer_lifetime_value_v AS
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    cs.segment_name,
    EXTRACT(YEAR FROM AGE(CURRENT_DATE, c.date_of_birth)) as age,
    c.is_active,
    COUNT(DISTINCT o.order_id) as total_orders_placed,
    COALESCE(SUM(oi.quantity), 0) as total_items_purchased,
    COALESCE(SUM(oi.quantity * (oi.unit_price - oi.discount)), 0.00)::NUMERIC(12,2) as total_spent,
    COALESCE(AVG(oi.quantity * (oi.unit_price - oi.discount)), 0.00)::NUMERIC(12,2) as avg_item_value,
    (CASE
        WHEN COUNT(DISTINCT o.order_id) > 0 THEN (COALESCE(SUM(oi.quantity * (oi.unit_price - oi.discount)), 0.00) / COUNT(DISTINCT o.order_id))::NUMERIC(12,2)
        ELSE 0.00
    END) as average_order_value,
    c.created_at as customer_since
FROM customers c
LEFT JOIN customer_segments cs ON c.segment_id = cs.segment_id
LEFT JOIN orders o ON c.customer_id = o.customer_id AND o.status != 'Cancelled'
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email, cs.segment_name, c.date_of_birth, c.is_active, c.created_at;

INSERT INTO customer_segments (segment_name, min_spent, discount_percent, description) VALUES
('Bronze', 0.00, 0.00, 'Standard retail customer segment with no prior high volume purchases'),
('Silver', 1000.00, 5.00, 'Silver tier customer segment eligible for a 5% discount on all orders'),
('Gold', 5000.00, 10.00, 'Gold tier customer segment eligible for a 10% discount on all orders'),
('Platinum', 10000.00, 15.00, 'VIP platinum tier customer segment eligible for a 15% discount on all orders');

INSERT INTO suppliers (supplier_name, contact_email, contact_phone, country, rating, is_preferred) VALUES
('Global Tech Solutions', 'info@globaltech.com', '+1-555-0199', 'USA', 4.85, TRUE),
('EuroParts GmbH', 'sales@europarts.de', '+49-30-123456', 'Germany', 4.20, FALSE),
('Asia Assembly Corp', 'contact@asiaassembly.com', '+86-21-654321', 'China', 3.90, FALSE),
('Pacific Logistics', 'support@pacificlog.com', '+1-555-0145', 'Canada', 4.50, TRUE);

INSERT INTO customers (first_name, last_name, email, segment_id, date_of_birth, is_active, metadata)
SELECT
    'CustFirst_' || i as first_name,
    'CustLast_' || i as last_name,
    'customer_' || i || '@example.com' as email,
    (SELECT segment_id FROM customer_segments ORDER BY random() LIMIT 1) as segment_id,
    CAST('1970-01-01'::DATE + (random() * 15000)::INT * INTERVAL '1 day' AS DATE) as date_of_birth,
    (random() > 0.1) as is_active,
    CAST('{"signup_source": "' || (CASE WHEN random() > 0.5 THEN 'web' ELSE 'mobile' END) || '", "preferred_language": "en"}' AS JSONB) as metadata
FROM generate_series(1, 50) s(i);

INSERT INTO products (sku, product_name, supplier_id, price, cost_price, stock_quantity, category)
SELECT
    'SKU-' || UPPER(SUBSTRING(MD5(i::text), 1, 8)) as sku,
    'Product Model ' || i as product_name,
    (SELECT supplier_id FROM suppliers ORDER BY random() LIMIT 1) as supplier_id,
    (10.00 + (random() * 990.00))::NUMERIC(12, 2) as price,
    (5.00 + (random() * 450.00))::NUMERIC(12, 2) as cost_price,
    (10 + (random() * 500)::INT) as stock_quantity,
    (ARRAY['Electronics', 'Apparel', 'Home & Kitchen', 'Automotive', 'Books'])[floor(random() * 5 + 1)::INT] as category
FROM generate_series(1, 30) s(i);

INSERT INTO orders (customer_id, order_date, shipping_cost, tax_rate, status, notes)
SELECT
    (SELECT customer_id FROM customers ORDER BY random() LIMIT 1) as customer_id,
    CURRENT_TIMESTAMP - (random() * 30)::INT * INTERVAL '1 day' as order_date,
    (5.00 + (random() * 25.00))::NUMERIC(12, 2) as shipping_cost,
    (ARRAY[0.05, 0.08, 0.10, 0.12])[floor(random() * 4 + 1)::INT] as tax_rate,
    (ARRAY['Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled'])[floor(random() * 5 + 1)::INT] as status,
    'Automated order creation' as notes
FROM generate_series(1, 100) s(i);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount)
SELECT
    o.order_id,
    p.product_id,
    (1 + (random() * 5)::INT) as quantity,
    p.price as unit_price,
    (p.price * COALESCE(cs.discount_percent, 0.00) / 100.00)::NUMERIC(12, 2) as discount
FROM orders o
CROSS JOIN LATERAL (
    SELECT product_id, price FROM products ORDER BY random() LIMIT 2
) p
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN customer_segments cs ON c.segment_id = cs.segment_id;

INSERT INTO analytics_reports (report_date, total_revenue, total_profit, total_orders, average_order_value, top_category, efficiency_ratio)
WITH order_financials AS (
    SELECT
        o.order_id,
        CAST(o.order_date AS DATE) as o_date,
        SUM((oi.unit_price - oi.discount) * oi.quantity) as gross_revenue,
        SUM(((oi.unit_price - oi.discount) * oi.quantity) - (p.cost_price * oi.quantity)) as gross_profit,
        o.shipping_cost,
        o.tax_rate
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.status != 'Cancelled'
    GROUP BY o.order_id, o.order_date, o.shipping_cost, o.tax_rate
),
daily_aggregates AS (
    SELECT
        o_date,
        SUM(gross_revenue + shipping_cost + (gross_revenue * tax_rate))::NUMERIC(15, 2) as daily_revenue,
        SUM(gross_profit)::NUMERIC(15, 2) as daily_profit,
        COUNT(distinct order_id) as daily_orders,
        AVG(gross_revenue + shipping_cost + (gross_revenue * tax_rate))::NUMERIC(15, 2) as avg_order_val
    FROM order_financials
    GROUP BY o_date
),
category_sales AS (
    SELECT
        CAST(o.order_date AS DATE) as o_date,
        p.category,
        SUM((oi.unit_price - oi.discount) * oi.quantity) as cat_revenue,
        ROW_NUMBER() OVER (PARTITION BY CAST(o.order_date AS DATE) ORDER BY SUM((oi.unit_price - oi.discount) * oi.quantity) DESC) as rn
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.status != 'Cancelled'
    GROUP BY CAST(o.order_date AS DATE), p.category
),
top_categories AS (
    SELECT o_date, category FROM category_sales WHERE rn = 1
)
SELECT
    da.o_date,
    da.daily_revenue,
    da.daily_profit,
    da.daily_orders,
    da.avg_order_val,
    tc.category as top_category,
    (CASE WHEN da.daily_revenue = 0 THEN 0.0000 ELSE (da.daily_profit / da.daily_revenue)::NUMERIC(10, 4) END) as efficiency_ratio
FROM daily_aggregates da
LEFT JOIN top_categories tc ON da.o_date = tc.o_date
ON CONFLICT (report_date) DO UPDATE SET
    total_revenue = EXCLUDED.total_revenue,
    total_profit = EXCLUDED.total_profit,
    total_orders = EXCLUDED.total_orders,
    average_order_value = EXCLUDED.average_order_value,
    top_category = EXCLUDED.top_category,
    efficiency_ratio = EXCLUDED.efficiency_ratio;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_analyst;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_manager;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_manager;