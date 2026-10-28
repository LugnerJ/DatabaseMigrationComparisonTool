DROP VIEW IF EXISTS financial_reporting_matrix;
DROP VIEW IF EXISTS customer_revenue_summary;
DROP VIEW IF EXISTS supplier_stock_analysis;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS audit_logs;

DROP USER IF EXISTS migration_admin_user;
DROP USER IF EXISTS migration_readonly_user;

CREATE USER migration_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE suppliers (
    supplier_id BIGSERIAL PRIMARY KEY,
    supplier_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(100),
    contact_email VARCHAR(150),
    contact_phone VARCHAR(50),
    country VARCHAR(100) DEFAULT 'Unknown',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    supplier_id BIGINT REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    unit_price DECIMAL(12, 2) NOT NULL,
    discount_rate DECIMAL(5, 4) DEFAULT 0.0000,
    stock_quantity INTEGER DEFAULT 0,
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_address TEXT,
    shipping_city VARCHAR(100),
    shipping_country VARCHAR(100),
    order_status VARCHAR(50) DEFAULT 'Pending',
    total_tax DECIMAL(12, 2) DEFAULT 0.00,
    total_discount DECIMAL(12, 2) DEFAULT 0.00,
    total_amount DECIMAL(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INTEGER NOT NULL,
    unit_price DECIMAL(12, 2) NOT NULL,
    discount_applied DECIMAL(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(50) NOT NULL,
    executed_by VARCHAR(100) DEFAULT CURRENT_USER,
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_value_serialized TEXT,
    new_value_serialized TEXT
);

ALTER TABLE suppliers ADD COLUMN supplier_rating DECIMAL(3, 2) DEFAULT 5.00;

INSERT INTO suppliers (supplier_name, contact_name, contact_email, contact_phone, country, supplier_rating) VALUES
('Global Logistics Inc', 'John Doe', 'john.doe@globallogistics.com', '+1-555-0199', 'United States', 4.80),
('Eurasia Parts Ltd', 'Sven Goran', 'sven.goran@eurasiaparts.com', '+46-8-123456', 'Sweden', 4.20),
('Pacific Electronics', 'Mei Ling', 'mei.ling@pacificelectronics.com', '+86-21-98765432', 'China', 4.95),
('South American Agro', 'Carlos Gomez', 'carlos.gomez@saagro.com', '+54-11-45678901', 'Argentina', 3.90),
('African Safari Outfitter', 'Abebe Bikila', 'abebe@safarioutfitters.com', '+251-11-123456', 'Ethiopia', 4.50);

INSERT INTO customers (first_name, last_name, email, phone, date_of_birth, loyalty_points) VALUES
('Alice', 'Smith', 'alice.smith@example.com', '555-0101', '1985-04-12', 150),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0102', '1990-09-23', 45),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0103', '1978-11-02', 1200),
('Diana', 'Prince', 'diana.prince@example.com', '555-0104', '1982-05-18', 340),
('Evan', 'Wright', 'evan.wright@example.com', '555-0105', '1995-12-30', 10);

INSERT INTO products (supplier_id, sku, product_name, product_description, unit_price, discount_rate, stock_quantity) VALUES
(1, 'LOG-BOX-01', 'Heavy Duty Cargo Box', 'Double-walled corrugated box for shipping heavy items.', 12.50, 0.0500, 500),
(2, 'EUR-GEAR-99', 'Precision Metal Gear', 'High durability steel alloy gear for industrial machinery.', 145.00, 0.1000, 45),
(3, 'PAC-CHIP-X2', 'Microcontroller Unit X2', 'Low power consumption MCU with integrated Wi-Fi and Bluetooth.', 3.45, 0.0000, 10000),
(4, 'ARG-SOY-BAG', 'Organic Soy Soybeans 50kg', 'Premium quality organic soybeans sourced from South America.', 65.00, 0.0000, 120),
(5, 'AFR-TENT-04', '4-Person Safari Tent', 'Waterproof, heavy duty canvas tent suitable for extreme conditions.', 380.00, 0.1500, 15);

INSERT INTO orders (customer_id, order_date, shipping_address, shipping_city, shipping_country, order_status, total_tax, total_discount, total_amount) VALUES
(1, '2023-10-01 10:30:00+00', '123 Pine St', 'Seattle', 'United States', 'Completed', 10.50, 5.00, 150.00),
(2, '2023-10-05 14:15:00+00', '456 Oak Ave', 'Portland', 'United States', 'Pending', 5.00, 0.00, 65.00),
(3, '2023-10-10 09:00:00+00', '789 Maple Rd', 'Boston', 'United States', 'Completed', 120.00, 80.00, 1140.00),
(4, '2023-10-12 16:45:00+00', '101 Birch Blvd', 'Austin', 'United States', 'Processing', 35.00, 20.00, 395.00),
(5, '2023-10-15 11:20:00+00', '202 Cedar Lane', 'Miami', 'United States', 'Cancelled', 0.00, 0.00, 12.50);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied) VALUES
(1, 1, 12, 12.50, 5.00),
(2, 4, 1, 65.00, 0.00),
(3, 2, 8, 145.00, 80.00),
(4, 5, 1, 380.00, 20.00),
(5, 1, 1, 12.50, 0.00);

INSERT INTO audit_logs (table_name, operation_type, old_value_serialized, new_value_serialized) VALUES
('suppliers', 'INSERT', NULL, '{"supplier_name": "Global Logistics Inc", "country": "United States"}'),
('customers', 'INSERT', NULL, '{"email": "alice.smith@example.com", "loyalty_points": 150}'),
('products', 'INSERT', NULL, '{"sku": "LOG-BOX-01", "unit_price": 12.50}'),
('orders', 'INSERT', NULL, '{"order_id": 1, "total_amount": 150.00}'),
('order_items', 'INSERT', NULL, '{"order_id": 1, "product_id": 1, "quantity": 12}');

CREATE VIEW customer_revenue_summary AS
WITH order_details AS (
    SELECT 
        o.order_id,
        o.customer_id,
        o.order_date,
        o.order_status,
        oi.product_id,
        oi.quantity,
        oi.unit_price,
        oi.discount_applied,
        (oi.quantity * oi.unit_price) - oi.discount_applied AS line_item_total
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
),
customer_aggregates AS (
    SELECT
        od.customer_id,
        COUNT(DISTINCT od.order_id) AS total_orders,
        SUM(od.line_item_total) AS total_spent,
        MIN(od.order_date) AS first_order_date,
        MAX(od.order_date) AS last_order_date,
        AVG(od.line_item_total) AS average_order_item_value,
        SUM(CASE WHEN od.order_status = 'Completed' THEN od.line_item_total ELSE 0 END) AS completed_order_spent,
        SUM(CASE WHEN od.order_status = 'Cancelled' THEN od.line_item_total ELSE 0 END) AS cancelled_order_value
    FROM order_details od
    GROUP BY od.customer_id
)
SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    c.email,
    c.loyalty_points,
    COALESCE(ca.total_orders, 0) AS total_orders_placed,
    COALESCE(ca.total_spent, 0.00) AS lifetime_value,
    COALESCE(ca.completed_order_spent, 0.00) AS actual_revenue,
    COALESCE(ca.cancelled_order_value, 0.00) AS lost_revenue,
    COALESCE(ca.average_order_item_value, 0.00) AS avg_item_value,
    ca.first_order_date,
    ca.last_order_date,
    CASE 
        WHEN ca.total_spent > 10000 THEN 'VIP Gold'
        WHEN ca.total_spent > 5000 THEN 'VIP Silver'
        WHEN ca.total_spent > 1000 THEN 'Regular High'
        WHEN ca.total_spent > 0 THEN 'Regular Low'
        ELSE 'Prospect'
    END AS customer_tier,
    CURRENT_TIMESTAMP AS calculated_at
FROM customers c
LEFT JOIN customer_aggregates ca ON c.customer_id = ca.customer_id;

CREATE VIEW supplier_stock_analysis AS
WITH product_stats AS (
    SELECT
        p.supplier_id,
        COUNT(p.product_id) AS total_products,
        SUM(p.stock_quantity) AS total_inventory,
        AVG(p.unit_price) AS average_unit_price,
        SUM(p.unit_price * p.stock_quantity) AS total_inventory_value,
        COUNT(CASE WHEN p.stock_quantity = 0 THEN 1 END) AS out_of_stock_count,
        COUNT(CASE WHEN p.stock_quantity > 0 AND p.stock_quantity <= 10 THEN 1 END) AS low_stock_count,
        COUNT(CASE WHEN p.is_discontinued THEN 1 END) AS discontinued_count
    FROM products p
    GROUP BY p.supplier_id
)
SELECT
    s.supplier_id,
    s.supplier_name,
    s.country,
    s.supplier_rating,
    COALESCE(ps.total_products, 0) AS unique_products_supplied,
    COALESCE(ps.total_inventory, 0) AS stock_on_hand,
    COALESCE(ps.average_unit_price, 0.00) AS avg_product_price,
    COALESCE(ps.total_inventory_value, 0.00) AS estimated_stock_value,
    COALESCE(ps.out_of_stock_count, 0) AS items_out_of_stock,
    COALESCE(ps.low_stock_count, 0) AS items_low_stock,
    COALESCE(ps.discontinued_count, 0) AS items_discontinued,
    CASE
        WHEN ps.total_inventory_value > 50000 THEN 'Strategic Partner'
        WHEN ps.total_inventory_value > 10000 THEN 'Key Supplier'
        ELSE 'Standard Supplier'
    END AS supplier_classification,
    (SELECT COUNT(DISTINCT oi.order_id)
     FROM order_items oi
     JOIN products p2 ON oi.product_id = p2.product_id
     WHERE p2.supplier_id = s.supplier_id) AS total_orders_fulfilled
FROM suppliers s
LEFT JOIN product_stats ps ON s.supplier_id = ps.supplier_id;

CREATE VIEW financial_reporting_matrix AS
WITH quarterly_sales AS (
    SELECT
        EXTRACT(YEAR FROM o.order_date) AS sales_year,
        EXTRACT(QUARTER FROM o.order_date) AS sales_quarter,
        p.supplier_id,
        SUM(oi.quantity * oi.unit_price) AS gross_sales,
        SUM(oi.discount_applied) AS total_discounts,
        SUM((oi.quantity * oi.unit_price) - oi.discount_applied) AS net_sales
    FROM orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN products p ON oi.product_id = p.product_id
    WHERE o.order_status IN ('Completed', 'Processing')
    GROUP BY 
        EXTRACT(YEAR FROM o.order_date),
        EXTRACT(QUARTER FROM o.order_date),
        p.supplier_id
),
supplier_perf AS (
    SELECT
        qs.sales_year,
        qs.sales_quarter,
        qs.supplier_id,
        s.supplier_name,
        s.country,
        qs.gross_sales,
        qs.total_discounts,
        qs.net_sales,
        SUM(qs.net_sales) OVER (PARTITION BY qs.sales_year, qs.sales_quarter) AS total_quarterly_market_sales,
        ROUND((qs.net_sales / SUM(qs.net_sales) OVER (PARTITION BY qs.sales_year, qs.sales_quarter)) * 100, 2) AS market_share_percentage
    FROM quarterly_sales qs
    JOIN suppliers s ON qs.supplier_id = s.supplier_id
)
SELECT
    sp.sales_year,
    sp.sales_quarter,
    sp.supplier_id,
    sp.supplier_name,
    sp.country,
    sp.gross_sales,
    sp.total_discounts,
    sp.net_sales,
    sp.total_quarterly_market_sales,
    sp.market_share_percentage,
    RANK() OVER (PARTITION BY sp.sales_year, sp.sales_quarter ORDER BY sp.net_sales DESC) AS supplier_rank_in_quarter
FROM supplier_perf sp;

GRANT USAGE ON SCHEMA public TO migration_admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO migration_admin_user;

GRANT USAGE ON SCHEMA public TO migration_readonly_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly_user;