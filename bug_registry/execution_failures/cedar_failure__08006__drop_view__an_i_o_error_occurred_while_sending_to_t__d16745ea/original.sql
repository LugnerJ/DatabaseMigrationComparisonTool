DROP VIEW IF EXISTS customer_revenue_summary;
DROP VIEW IF EXISTS product_performance_metrics;

DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS shipment_details;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_logs;
DROP TABLE IF EXISTS customers;

DROP ROLE IF EXISTS migration_admin;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    date_of_birth DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    total_spent NUMERIC(15, 4) DEFAULT 0.0000,
    notes TEXT
);

CREATE TABLE user_profiles (
    profile_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT UNIQUE REFERENCES customers(customer_id),
    bio TEXT,
    avatar_url VARCHAR(500),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(50) DEFAULT 'UTC',
    newsletter_subscribed BOOLEAN DEFAULT FALSE,
    last_login_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id),
    address_type VARCHAR(50) DEFAULT 'Billing',
    street_address VARCHAR(255) NOT NULL,
    extended_address VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country_code CHAR(2) NOT NULL DEFAULT 'US',
    is_default BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id INT REFERENCES categories(category_id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100),
    contact_email VARCHAR(255),
    contact_phone VARCHAR(50),
    street_address VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 4) NOT NULL,
    cost_price NUMERIC(12, 4) NOT NULL,
    quantity_in_stock INT DEFAULT 0,
    category_id INT REFERENCES categories(category_id),
    supplier_id INT REFERENCES suppliers(supplier_id),
    is_discontinued BOOLEAN DEFAULT FALSE,
    weight_kg NUMERIC(8, 3),
    dimensions_cm VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_code VARCHAR(50) UNIQUE NOT NULL,
    warehouse_name VARCHAR(150) NOT NULL,
    address_line1 VARCHAR(255) NOT NULL,
    address_line2 VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE product_inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id),
    warehouse_id INT REFERENCES warehouses(warehouse_id),
    bin_location VARCHAR(50),
    quantity_on_hand INT DEFAULT 0,
    quantity_reserved INT DEFAULT 0,
    last_counted_at TIMESTAMP WITH TIME ZONE,
    UNIQUE (product_id, warehouse_id)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id),
    order_number VARCHAR(100) UNIQUE NOT NULL,
    order_status VARCHAR(50) DEFAULT 'Pending',
    is_paid BOOLEAN DEFAULT FALSE,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    shipping_date TIMESTAMP WITH TIME ZONE,
    delivery_date TIMESTAMP WITH TIME ZONE,
    shipping_address_street VARCHAR(255) NOT NULL,
    shipping_address_city VARCHAR(100) NOT NULL,
    shipping_address_state VARCHAR(100),
    shipping_address_zip VARCHAR(20) NOT NULL,
    shipping_address_country VARCHAR(100) NOT NULL,
    freight_cost NUMERIC(12, 4) DEFAULT 0.0000,
    tax_amount NUMERIC(12, 4) DEFAULT 0.0000,
    total_amount NUMERIC(15, 4) DEFAULT 0.0000,
    notes TEXT
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id),
    product_id BIGINT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    discount_amount NUMERIC(12, 4) DEFAULT 0.0000,
    net_amount NUMERIC(15, 4) NOT NULL,
    is_shipped BOOLEAN DEFAULT FALSE
);

CREATE TABLE shipment_details (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id),
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(150),
    estimated_delivery DATE,
    actual_delivery DATE,
    shipping_status VARCHAR(50) DEFAULT 'In_Transit'
);

CREATE TABLE payment_transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id),
    payment_method VARCHAR(50) NOT NULL,
    transaction_reference VARCHAR(150),
    amount NUMERIC(15, 4) NOT NULL,
    transaction_status VARCHAR(50) DEFAULT 'Pending',
    processed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_logs (
    log_id BIGSERIAL PRIMARY KEY,
    log_level VARCHAR(20) NOT NULL,
    message TEXT NOT NULL,
    source VARCHAR(100),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE customers ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE products ADD COLUMN internal_notes TEXT DEFAULT 'No product-specific notes available';

CREATE VIEW customer_revenue_summary AS
SELECT 
    c.customer_id,
    TRIM(COALESCE(c.first_name, '') || ' ' || COALESCE(c.middle_name, '') || ' ' || COALESCE(c.last_name, '')) AS full_name,
    LOWER(c.email) AS formatted_email,
    COUNT(DISTINCT o.order_id) AS total_orders_placed,
    COALESCE(SUM(o.total_amount), 0.0000) AS calculated_total_revenue,
    COALESCE(SUM(o.freight_cost), 0.0000) AS total_freight_paid,
    COALESCE(SUM(oi.quantity), 0) AS total_items_purchased,
    CASE 
        WHEN COALESCE(SUM(o.total_amount), 0.0000) >= 25000.0000 THEN 'Elite Diamond'
        WHEN COALESCE(SUM(o.total_amount), 0.0000) >= 10000.0000 AND COALESCE(SUM(o.total_amount), 0.0000) < 25000.0000 THEN 'Platinum tier'
        WHEN COALESCE(SUM(o.total_amount), 0.0000) >= 5000.0000 AND COALESCE(SUM(o.total_amount), 0.0000) < 10000.0000 THEN 'Gold tier'
        WHEN COALESCE(SUM(o.total_amount), 0.0000) >= 1000.0000 AND COALESCE(SUM(o.total_amount), 0.0000) < 5000.0000 THEN 'Silver loyalty tier'
        ELSE 'Standard tier'
    END AS loyalty_tier,
    MAX(o.order_date) AS date_of_last_order,
    COALESCE(AVG(o.total_amount), 0.0000) AS average_order_value,
    COALESCE(
        (SELECT p.product_name 
         FROM order_items oi_sub 
         JOIN products p ON oi_sub.product_id = p.product_id
         JOIN orders o_sub ON oi_sub.order_id = o_sub.order_id
         WHERE o_sub.customer_id = c.customer_id
         GROUP BY p.product_name
         ORDER BY COUNT(*) DESC, p.product_name LIMIT 1), 'None'
    ) AS most_purchased_product
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.middle_name, c.last_name, c.email;

CREATE VIEW product_performance_metrics AS
SELECT 
    p.product_id,
    p.sku,
    p.product_name,
    cat.category_name,
    sup.supplier_name,
    p.price AS current_retail_price,
    p.cost_price AS acquisition_cost,
    (p.price - p.cost_price) AS raw_margin,
    CASE 
        WHEN p.cost_price > 0 THEN ((p.price - p.cost_price) / p.cost_price) * 100.0000 
        ELSE 0.0000 
    END AS raw_markup_percentage,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM(oi.net_amount), 0.0000) AS total_gross_sales,
    COALESCE(SUM(oi.quantity * p.cost_price), 0.0000) AS cost_of_goods_sold,
    COALESCE(SUM(oi.net_amount), 0.0000) - COALESCE(SUM(oi.quantity * p.cost_price), 0.0000) AS gross_profit,
    COALESCE(SUM(pinv.quantity_on_hand), 0) AS units_currently_in_warehouses,
    CASE 
        WHEN COALESCE(SUM(pinv.quantity_on_hand), 0) = 0 THEN 'Out of Stock'
        WHEN COALESCE(SUM(pinv.quantity_on_hand), 0) <= 10 THEN 'Critical Stock Level'
        WHEN COALESCE(SUM(pinv.quantity_on_hand), 0) <= 50 THEN 'Low Stock Warning'
        ELSE 'Healthy Stock'
    END AS current_inventory_status
FROM products p
LEFT JOIN categories cat ON p.category_id = cat.category_id
LEFT JOIN suppliers sup ON p.supplier_id = sup.supplier_id
LEFT JOIN order_items oi ON p.product_id = oi.product_id
LEFT JOIN product_inventory pinv ON p.product_id = pinv.product_id
GROUP BY p.product_id, p.sku, p.product_name, cat.category_name, sup.supplier_name, p.price, p.cost_price;

CREATE INDEX idx_customers_search_name ON customers(last_name, first_name);
CREATE INDEX idx_products_search_name ON products(product_name);
CREATE INDEX idx_orders_order_date ON orders(order_date);
CREATE INDEX idx_orders_status ON orders(order_status);
CREATE INDEX idx_payment_transactions_ref ON payment_transactions(transaction_reference);
CREATE INDEX idx_shipment_tracking ON shipment_details(tracking_number);

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO migration_admin;

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM public;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO application_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;
GRANT SELECT ON customer_revenue_summary TO reporting_user;
GRANT SELECT ON product_performance_metrics TO reporting_user;

GRANT ALL PRIVILEGES ON SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;