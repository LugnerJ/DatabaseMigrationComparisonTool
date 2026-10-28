-- Drop existing views if they exist to prevent dependency conflicts during migration
DROP VIEW IF EXISTS monthly_sales_cohort;
DROP VIEW IF EXISTS product_sales_analytics;
DROP VIEW IF EXISTS order_financial_summary;

-- Drop existing tables if they exist in reverse order of foreign key dependency
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS supplier_orders;

-- Drop existing roles if they exist
DROP ROLE IF EXISTS billing_admin;
DROP ROLE IF EXISTS inventory_manager;
DROP ROLE IF EXISTS report_analyst;

-- Create application database roles with explicit password requirements
CREATE ROLE billing_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE inventory_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE report_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

-- Create Categories Table
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id INT REFERENCES categories(category_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create Customers Table
CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    loyalty_points INTEGER DEFAULT 0 CHECK (loyalty_points >= 0),
    metadata JSONB,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create Products Table
CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    category_id INT REFERENCES categories(category_id),
    price NUMERIC(12, 2) NOT NULL CHECK (price >= 0.00),
    compare_at_price NUMERIC(12, 2) CHECK (compare_at_price >= 0.00),
    cost_price NUMERIC(12, 2) CHECK (cost_price >= 0.00),
    quantity_in_stock INT DEFAULT 0 CHECK (quantity_in_stock >= 0),
    reorder_level INT DEFAULT 10 CHECK (reorder_level >= 0),
    weight_kg NUMERIC(6, 2) CHECK (weight_kg > 0.00),
    is_taxable BOOLEAN DEFAULT TRUE,
    attributes JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create Orders Table
CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id),
    order_number VARCHAR(100) NOT NULL UNIQUE,
    order_status VARCHAR(50) DEFAULT 'Pending',
    total_tax NUMERIC(12, 2) DEFAULT 0.00 CHECK (total_tax >= 0.00),
    total_shipping NUMERIC(12, 2) DEFAULT 0.00 CHECK (total_shipping >= 0.00),
    total_discount NUMERIC(12, 2) DEFAULT 0.00 CHECK (total_discount >= 0.00),
    total_amount NUMERIC(12, 2) DEFAULT 0.00 CHECK (total_amount >= 0.00),
    shipping_address_street VARCHAR(255),
    shipping_address_city VARCHAR(100),
    shipping_address_state VARCHAR(100),
    shipping_address_postal_code VARCHAR(20),
    shipping_address_country VARCHAR(100),
    payment_method VARCHAR(50),
    payment_status VARCHAR(50) DEFAULT 'Unpaid',
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipped_at TIMESTAMP WITH TIME ZONE
);

-- Create Order Items Table
CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id),
    product_id BIGINT REFERENCES products(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 2) NOT NULL CHECK (unit_price >= 0.00),
    discount_amount NUMERIC(12, 2) DEFAULT 0.00 CHECK (discount_amount >= 0.00),
    tax_rate NUMERIC(5, 2) DEFAULT 0.00 CHECK (tax_rate >= 0.00),
    tax_amount NUMERIC(12, 2) DEFAULT 0.00 CHECK (tax_amount >= 0.00),
    total_item_amount NUMERIC(12, 2) DEFAULT 0.00 CHECK (total_item_amount >= 0.00)
);

-- Create Inventory Logs Table for stock tracking
CREATE TABLE inventory_logs (
    log_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id),
    change_amount INT NOT NULL,
    reason VARCHAR(255),
    reference_id VARCHAR(100),
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Create Supplier Orders Table for supply chain monitoring
CREATE TABLE supplier_orders (
    supplier_order_id BIGSERIAL PRIMARY KEY,
    supplier_name VARCHAR(255) NOT NULL,
    order_date DATE NOT NULL,
    status VARCHAR(50) DEFAULT 'Draft',
    estimated_delivery_date DATE,
    actual_delivery_date DATE,
    shipping_cost NUMERIC(12, 2) DEFAULT 0.00 CHECK (shipping_cost >= 0.00),
    total_cost NUMERIC(12, 2) DEFAULT 0.00 CHECK (total_cost >= 0.00),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

-- Index creation for system performance optimization
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_placed_at ON orders(placed_at);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_inventory_logs_product ON inventory_logs(product_id);
CREATE INDEX idx_customers_email ON customers(email);

-- View: Complex Order Financial Summary mapping calculations and validation checks
CREATE OR REPLACE VIEW order_financial_summary AS
SELECT
    o.order_id,
    o.order_number,
    o.placed_at,
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_full_name,
    c.email AS customer_email,
    SUM(oi.quantity) AS total_items_ordered,
    SUM(oi.unit_price * oi.quantity) AS subtotal,
    o.total_discount,
    o.total_tax,
    o.total_shipping,
    (SUM(oi.unit_price * oi.quantity) - o.total_discount + o.total_tax + o.total_shipping) AS calculated_grand_total,
    o.total_amount AS recorded_grand_total,
    CASE
        WHEN ABS((SUM(oi.unit_price * oi.quantity) - o.total_discount + o.total_tax + o.total_shipping) - o.total_amount) < 0.01 THEN 'MATCH'
        ELSE 'MISMATCH'
    END AS balance_check
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_number, o.placed_at, c.customer_id, c.first_name, c.last_name, c.email, o.total_discount, o.total_tax, o.total_shipping, o.total_amount;

-- View: Product Sales and Profit Margin Analytics
CREATE OR REPLACE VIEW product_sales_analytics AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    cat.category_name,
    COALESCE(SUM(oi.quantity), 0) AS total_quantity_sold,
    COALESCE(SUM(oi.total_item_amount), 0.00) AS total_revenue,
    COALESCE(SUM(oi.quantity * p.cost_price), 0.00) AS total_cost,
    COALESCE(SUM(oi.total_item_amount) - SUM(oi.quantity * p.cost_price), 0.00) AS net_profit,
    CASE
        WHEN COALESCE(SUM(oi.total_item_amount), 0.00) = 0 THEN 0.00
        ELSE ROUND((COALESCE(SUM(oi.total_item_amount) - SUM(oi.quantity * p.cost_price), 0.00) / COALESCE(SUM(oi.total_item_amount), 1.00)) * 100, 2)
    END AS margin_percentage
FROM products p
LEFT JOIN categories cat ON p.category_id = cat.category_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.sku, p.product_name, cat.category_name;

-- View: Customer Cohort Segmentation View based on Metadata and Order Patterns
CREATE OR REPLACE VIEW monthly_sales_cohort AS
SELECT
    to_char(o.placed_at, 'YYYY-MM') AS sales_month,
    c.metadata->>'segment' AS customer_segment,
    COUNT(DISTINCT o.order_id) AS total_orders,
    COUNT(DISTINCT o.customer_id) AS unique_customers,
    SUM(o.total_amount) AS total_revenue,
    AVG(o.total_amount) AS average_order_value,
    SUM(SUM(o.total_amount)) OVER (PARTITION BY c.metadata->>'segment' ORDER BY to_char(o.placed_at, 'YYYY-MM')) AS cumulative_revenue_by_segment
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY to_char(o.placed_at, 'YYYY-MM'), c.metadata->>'segment';

-- Insert Base Categories
INSERT INTO categories (category_name, description) VALUES
('Electronics', 'Devices, gadgets, and consumer electrical products'),
('Computers', 'Laptops, desktops, structural processing devices'),
('Smartphones', 'Mobile networks, cellphones and portable units'),
('Audio', 'Sound systems, headphones, and related accessories'),
('Home Appliances', 'Kitchen processing units and household structures');

-- Update Parent Categories for recursive relationship verification
UPDATE categories SET parent_category_id = (SELECT category_id FROM categories WHERE category_name = 'Electronics')
WHERE category_name IN ('Computers', 'Smartphones', 'Audio');

-- Generate complex mock data for Products
INSERT INTO products (sku, product_name, category_id, price, compare_at_price, cost_price, quantity_in_stock, reorder_level, weight_kg, attributes)
SELECT
    'SKU-' || upper(substring(c.category_name from 1 for 3)) || '-' || lpad(val::text, 4, '0') AS sku,
    c.category_name || ' Item Model ' || val AS product_name,
    c.category_id,
    (15.99 + (val * 22.50))::NUMERIC(12,2) AS price,
    (20.00 + (val * 22.50) * 1.15)::NUMERIC(12,2) AS compare_at_price,
    (7.50 + (val * 11.25))::NUMERIC(12,2) AS cost_price,
    (150 - val * 7) AS quantity_in_stock,
    12 AS reorder_level,
    (0.45 * val)::NUMERIC(6,2) AS weight_kg,
    ('{"brand": "BrandOmni", "warranty_months": ' || ((val * 6) % 36 + 12) || '}')::jsonb AS attributes
FROM categories c
CROSS JOIN generate_series(1, 8) AS val;

-- Generate realistic Customers using string and array manipulation
INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, loyalty_points, metadata)
SELECT
    arr_first[1 + (val % 5)] AS first_name,
    arr_last[1 + (val % 5)] AS last_name,
    lower(arr_first[1 + (val % 5)]) || '.' || lower(arr_last[1 + (val % 5)]) || val || '@example-domain.com' AS email,
    '+1-555-' || lpad((val * 77)::text, 4, '0') AS phone_number,
    ('1985-04-12'::date + (val * '12 days'::interval))::date AS date_of_birth,
    (val * 25) AS loyalty_points,
    ('{"segment": "' || CASE WHEN val % 3 = 0 THEN 'VIP' WHEN val % 3 = 1 THEN 'Regular' ELSE 'New' END || '", "verified_user": true}')::jsonb AS metadata
FROM (
    SELECT
        ARRAY['Alvin', 'Beatrice', 'Charles', 'Diana', 'Edward'] AS arr_first,
        ARRAY['Miller', 'Baker', 'Clark', 'Davis', 'Evans'] AS arr_last,
        generate_series(1, 15) AS val
) sub;

-- Populating complex Orders, Items and auto-calculating overall metrics via a CTE
WITH order_generation AS (
    INSERT INTO orders (customer_id, order_number, order_status, total_tax, total_shipping, total_discount, total_amount, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_postal_code, shipping_address_country, payment_method, payment_status, placed_at)
    SELECT
        c.customer_id,
        'ORD-NO-' || to_char(CURRENT_TIMESTAMP, 'YYYYMMDD') || '-' || lpad(c.customer_id::text, 5, '0') AS order_number,
        'Completed' AS order_status,
        8.50 AS total_tax,
        4.99 AS total_shipping,
        5.00 AS total_discount,
        0.00 AS total_amount,
        'Street Row Address ' || c.customer_id AS shipping_address_street,
        'Metroville' AS shipping_address_city,
        'TX' AS shipping_address_state,
        '75001' AS shipping_address_postal_code,
        'USA' AS shipping_address_country,
        'Credit Card' AS payment_method,
        'Paid' AS payment_status,
        CURRENT_TIMESTAMP - (c.customer_id * '2 hours'::interval) AS placed_at
    FROM customers c
    WHERE c.customer_id <= 10
    RETURNING order_id, customer_id
),
items_linking AS (
    INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, tax_rate, tax_amount, total_item_amount)
    SELECT
        og.order_id,
        p.product_id,
        3 AS quantity,
        p.price AS unit_price,
        1.50 AS discount_amount,
        0.0825 AS tax_rate,
        ((p.price * 3 - 1.50) * 0.0825)::NUMERIC(12,2) AS tax_amount,
        ((p.price * 3 - 1.50) * 1.0825)::NUMERIC(12,2) AS total_item_amount
    FROM order_generation og
    JOIN products p ON p.product_id = (og.customer_id * 2)
    RETURNING order_id, total_item_amount
)
UPDATE orders o
SET total_amount = (
    SELECT COALESCE(SUM(il.total_item_amount), 0) + o.total_shipping - o.total_discount
    FROM items_linking il
    WHERE il.order_id = o.order_id
)
WHERE o.order_id IN (SELECT order_id FROM order_generation);

-- Schema Authorization and Permission structures execution
GRANT USAGE ON SCHEMA public TO report_analyst;
GRANT SELECT ON TABLE customers TO report_analyst;
GRANT SELECT ON TABLE products TO report_analyst;
GRANT SELECT ON TABLE categories TO report_analyst;
GRANT SELECT ON TABLE orders TO report_analyst;
GRANT SELECT ON TABLE order_items TO report_analyst;
GRANT SELECT ON TABLE order_financial_summary TO report_analyst;
GRANT SELECT ON TABLE product_sales_analytics TO report_analyst;
GRANT SELECT ON TABLE monthly_sales_cohort TO report_analyst;

GRANT USAGE ON SCHEMA public TO billing_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO billing_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO billing_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE customers TO billing_admin;
GRANT SELECT ON TABLE products TO billing_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO billing_admin;

GRANT USAGE ON SCHEMA public TO inventory_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO inventory_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO inventory_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE inventory_logs TO inventory_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE supplier_orders TO inventory_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO inventory_manager;