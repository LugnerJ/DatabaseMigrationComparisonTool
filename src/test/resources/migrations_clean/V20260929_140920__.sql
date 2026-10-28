DROP VIEW IF EXISTS monthly_sales_summary_view;
DROP VIEW IF EXISTS product_performance_view;
DROP VIEW IF EXISTS sales_analytics_view;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(150) NOT NULL,
    description TEXT,
    parent_id INT REFERENCES categories(category_id) ON DELETE CASCADE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    metadata JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    category_id INT NOT NULL REFERENCES categories(category_id) ON DELETE CASCADE,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2),
    stock_quantity INT NOT NULL DEFAULT 0,
    is_available BOOLEAN DEFAULT TRUE NOT NULL,
    attributes JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tracking_number VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id INT NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    total_price NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    record_id INT NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

INSERT INTO categories (name, description, parent_id) VALUES
('Electronics', 'Electronic devices and gadgets', NULL),
('Computers', 'Laptops, desktops, and computing accessories', 1),
('Smartphones', 'Mobile devices and smart gadgets', 1),
('Home Appliances', 'Domestic machines and tools', NULL),
('Kitchen', 'Kitchen specific utilities and devices', 4),
('Books', 'Physical and electronic books', NULL);

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, metadata)
SELECT
    'FirstName_' || i AS first_name,
    'LastName_' || i AS last_name,
    'user_email_' || i || '@example-database-domain.com' AS email,
    '+1-555-' || LPAD(i::text, 4, '0') AS phone_number,
    CAST('1970-01-01'::date + (i * 15 * INTERVAL '1 day') AS DATE) AS date_of_birth,
    CAST('{"signup_source": "campaign_' || (i % 5) || '", "preferred_language": "en"}' AS JSONB) AS metadata
FROM generate_series(1, 60) s(i);

INSERT INTO products (category_id, sku, name, description, price, cost_price, stock_quantity, attributes)
SELECT
    (i % 5) + 1 AS category_id,
    'SKU-' || UPPER(SUBSTR(MD5(i::text), 1, 8)) AS sku,
    'Product Model ' || CHR(65 + (i % 26)) || '-' || i AS name,
    'High-quality custom product built for standard operations from series ' || (i * 12) AS description,
    CAST(39.99 + (i * 14.25) AS NUMERIC(12,2)) AS price,
    CAST(15.00 + (i * 5.10) AS NUMERIC(12,2)) AS cost_price,
    (120 - i) AS stock_quantity,
    CAST('{"weight_grams": ' || (400 + i * 35) || ', "color": "shade-grey-' || i || '"}' AS JSONB) AS attributes
FROM generate_series(1, 45) s(i);

INSERT INTO orders (customer_id, order_date, status, shipping_address, billing_address, total_amount, tax_amount, discount_amount, tracking_number)
SELECT
    (i % 60) + 1 AS customer_id,
    CURRENT_TIMESTAMP - (i * INTERVAL '5 hours') AS order_date,
    CASE
        WHEN i % 4 = 0 THEN 'Delivered'
        WHEN i % 4 = 1 THEN 'Shipped'
        WHEN i % 4 = 2 THEN 'Processing'
        ELSE 'Pending'
    END AS status,
    'Shipping Location Street No ' || i || ', Metropolitan Area, State' AS shipping_address,
    'Billing Location Street No ' || i || ', Metropolitan Area, State' AS billing_address,
    0.00 AS total_amount,
    0.00 AS tax_amount,
    CAST((i % 6) * 4.50 AS NUMERIC(12,2)) AS discount_amount,
    'TRACK-' || UPPER(SUBSTR(MD5((i * 4)::text), 1, 12)) AS tracking_number
FROM generate_series(1, 100) s(i);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, total_price)
SELECT
    o.order_id,
    p.product_id,
    (o.order_id % 4) + 1 AS quantity,
    p.price AS unit_price,
    CAST((o.order_id % 3) * 1.50 AS NUMERIC(12,2)) AS discount_amount,
    CAST(((o.order_id % 4) + 1) * p.price - ((o.order_id % 3) * 1.50) AS NUMERIC(12,2)) AS total_price
FROM orders o
JOIN products p ON p.product_id = ((o.order_id * 7) % 45) + 1;

UPDATE orders o
SET
    total_amount = sub.calculated_total,
    tax_amount = CAST(sub.calculated_total * 0.19 AS NUMERIC(12,2))
FROM (
    SELECT order_id, SUM(total_price) AS calculated_total
    FROM order_items
    GROUP BY order_id
) sub
WHERE o.order_id = sub.order_id;

INSERT INTO audit_logs (table_name, action_type, record_id, old_values, new_values, performed_by, performed_at)
SELECT
    'products' AS table_name,
    'INITIALIZATION' AS action_type,
    p.product_id,
    NULL AS old_values,
    CAST('{"sku": "' || p.sku || '", "price": ' || p.price || ', "initial_stock": ' || p.stock_quantity || '}' AS JSONB) AS new_values,
    'system_migration_script' AS performed_by,
    CURRENT_TIMESTAMP - INTERVAL '2 days' AS performed_at
FROM products p;

INSERT INTO audit_logs (table_name, action_type, record_id, old_values, new_values, performed_by, performed_at)
SELECT
    'orders' AS table_name,
    'STATUS_UPDATE' AS action_type,
    o.order_id,
    CAST('{"status": "Pending"}' AS JSONB) AS old_values,
    CAST('{"status": "' || o.status || '"}' AS JSONB) AS new_values,
    'order_processing_agent' AS performed_by,
    o.updated_at AS performed_at
FROM orders o
WHERE o.status != 'Pending';

CREATE VIEW sales_analytics_view AS
SELECT
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_name,
    c.email,
    COUNT(DISTINCT o.order_id) AS total_orders,
    SUM(o.total_amount) AS total_spent,
    AVG(o.total_amount) AS average_order_value,
    MIN(o.order_date) AS first_order_date,
    MAX(o.order_date) AS last_order_date,
    CASE
        WHEN SUM(o.total_amount) > 2500 THEN 'VIP Diamond Tier'
        WHEN SUM(o.total_amount) BETWEEN 1200 AND 2500 THEN 'Gold Preferred Tier'
        WHEN SUM(o.total_amount) BETWEEN 400 AND 1200 THEN 'Silver Loyalty Tier'
        ELSE 'Regular Tier'
    END AS customer_tier
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email;

CREATE VIEW product_performance_view AS
SELECT
    p.product_id,
    p.sku,
    p.name AS product_name,
    cat.name AS category_name,
    p.price,
    p.cost_price,
    (p.price - p.cost_price) AS unit_margin,
    CAST(((p.price - p.cost_price) / NULLIF(p.price, 0)) * 100 AS NUMERIC(12,2)) AS margin_percentage,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM(oi.total_price), 0.00) AS total_revenue,
    COALESCE(SUM(oi.quantity * p.cost_price), 0.00) AS total_cost_basis,
    COALESCE(SUM(oi.total_price) - SUM(oi.quantity * p.cost_price), 0.00) AS net_profit
FROM products p
JOIN categories cat ON p.category_id = cat.category_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.sku, p.name, cat.name, p.price, p.cost_price;

CREATE VIEW monthly_sales_summary_view AS
SELECT
    TO_CHAR(o.order_date, 'YYYY-MM') AS sales_month,
    COUNT(DISTINCT o.order_id) AS total_orders_count,
    COUNT(DISTINCT o.customer_id) AS unique_customers_count,
    SUM(o.total_amount) AS monthly_gross_revenue,
    SUM(o.tax_amount) AS monthly_tax_collected,
    SUM(o.discount_amount) AS monthly_discounts_given,
    AVG(o.total_amount) AS average_order_value,
    SUM(CASE WHEN o.status = 'Delivered' THEN o.total_amount ELSE 0.00 END) AS revenue_delivered,
    SUM(CASE WHEN o.status = 'Pending' THEN o.total_amount ELSE 0.00 END) AS revenue_pending
FROM orders o
GROUP BY TO_CHAR(o.order_date, 'YYYY-MM')
ORDER BY sales_month DESC;

GRANT ALL PRIVILEGES ON TABLE categories TO app_admin;
GRANT ALL PRIVILEGES ON TABLE customers TO app_admin;
GRANT ALL PRIVILEGES ON TABLE products TO app_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO app_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;
GRANT ALL PRIVILEGES ON TABLE sales_analytics_view TO app_admin;
GRANT ALL PRIVILEGES ON TABLE product_performance_view TO app_admin;
GRANT ALL PRIVILEGES ON TABLE monthly_sales_summary_view TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_writer;
GRANT SELECT ON TABLE sales_analytics_view TO app_writer;
GRANT SELECT ON TABLE product_performance_view TO app_writer;
GRANT SELECT ON TABLE monthly_sales_summary_view TO app_writer;

GRANT SELECT ON TABLE categories TO app_reader;
GRANT SELECT ON TABLE customers TO app_reader;
GRANT SELECT ON TABLE products TO app_reader;
GRANT SELECT ON TABLE orders TO app_reader;
GRANT SELECT ON TABLE order_items TO app_reader;
GRANT SELECT ON TABLE audit_logs TO app_reader;
GRANT SELECT ON TABLE sales_analytics_view TO app_reader;
GRANT SELECT ON TABLE product_performance_view TO app_reader;
GRANT SELECT ON TABLE monthly_sales_summary_view TO app_reader;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer;