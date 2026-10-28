DROP VIEW IF EXISTS product_sales_variance;
DROP VIEW IF EXISTS customer_lifetime_value;
DROP VIEW IF EXISTS sales_by_category_monthly;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory_transactions;
DROP TABLE IF EXISTS product_supplier;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS customers;

DROP ROLE IF EXISTS reporting_analyst;
DROP ROLE IF EXISTS inventory_manager;
DROP ROLE IF EXISTS order_processor;

CREATE ROLE reporting_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE inventory_manager WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE order_processor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSONB,
    CONSTRAINT chk_email_format CHECK (email LIKE '%@%')
);

CREATE TABLE user_profiles (
    profile_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT UNIQUE REFERENCES customers(customer_id) ON DELETE CASCADE,
    preferred_language VARCHAR(10) DEFAULT 'en',
    currency_code VARCHAR(3) DEFAULT 'USD',
    shipping_address_line1 VARCHAR(255),
    shipping_address_line2 VARCHAR(255),
    shipping_city VARCHAR(100),
    shipping_state VARCHAR(100),
    shipping_postal_code VARCHAR(20),
    shipping_country VARCHAR(100),
    billing_address_line1 VARCHAR(255),
    billing_address_line2 VARCHAR(255),
    billing_city VARCHAR(100),
    billing_state VARCHAR(100),
    billing_postal_code VARCHAR(20),
    billing_country VARCHAR(100),
    avatar_url VARCHAR(2048)
);

CREATE TABLE product_categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT REFERENCES product_categories(category_id),
    category_name VARCHAR(100) NOT NULL,
    category_description TEXT,
    slug VARCHAR(150) UNIQUE NOT NULL,
    is_visible BOOLEAN DEFAULT TRUE
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT REFERENCES product_categories(category_id),
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(12, 4) NOT NULL CHECK (unit_price >= 0),
    compare_at_price NUMERIC(12, 4) CHECK (compare_at_price >= 0),
    cost_price NUMERIC(12, 4) CHECK (cost_price >= 0),
    weight_kg NUMERIC(8, 3) CHECK (weight_kg >= 0),
    dimensions_cm VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id BIGSERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(255),
    contact_email VARCHAR(255),
    contact_phone VARCHAR(50),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    website_url VARCHAR(2048)
);

CREATE TABLE product_supplier (
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    supplier_id BIGINT REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    supplier_sku VARCHAR(100),
    lead_time_days INTEGER DEFAULT 7 CHECK (lead_time_days >= 0),
    unit_cost NUMERIC(12, 4) NOT NULL CHECK (unit_cost >= 0),
    PRIMARY KEY (product_id, supplier_id)
);

CREATE TABLE inventory_transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    transaction_type VARCHAR(50) NOT NULL,
    quantity_change INTEGER NOT NULL,
    reference_document VARCHAR(100),
    transaction_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id),
    order_number VARCHAR(100) UNIQUE NOT NULL,
    order_status VARCHAR(50) NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITH TIME ZONE,
    shipped_date TIMESTAMP WITH TIME ZONE,
    subtotal_amount NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    tax_amount NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    shipping_amount NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    discount_amount NUMERIC(12, 4) DEFAULT 0.0000,
    total_amount NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    ip_address VARCHAR(45),
    user_agent VARCHAR(255)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id),
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 4) NOT NULL CHECK (unit_price >= 0),
    discount_amount NUMERIC(12, 4) DEFAULT 0.0000 CHECK (discount_amount >= 0),
    tax_rate NUMERIC(6, 4) DEFAULT 0.0000 CHECK (tax_rate >= 0),
    line_total NUMERIC(12, 4) NOT NULL DEFAULT 0.0000
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    shipment_status VARCHAR(50) NOT NULL,
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    shipping_weight_kg NUMERIC(8, 3)
);

CREATE TABLE shipment_items (
    shipment_id BIGINT REFERENCES shipments(shipment_id) ON DELETE CASCADE,
    order_item_id BIGINT REFERENCES order_items(order_item_id) ON DELETE CASCADE,
    quantity_shipped INTEGER NOT NULL CHECK (quantity_shipped > 0),
    PRIMARY KEY (shipment_id, order_item_id)
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(50) NOT NULL,
    record_id BIGINT,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN loyalty_points INTEGER DEFAULT 0;
ALTER TABLE products ADD COLUMN internal_notes TEXT;

INSERT INTO product_categories (category_name, slug, category_description) VALUES
('Electronics', 'electronics', 'Electronic items, gadgets, and accessories'),
('Home & Kitchen', 'home-kitchen', 'Kitchen appliances, furniture, and home decor'),
('Books', 'books', 'Physical and electronic books across all genres'),
('Clothing', 'clothing', 'Apparel, footwear, and accessories for all ages');

INSERT INTO products (category_id, sku, product_name, product_description, unit_price, compare_at_price, cost_price, weight_kg, dimensions_cm, tags)
SELECT 
    c.category_id,
    'SKU-' || upper(substring(c.slug from 1 for 3)) || '-' || LPAD(p_num::text, 4, '0') AS sku,
    'Product ' || p_num || ' in ' || c.category_name AS product_name,
    'Detailed description for product number ' || p_num || ' belonging to the category of ' || c.category_description AS product_description,
    (15.00 + (p_num * 4.25) + (c.category_id * 12.50))::numeric(12,4) AS unit_price,
    (25.00 + (p_num * 6.50) + (c.category_id * 18.00))::numeric(12,4) AS compare_at_price,
    (5.00 + (p_num * 2.10) + (c.category_id * 6.00))::numeric(12,4) AS cost_price,
    (0.25 + (p_num * 0.075))::numeric(8,3) AS weight_kg,
    (p_num % 10 + 10)::text || 'x' || (p_num % 5 + 8)::text || 'x' || (p_num % 3 + 4)::text AS dimensions_cm,
    ARRAY['tag-generic', 'tag-volume-' || p_num, 'category-' || c.slug]
FROM product_categories c
CROSS JOIN generate_series(1, 10) p_num;

INSERT INTO customers (first_name, last_name, email, phone_number, date_of_birth, metadata)
SELECT 
    'FirstName' || i AS first_name,
    'LastName' || i AS last_name,
    'customer' || i || '@example.com' AS email,
    '+1-555-01' || LPAD(i::text, 3, '0') AS phone_number,
    ('1975-01-01'::date + (i * 150 * interval '1 day'))::date AS date_of_birth,
    ('{"loyalty_tier": "' || (CASE WHEN i % 3 = 0 THEN 'Gold' WHEN i % 3 = 1 THEN 'Silver' ELSE 'Bronze' END) || '", "preferred_contact": "email"}')::jsonb
FROM generate_series(1, 15) i;

INSERT INTO user_profiles (customer_id, preferred_language, currency_code, shipping_address_line1, shipping_city, shipping_state, shipping_postal_code, shipping_country)
SELECT 
    customer_id,
    CASE WHEN customer_id % 3 = 0 THEN 'es' WHEN customer_id % 3 = 1 THEN 'fr' ELSE 'en' END,
    CASE WHEN customer_id % 2 = 0 THEN 'USD' ELSE 'EUR' END,
    customer_id || ' High Street' AS shipping_address_line1,
    'Cityville' AS shipping_city,
    'StateProvince' AS shipping_state,
    'PC-' || LPAD(customer_id::text, 4, '0') AS shipping_postal_code,
    CASE WHEN customer_id % 2 = 0 THEN 'USA' ELSE 'United Kingdom' END
FROM customers;

INSERT INTO suppliers (company_name, contact_name, contact_email, contact_phone, city, country)
VALUES 
('Apex Supply Corp', 'John Doe', 'john@apex.com', '123-456-7890', 'New York', 'USA'),
('Global Trade Ltd', 'Jane Smith', 'jane@globaltrade.co.uk', '44-20-1234-5678', 'London', 'United Kingdom');

INSERT INTO product_supplier (product_id, supplier_id, supplier_sku, lead_time_days, unit_cost)
SELECT 
    p.product_id,
    s.supplier_id,
    'SUP-' || p.sku,
    10 + (p.product_id % 5)::int,
    p.cost_price * 0.95
FROM products p
CROSS JOIN suppliers s
WHERE (p.product_id + s.supplier_id) % 2 = 0;

INSERT INTO orders (customer_id, order_number, order_status, order_date, required_date, shipping_amount, ip_address, user_agent)
SELECT 
    c.customer_id,
    'ORD-' || EXTRACT(YEAR FROM CURRENT_TIMESTAMP) || '-' || LPAD(c.customer_id::text, 4, '0') || '-' || o_num AS order_number,
    CASE WHEN o_num % 3 = 0 THEN 'Delivered' WHEN o_num % 3 = 1 THEN 'Shipped' ELSE 'Processing' END AS order_status,
    CURRENT_TIMESTAMP - (o_num * interval '2 days') AS order_date,
    CURRENT_TIMESTAMP + (o_num * interval '3 days') AS required_date,
    (7.50 + (o_num * 1.50))::numeric(12,4) AS shipping_amount,
    '192.168.10.' || (c.customer_id + o_num) AS ip_address,
    'Mozilla/5.0' AS user_agent
FROM customers c
CROSS JOIN generate_series(1, 2) o_num;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, tax_rate)
SELECT 
    o.order_id,
    p.product_id,
    ((o.order_id + p.product_id) % 4 + 1) AS quantity,
    p.unit_price,
    CASE WHEN (o.order_id + p.product_id) % 5 = 0 THEN (p.unit_price * 0.05)::numeric(12,4) ELSE 0.0000 END AS discount_amount,
    0.0750 AS tax_rate
FROM orders o
JOIN products p ON p.product_id = ((o.order_id % 10) + 1);

UPDATE order_items
SET line_total = (quantity * (unit_price - discount_amount) * (1.0000 + tax_rate))::numeric(12,4);

UPDATE orders o
SET 
    subtotal_amount = s.subtotal,
    tax_amount = s.tax,
    discount_amount = s.discount,
    total_amount = (s.subtotal - s.discount + s.tax + o.shipping_amount)::numeric(12,4)
FROM (
    SELECT 
        order_id,
        SUM(quantity * unit_price)::numeric(12,4) AS subtotal,
        SUM(quantity * (unit_price - discount_amount) * tax_rate)::numeric(12,4) AS tax,
        SUM(quantity * discount_amount)::numeric(12,4) AS discount
    FROM order_items
    GROUP BY order_id
) s
WHERE o.order_id = s.order_id;

INSERT INTO audit_logs (table_name, operation_type, record_id, old_values, new_values)
SELECT 
    'orders' AS table_name,
    'UPDATE_TOTALS' AS operation_type,
    order_id AS record_id,
    '{}'::jsonb AS old_values,
    ('{"total_amount": ' || total_amount || ', "subtotal_amount": ' || subtotal_amount || '}')::jsonb AS new_values
FROM orders
LIMIT 10;

CREATE INDEX idx_customers_email ON customers (email);
CREATE INDEX idx_products_sku ON products (sku);
CREATE INDEX idx_products_category ON products (category_id);
CREATE INDEX idx_orders_customer ON orders (customer_id);
CREATE INDEX idx_orders_status ON orders (order_status);
CREATE INDEX idx_order_items_order ON order_items (order_id);
CREATE INDEX idx_order_items_product ON order_items (product_id);
CREATE INDEX idx_user_profiles_shipping_country ON user_profiles (shipping_country);

CREATE VIEW sales_by_category_monthly AS
SELECT 
    pc.category_name,
    EXTRACT(YEAR FROM o.order_date) AS sales_year,
    EXTRACT(MONTH FROM o.order_date) AS sales_month,
    SUM(oi.quantity) AS total_units_sold,
    SUM(oi.line_total)::numeric(12,2) AS total_revenue,
    AVG(oi.unit_price)::numeric(12,2) AS average_unit_price,
    COUNT(DISTINCT o.order_id) AS distinct_orders_count
FROM order_items oi
JOIN orders o ON oi.order_id = o.order_id
JOIN products p ON oi.product_id = p.product_id
JOIN product_categories pc ON p.category_id = pc.category_id
GROUP BY pc.category_name, EXTRACT(YEAR FROM o.order_date), EXTRACT(MONTH FROM o.order_date);

CREATE VIEW customer_lifetime_value AS
SELECT 
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_full_name,
    c.email,
    COUNT(o.order_id) AS total_orders,
    SUM(o.total_amount)::numeric(12,2) AS lifetime_spent,
    AVG(o.total_amount)::numeric(12,2) AS average_order_value,
    MAX(o.order_date) AS most_recent_order_date,
    MIN(o.order_date) AS first_order_date
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.email;

CREATE VIEW product_sales_variance AS
SELECT 
    p.product_id,
    p.product_name,
    COUNT(oi.order_item_id) AS total_orders_placed,
    SUM(oi.quantity) AS total_quantity_sold,
    AVG(oi.quantity)::numeric(12,4) AS avg_quantity_per_order,
    STDDEV(oi.quantity)::numeric(12,4) AS stddev_quantity_sold,
    SUM(oi.line_total)::numeric(12,4) AS total_revenue_generated,
    (SUM(oi.line_total) / NULLIF(SUM(oi.quantity), 0))::numeric(12,4) AS effective_price_per_unit
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.product_name;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_transactions TO inventory_manager;
GRANT SELECT, UPDATE ON TABLE products TO inventory_manager;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO order_processor;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO order_processor;