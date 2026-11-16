DROP VIEW IF EXISTS sales_summary_view;
DROP TABLE IF EXISTS shipping_details;
DROP TABLE IF EXISTS inventory_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    category_name VARCHAR(150) NOT NULL UNIQUE,
    description TEXT,
    parent_category_id BIGINT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_parent_category FOREIGN KEY (parent_category_id) REFERENCES categories(category_id),
    CONSTRAINT chk_category_name CHECK (length(category_name) >= 3 AND length(category_name) <= 150)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    price NUMERIC(12, 2) NOT NULL,
    discount_price NUMERIC(12, 2) DEFAULT 0.00,
    stock_quantity INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_product_category FOREIGN KEY (category_id) REFERENCES categories(category_id),
    CONSTRAINT chk_prices CHECK (price > 0.00 AND discount_price >= 0.00 AND discount_price <= price),
    CONSTRAINT chk_stock CHECK (stock_quantity >= 0),
    CONSTRAINT chk_sku CHECK (sku ~ '^[A-Z0-9\-]+$')
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(50),
    loyalty_points INTEGER DEFAULT 0,
    is_premium BOOLEAN DEFAULT FALSE,
    additional_metadata JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_email_format CHECK (email ~* '^[A-Za-z0-9._%-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$'),
    CONSTRAINT chk_loyalty_points CHECK (loyalty_points >= 0),
    CONSTRAINT chk_metadata CHECK (jsonb_typeof(additional_metadata) = 'object')
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    shipping_cost NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    order_notes TEXT,
    promo_code VARCHAR(50),
    CONSTRAINT fk_order_customer FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT chk_order_status CHECK (status IN ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled', 'Refunded')),
    CONSTRAINT chk_totals CHECK (total_amount >= 0.00 AND tax_amount >= 0.00 AND shipping_cost >= 0.00)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_applied NUMERIC(12, 2) DEFAULT 0.00,
    CONSTRAINT fk_item_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT fk_item_product FOREIGN KEY (product_id) REFERENCES products(product_id),
    CONSTRAINT chk_item_quantity CHECK (quantity > 0),
    CONSTRAINT chk_item_prices CHECK (unit_price >= 0.00 AND discount_applied >= 0.00 AND discount_applied <= unit_price)
);

CREATE TABLE shipping_details (
    shipping_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL UNIQUE,
    carrier VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    shipping_status VARCHAR(50) NOT NULL DEFAULT 'In Transit',
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipping_address_street VARCHAR(255) NOT NULL,
    shipping_address_city VARCHAR(100) NOT NULL,
    shipping_address_state VARCHAR(100),
    shipping_address_zip VARCHAR(20) NOT NULL,
    shipping_address_country VARCHAR(100) NOT NULL,
    CONSTRAINT fk_shipping_order FOREIGN KEY (order_id) REFERENCES orders(order_id),
    CONSTRAINT chk_shipping_status CHECK (shipping_status IN ('Pre-Transit', 'In Transit', 'Out for Delivery', 'Delivered', 'Exception', 'Returned'))
);

CREATE TABLE inventory_logs (
    log_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL,
    quantity_change INTEGER NOT NULL,
    reason VARCHAR(255) NOT NULL,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_log_product FOREIGN KEY (product_id) REFERENCES products(product_id),
    CONSTRAINT chk_change_non_zero CHECK (quantity_change <> 0)
);

ALTER TABLE customers ADD COLUMN legacy_system_id VARCHAR(100) DEFAULT NULL;
ALTER TABLE customers ADD COLUMN marketing_opt_in BOOLEAN DEFAULT TRUE;

UPDATE customers SET marketing_opt_in = FALSE WHERE is_premium = FALSE;

ALTER TABLE customers DROP COLUMN legacy_system_id;

CREATE INDEX idx_products_category_price ON products (category_id, price) WHERE is_active = TRUE;
CREATE INDEX idx_orders_customer_date ON orders (customer_id, order_date DESC);
CREATE INDEX idx_orders_status ON orders (status);
CREATE INDEX idx_order_items_product ON order_items (product_id);
CREATE INDEX idx_shipping_order_status ON shipping_details (order_id, shipping_status);
CREATE INDEX idx_customers_search ON customers (last_name, first_name);

CREATE VIEW sales_summary_view AS
SELECT 
    o.order_id,
    o.order_date,
    o.status AS order_status,
    c.customer_id,
    (c.first_name || ' ' || c.last_name) AS customer_name,
    c.email AS customer_email,
    COALESCE(SUM(oi.quantity * (oi.unit_price - oi.discount_applied)), 0.00) AS calculated_subtotal,
    o.tax_amount,
    o.shipping_cost,
    (COALESCE(SUM(oi.quantity * (oi.unit_price - oi.discount_applied)), 0.00) + o.tax_amount + o.shipping_cost) AS calculated_total,
    o.total_amount AS recorded_total,
    CASE 
        WHEN ABS(o.total_amount - (COALESCE(SUM(oi.quantity * (oi.unit_price - oi.discount_applied)), 0.00) + o.tax_amount + o.shipping_cost)) > 0.01 
        THEN 'DISCREPANCY_FOUND'
        ELSE 'MATCH'
    END AS integrity_status
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_date, o.status, c.customer_id, c.first_name, c.last_name, c.email, o.tax_amount, o.shipping_cost, o.total_amount;

GRANT SELECT ON categories TO app_reader;
GRANT SELECT ON products TO app_reader;
GRANT SELECT ON customers TO app_reader;
GRANT SELECT ON orders TO app_reader;
GRANT SELECT ON order_items TO app_reader;
GRANT SELECT ON shipping_details TO app_reader;
GRANT SELECT ON inventory_logs TO app_reader;
GRANT SELECT ON sales_summary_view TO app_reader;

GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipping_details TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_logs TO app_writer;
GRANT SELECT ON sales_summary_view TO app_writer;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer;