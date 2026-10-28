DROP VIEW IF EXISTS product_performance_matrix;
DROP VIEW IF EXISTS customer_value_segmentation;
DROP VIEW IF EXISTS monthly_sales_summary;

DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS product_category_mapping;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;

CREATE OR REPLACE FUNCTION public.clean_up_roles() RETURNS void AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'report_analyst') THEN
        EXECUTE 'REVOKE ALL ON SCHEMA public FROM report_analyst';
        EXECUTE 'DROP USER report_analyst';
    END IF;
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'order_processor') THEN
        EXECUTE 'REVOKE ALL ON SCHEMA public FROM order_processor';
        EXECUTE 'DROP USER order_processor';
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT public.clean_up_roles();
DROP FUNCTION public.clean_up_roles();

CREATE USER report_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER order_processor WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_name VARCHAR(150) NOT NULL,
    location_city VARCHAR(100) NOT NULL,
    location_country VARCHAR(100) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(75) NOT NULL,
    last_name VARCHAR(75) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    signup_date DATE DEFAULT CURRENT_DATE,
    loyalty_tier VARCHAR(20) DEFAULT 'Bronze',
    is_active BOOLEAN DEFAULT TRUE,
    preferences JSONB,
    metadata JSONB
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INT,
    FOREIGN KEY (parent_category_id) REFERENCES categories(category_id)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(6, 2),
    dimensions_json JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_category_mapping (
    product_id INT NOT NULL,
    category_id INT NOT NULL,
    PRIMARY KEY (product_id, category_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INT NOT NULL,
    warehouse_id INT NOT NULL,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    reorder_point INT DEFAULT 10,
    last_restocked TIMESTAMP WITH TIME ZONE,
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id),
    CONSTRAINT chk_quantity CHECK (quantity_on_hand >= 0),
    CONSTRAINT chk_reserved CHECK (quantity_reserved >= 0)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_address TEXT NOT NULL,
    shipping_country VARCHAR(100) NOT NULL,
    order_status VARCHAR(50) NOT NULL,
    total_tax NUMERIC(12, 2) DEFAULT 0.00,
    total_shipping NUMERIC(12, 2) DEFAULT 0.00,
    total_discount NUMERIC(12, 2) DEFAULT 0.00,
    net_amount NUMERIC(12, 2) DEFAULT 0.00,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    FOREIGN KEY (order_id) REFERENCES orders(order_id),
    FOREIGN KEY (product_id) REFERENCES products(product_id),
    CONSTRAINT chk_qty_positive CHECK (quantity > 0)
);

CREATE VIEW customer_value_segmentation AS
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.loyalty_tier,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.net_amount), 0) AS lifetime_value,
    COALESCE(AVG(o.net_amount), 0) AS average_order_value,
    MAX(o.order_date) AS last_order_date,
    CASE
        WHEN COALESCE(SUM(o.net_amount), 0) >= 10000 THEN 'VIP Platinum'
        WHEN COALESCE(SUM(o.net_amount), 0) >= 5000 AND COALESCE(SUM(o.net_amount), 0) < 10000 THEN 'Gold Preferred'
        WHEN COALESCE(SUM(o.net_amount), 0) >= 1000 AND COALESCE(SUM(o.net_amount), 0) < 5000 THEN 'Silver Regular'
        ELSE 'Standard'
    END AS calculated_segment,
    CASE
        WHEN MAX(o.order_date) >= CURRENT_TIMESTAMP - INTERVAL '30 days' THEN 'Active'
        WHEN MAX(o.order_date) >= CURRENT_TIMESTAMP - INTERVAL '90 days' THEN 'Lapsed'
        ELSE 'Churned'
    END AS activity_status
FROM
    customers c
LEFT JOIN
    orders o ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id, c.first_name, c.last_name, c.email, c.loyalty_tier;

CREATE VIEW monthly_sales_summary AS
SELECT
    DATE_TRUNC('month', o.order_date)::DATE AS sales_month,
    cat.category_name,
    COUNT(DISTINCT o.order_id) AS total_orders_count,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.quantity * oi.unit_price) AS gross_sales_amount,
    SUM(oi.discount_amount) AS total_discounts_given,
    SUM((oi.quantity * oi.unit_price) - oi.discount_amount) AS net_sales_amount,
    SUM(oi.quantity * p.cost_price) AS cost_of_goods_sold,
    SUM((oi.quantity * oi.unit_price) - oi.discount_amount) - SUM(oi.quantity * p.cost_price) AS gross_profit,
    ROUND(
        (SUM((oi.quantity * oi.unit_price) - oi.discount_amount) - SUM(oi.quantity * p.cost_price)) /
        NULLIF(SUM((oi.quantity * oi.unit_price) - oi.discount_amount), 0) * 100,
        2
    ) AS gross_profit_margin_percent
FROM
    orders o
JOIN
    order_items oi ON o.order_id = oi.order_id
JOIN
    products p ON oi.product_id = p.product_id
JOIN
    product_category_mapping pcm ON p.product_id = pcm.product_id
JOIN
    categories cat ON pcm.category_id = cat.category_id
GROUP BY
    DATE_TRUNC('month', o.order_date),
    cat.category_name;

CREATE VIEW product_performance_matrix AS
WITH product_sales AS (
    SELECT
        p.product_id,
        p.sku,
        p.product_name,
        p.price,
        COALESCE(SUM(oi.quantity), 0) AS units_sold,
        COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_revenue,
        COALESCE(SUM(oi.discount_amount), 0) AS total_discount
    FROM
        products p
    LEFT JOIN
        order_items oi ON p.product_id = oi.product_id
    GROUP BY
        p.product_id, p.sku, p.product_name, p.price
),
ranked_sales AS (
    SELECT
        ps.product_id,
        ps.sku,
        ps.product_name,
        ps.price,
        ps.units_sold,
        ps.total_revenue,
        DENSE_RANK() OVER (ORDER BY ps.total_revenue DESC) AS revenue_rank,
        DENSE_RANK() OVER (ORDER BY ps.units_sold DESC) AS sales_volume_rank,
        SUM(ps.total_revenue) OVER () AS global_revenue,
        CASE
            WHEN SUM(ps.total_revenue) OVER () > 0 THEN
                ROUND((ps.total_revenue / SUM(ps.total_revenue) OVER ()) * 100, 4)
            ELSE 0
        END AS percent_contribution
    FROM
        product_sales ps
)
SELECT
    rs.product_id,
    rs.sku,
    rs.product_name,
    rs.price,
    rs.units_sold,
    rs.total_revenue,
    rs.revenue_rank,
    rs.sales_volume_rank,
    rs.percent_contribution,
    CASE
        WHEN rs.revenue_rank <= 5 THEN 'Top Seller Tier A'
        WHEN rs.revenue_rank <= 15 THEN 'Moderate Seller Tier B'
        ELSE 'Low Volume Tier C'
    END AS performance_bracket,
    CASE
        WHEN rs.percent_contribution > 10.0 THEN 'Critical Core Product'
        WHEN rs.percent_contribution > 2.0 THEN 'Stable Revenue Generator'
        ELSE 'Long Tail Item'
    END AS operational_importance
FROM
    ranked_sales rs;

INSERT INTO categories (category_id, category_name, description, parent_category_id) VALUES
(1, 'Electronics', 'Consumer electronics and gadgets', NULL),
(2, 'Computers', 'Laptops, Desktops and Accessories', 1),
(3, 'Smartphones', 'Mobile phones and smart devices', 1),
(4, 'Home Appliances', 'Kitchen and living room appliances', NULL),
(5, 'Smart Kitchen', 'Connected kitchen appliances', 4);

INSERT INTO products (product_id, sku, product_name, description, price, cost_price, weight_kg, dimensions_json) VALUES
(1, 'PRD-EL-COMP-001', 'Quantum Laptop Pro', 'High-end developer laptop with 64GB RAM', 2499.99, 1500.00, 1.85, '{"width": 35.5, "height": 1.5, "depth": 24.0, "unit": "cm"}'),
(2, 'PRD-EL-COMP-002', 'LiteBook Air Max', 'Thin and light notebook with 18hr battery', 1299.50, 800.00, 1.20, '{"width": 30.4, "height": 1.1, "depth": 21.2, "unit": "cm"}'),
(3, 'PRD-EL-SMART-003', 'Phonex 15 Ultra', 'Flagship phone with 200MP camera system', 1099.00, 600.00, 0.22, '{"width": 7.5, "height": 16.1, "depth": 0.8, "unit": "cm"}'),
(4, 'PRD-HA-KIT-004', 'SmartBrew Elite 5000', 'WiFi connected espresso machine with grinder', 899.00, 450.00, 8.50, '{"width": 28.0, "height": 40.0, "depth": 38.0, "unit": "cm"}'),
(5, 'PRD-HA-KIT-005', 'ThermoCooker Multipot', 'Smart multi-cooker with companion app integration', 299.00, 150.00, 5.20, '{"width": 32.0, "height": 31.0, "depth": 32.0, "unit": "cm"}');

INSERT INTO product_category_mapping (product_id, category_id) VALUES
(1, 1), (1, 2),
(2, 1), (2, 2),
(3, 1), (3, 3),
(4, 4), (4, 5),
(5, 4), (5, 5);

INSERT INTO warehouses (warehouse_id, warehouse_name, location_city, location_country) VALUES
(1, 'Logistics Hub North', 'Hamburg', 'Germany'),
(2, 'Schenker Logistics West', 'Rotterdam', 'Netherlands'),
(3, 'Alpine Depot South', 'Zurich', 'Switzerland');

INSERT INTO inventory (product_id, warehouse_id, quantity_on_hand, quantity_reserved, reorder_point) VALUES
(1, 1, 120, 15, 20),
(1, 2, 80, 5, 20),
(2, 1, 250, 45, 30),
(2, 2, 110, 10, 30),
(3, 1, 400, 80, 50),
(3, 2, 350, 60, 50),
(3, 3, 100, 0, 20),
(4, 1, 45, 8, 10),
(4, 2, 60, 12, 10),
(5, 1, 180, 35, 25),
(5, 2, 220, 40, 25);

INSERT INTO customers (customer_id, first_name, last_name, email, phone_number, loyalty_tier, preferences, metadata) VALUES
(1, 'Alice', 'Smith', 'alice.smith@enterprise.com', '+491701111111', 'Gold', '{"communication_channel": "email", "category_interests": ["Electronics", "Computers"]}', '{"acquisition_source": "AdWords", "company": "Tech Solutions Gmbh"}'),
(2, 'Bob', 'Johnson', 'bob.johnson@retail-world.org', '+31612222222', 'Silver', '{"communication_channel": "sms", "category_interests": ["Smart Kitchen"]}', '{"acquisition_source": "Organic Search", "notes": "Prefers late delivery"}'),
(3, 'Charlie', 'Muller', 'charlie.muller@swissnet.ch', '+41793333333', 'Platinum', '{"communication_channel": "email", "category_interests": ["Electronics", "Smartphones", "Smart Kitchen"]}', '{"acquisition_source": "Referred", "is_vip": true}'),
(4, 'Diana', 'Prince', 'diana.prince@themscira.net', NULL, 'Bronze', '{"communication_channel": "none"}', '{"notes": "Do not call"}');

INSERT INTO orders (order_id, customer_id, order_date, shipping_address, shipping_country, order_status, total_tax, total_shipping, total_discount, net_amount) VALUES
(1, 1, '2024-01-10 14:32:00+01', 'Mullerstrasse 45, Berlin, 13349', 'Germany', 'SHIPPED', 382.49, 15.00, 100.00, 2414.98),
(2, 2, '2024-01-15 09:12:00+01', 'Damrak 12, Amsterdam, 1012 LG', 'Netherlands', 'DELIVERED', 198.81, 10.00, 25.00, 1283.50),
(3, 3, '2024-02-01 18:45:00+01', 'Bahnhofstrasse 101, Zurich, 8001', 'Switzerland', 'DELIVERED', 720.50, 25.00, 300.00, 4522.50),
(4, 1, '2024-02-18 10:05:00+01', 'Mullerstrasse 45, Berlin, 13349', 'Germany', 'PROCESSING', 165.31, 15.00, 0.00, 1114.00),
(5, 4, '2024-02-20 11:30:00+01', 'Central Ave 22, Athens, 10431', 'Greece', 'PROCESSING', 44.85, 8.50, 10.00, 297.50);

INSERT INTO order_items (order_item_id, order_id, product_id, quantity, unit_price, discount_amount) VALUES
(1, 1, 1, 1, 2499.99, 100.00),
(2, 2, 2, 1, 1299.50, 25.00),
(3, 3, 1, 1, 2499.99, 150.00),
(4, 3, 3, 2, 1099.00, 150.00),
(5, 3, 5, 1, 299.00, 0.00),
(6, 4, 3, 1, 1099.00, 0.00),
(7, 5, 5, 1, 299.00, 10.00);

SELECT setval(pg_get_serial_sequence('categories', 'category_id'), COALESCE(MAX(category_id), 1)) FROM categories;
SELECT setval(pg_get_serial_sequence('products', 'product_id'), COALESCE(MAX(product_id), 1)) FROM products;
SELECT setval(pg_get_serial_sequence('warehouses', 'warehouse_id'), COALESCE(MAX(warehouse_id), 1)) FROM warehouses;
SELECT setval(pg_get_serial_sequence('customers', 'customer_id'), COALESCE(MAX(customer_id), 1)) FROM customers;
SELECT setval(pg_get_serial_sequence('orders', 'order_id'), COALESCE(MAX(order_id), 1)) FROM orders;
SELECT setval(pg_get_serial_sequence('order_items', 'order_item_id'), COALESCE(MAX(order_item_id), 1)) FROM order_items;

ALTER TABLE customers ADD COLUMN notes TEXT;
ALTER TABLE products ADD COLUMN is_discontinued BOOLEAN DEFAULT FALSE;
ALTER TABLE warehouses ADD COLUMN contact_email VARCHAR(255);

GRANT USAGE ON SCHEMA public TO report_analyst;
GRANT USAGE ON SCHEMA public TO order_processor;

GRANT SELECT ON customer_value_segmentation TO report_analyst;
GRANT SELECT ON monthly_sales_summary TO report_analyst;
GRANT SELECT ON product_performance_matrix TO report_analyst;
GRANT SELECT ON products TO report_analyst;
GRANT SELECT ON categories TO report_analyst;
GRANT SELECT ON product_category_mapping TO report_analyst;

GRANT SELECT, INSERT, UPDATE ON orders TO order_processor;
GRANT SELECT, INSERT, UPDATE ON order_items TO order_processor;
GRANT SELECT, UPDATE ON inventory TO order_processor;
GRANT SELECT ON products TO order_processor;
GRANT SELECT ON customers TO order_processor;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO order_processor;