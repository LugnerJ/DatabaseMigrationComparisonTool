-- PostgreSQL 16 Migration Script
-- Database Schema: E-Commerce & Warehouse Inventory Management System
-- Robust, high-integrity migration with idempotent operations

-- -------------------------------------------------------------------------
-- 1. CLEANUP / IDEMPOTENCY SECTION
-- Drops existing analytical reports, tables, indexes, and roles to reset state
-- -------------------------------------------------------------------------

DROP TABLE IF EXISTS analytics_monthly_reports;
DROP TABLE IF EXISTS analytics_daily_sales;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS app_users;

-- Drops existing application roles/users safely
DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_readwrite;
DROP USER IF EXISTS migration_admin;

-- -------------------------------------------------------------------------
-- 2. SECURITY & USER MANAGEMENT SECTION
-- Provision application roles with secure defaults
-- -------------------------------------------------------------------------

CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

-- -------------------------------------------------------------------------
-- 3. CORE TABLE CREATION SECTION
-- -------------------------------------------------------------------------

-- System users table
CREATE TABLE app_users (
    user_id UUID PRIMARY KEY,
    username VARCHAR(150) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    is_staff BOOLEAN DEFAULT FALSE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_metadata JSONB,
    failed_login_attempts INT DEFAULT 0 NOT NULL,
    lockout_until TIMESTAMP WITH TIME ZONE
);

-- Nested hierarchical product categories table
CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(120) NOT NULL UNIQUE,
    description TEXT,
    is_visible BOOLEAN DEFAULT TRUE NOT NULL,
    display_order INT DEFAULT 0 NOT NULL,
    meta_title VARCHAR(150),
    meta_description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

-- Core products table with multi-currency values stored as numeric fields
CREATE TABLE products (
    product_id UUID PRIMARY KEY,
    category_id INT REFERENCES categories(category_id) ON DELETE RESTRICT,
    sku VARCHAR(100) NOT NULL UNIQUE,
    name VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    short_description VARCHAR(500),
    price_amount NUMERIC(12, 4) NOT NULL,
    compare_at_price_amount NUMERIC(12, 4),
    cost_amount NUMERIC(12, 4),
    is_taxable BOOLEAN DEFAULT TRUE NOT NULL,
    weight_kg NUMERIC(8, 3),
    dimensions_cm VARCHAR(50),
    status VARCHAR(50) DEFAULT 'draft' NOT NULL,
    attributes JSONB,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

-- Multi-warehouse inventory allocation tracking
CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id UUID NOT NULL REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_code VARCHAR(50) NOT NULL,
    quantity_on_hand INT DEFAULT 0 NOT NULL,
    quantity_reserved INT DEFAULT 0 NOT NULL,
    reorder_point INT DEFAULT 10 NOT NULL,
    reorder_quantity INT DEFAULT 50 NOT NULL,
    last_counted_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT unique_product_warehouse UNIQUE (product_id, warehouse_code)
);

-- Master sales orders table
CREATE TABLE orders (
    order_id UUID PRIMARY KEY,
    customer_id UUID REFERENCES app_users(user_id) ON DELETE RESTRICT,
    order_number VARCHAR(100) NOT NULL UNIQUE,
    status VARCHAR(50) DEFAULT 'pending' NOT NULL,
    currency CHAR(3) DEFAULT 'USD' NOT NULL,
    subtotal_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    tax_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    shipping_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    discount_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    total_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    shipping_method VARCHAR(100),
    shipping_address_street VARCHAR(255),
    shipping_address_city VARCHAR(100),
    shipping_address_state VARCHAR(100),
    shipping_address_postal_code VARCHAR(20),
    shipping_address_country VARCHAR(100),
    billing_address_street VARCHAR(255),
    billing_address_city VARCHAR(100),
    billing_address_state VARCHAR(100),
    billing_address_postal_code VARCHAR(20),
    billing_address_country VARCHAR(100),
    placed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

-- Line item details of orders
CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY,
    order_id UUID NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id UUID REFERENCES products(product_id) ON DELETE RESTRICT,
    sku VARCHAR(100) NOT NULL,
    name VARCHAR(255) NOT NULL,
    quantity INT NOT NULL,
    price_unit_amount NUMERIC(12, 4) NOT NULL,
    tax_unit_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    discount_unit_amount NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    total_item_amount NUMERIC(12, 4) NOT NULL,
    fulfillment_status VARCHAR(50) DEFAULT 'unfulfilled' NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

-- System audit trail logging table
CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    user_id UUID REFERENCES app_users(user_id) ON DELETE CASCADE,
    action VARCHAR(100) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    row_id VARCHAR(100),
    old_values JSONB,
    new_values JSONB,
    ip_address VARCHAR(45),
    user_agent VARCHAR(500),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

-- Daily aggregation sales analytics table
CREATE TABLE analytics_daily_sales (
    sales_date DATE PRIMARY KEY,
    total_orders INT NOT NULL,
    gross_sales NUMERIC(16, 4) NOT NULL,
    tax_collected NUMERIC(16, 4) NOT NULL,
    shipping_charged NUMERIC(16, 4) NOT NULL,
    discounts_applied NUMERIC(16, 4) NOT NULL,
    net_sales NUMERIC(16, 4) NOT NULL,
    avg_order_value NUMERIC(16, 4) NOT NULL,
    last_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL
);

-- Monthly performance and high level aggregate analysis reporting
CREATE TABLE analytics_monthly_reports (
    report_year INT NOT NULL,
    report_month INT NOT NULL,
    total_revenue NUMERIC(16, 4) NOT NULL,
    total_orders INT NOT NULL,
    unique_customers INT NOT NULL,
    avg_items_per_order NUMERIC(8, 2) NOT NULL,
    top_selling_product_id UUID,
    highest_order_value NUMERIC(16, 4) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    PRIMARY KEY (report_year, report_month)
);

-- -------------------------------------------------------------------------
-- 4. DATABASE INDEXING SECTION
-- Optimize high volume lookup operations
-- -------------------------------------------------------------------------

CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_placed_at ON orders(placed_at);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_inventory_product ON inventory(product_id);
CREATE INDEX idx_audit_logs_user ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at);

-- -------------------------------------------------------------------------
-- 5. SEED DATA POPULATION SECTION
-- -------------------------------------------------------------------------

INSERT INTO app_users (user_id, username, email, password_hash, first_name, last_name, is_active, is_staff, profile_metadata)
VALUES
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'john_doe', 'john.doe@example.com', 'argon2_hashed_password_1a2b3c', 'John', 'Doe', true, false, '{"theme": "dark", "notifications": {"email": true, "push": false}}'::jsonb),
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'jane_smith', 'jane.smith@example.com', 'argon2_hashed_password_4d5e6f', 'Jane', 'Smith', true, false, '{"theme": "light", "notifications": {"email": true, "push": true}}'::jsonb),
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a13', 'admin_user', 'admin@example.com', 'argon2_hashed_password_7g8h9i', 'Admin', 'Global', true, true, '{"theme": "dark", "security_level": "high"}'::jsonb);

INSERT INTO categories (category_id, parent_category_id, name, slug, description, display_order)
VALUES
(1, NULL, 'Electronics', 'electronics', 'Electronic gadgets and devices', 1),
(2, 1, 'Smartphones', 'electronics-smartphones', 'Mobile smartphones and accessories', 1),
(3, 1, 'Laptops', 'electronics-laptops', 'Portable personal computers', 2),
(4, NULL, 'Apparel', 'apparel', 'Clothing and garments', 2),
(5, 4, 'Menswear', 'apparel-menswear', 'Clothing for men', 1);

INSERT INTO products (product_id, category_id, sku, name, slug, description, short_description, price_amount, compare_at_price_amount, cost_amount, status, attributes)
VALUES
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', 2, 'PHONE-123', 'SuperPhone X', 'superphone-x', 'The ultimate flagship smartphone with cutting edge features', 'Ultimate flagship phone', 999.9900, 1099.9900, 450.0000, 'published', '{"color": "space gray", "storage": "256GB"}'::jsonb),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a02', 2, 'PHONE-456', 'EcoPhone Mini', 'ecophone-mini', 'A small eco-friendly phone made with recycled materials', 'Eco-friendly phone', 599.9900, NULL, 250.0000, 'published', '{"color": "leaf green", "storage": "128GB"}'::jsonb),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a03', 3, 'LAPTOP-789', 'ProBook 15', 'probook-15', 'High-performance laptop for software developers and designers', 'High-performance laptop', 1499.9900, 1699.9900, 750.0000, 'published', '{"ram": "32GB", "storage": "1TB SSD"}'::jsonb),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a04', 5, 'SHIRT-001', 'Classic Blue Cotton Shirt', 'classic-blue-cotton-shirt', '100% fine cotton blue shirt, regular fit', 'Classic blue shirt', 49.9900, 59.9900, 15.0000, 'published', '{"size": "L", "material": "cotton"}'::jsonb);

INSERT INTO inventory (product_id, warehouse_code, quantity_on_hand, quantity_reserved, reorder_point, reorder_quantity)
VALUES
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', 'WH-EAST', 150, 12, 15, 100),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a02', 'WH-EAST', 80, 5, 10, 50),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a03', 'WH-WEST', 45, 3, 5, 20),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a04', 'WH-EAST', 300, 40, 50, 150);

INSERT INTO orders (order_id, customer_id, order_number, status, currency, subtotal_amount, tax_amount, shipping_amount, discount_amount, total_amount, shipping_address_street, shipping_address_city, shipping_address_state, shipping_address_postal_code, shipping_address_country)
VALUES
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'ORD-2023-001', 'completed', 'USD', 1049.9800, 84.0000, 15.0000, 50.0000, 1098.9800, '123 Main St', 'New York', 'NY', '10001', 'USA'),
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a12', 'ORD-2023-002', 'completed', 'USD', 1549.9800, 124.0000, 0.0000, 0.0000, 1673.9800, '456 Elm St', 'San Francisco', 'CA', '94101', 'USA');

INSERT INTO order_items (order_item_id, order_id, product_id, sku, name, quantity, price_unit_amount, tax_unit_amount, discount_unit_amount, total_item_amount)
VALUES
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380a31', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a01', 'PHONE-123', 'SuperPhone X', 1, 999.9900, 80.0000, 50.0000, 1029.9900),
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380a32', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a21', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a04', 'SHIRT-001', 'Classic Blue Cotton Shirt', 1, 49.9900, 4.0000, 0.0000, 53.9900),
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380a33', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a03', 'LAPTOP-789', 'ProBook 15', 1, 1499.9900, 120.0000, 0.0000, 1619.9900),
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380a34', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a04', 'SHIRT-001', 'Classic Blue Cotton Shirt', 1, 49.9900, 4.0000, 0.0000, 53.9900);

-- -------------------------------------------------------------------------
-- 6. ANALYTICS PIPELINE GENERATION
-- Employs multi-line common table expressions (CTEs) & analytical algorithms
-- -------------------------------------------------------------------------

-- Synchronize inventory quantities dynamically
UPDATE inventory i
SET quantity_on_hand = i.quantity_on_hand - sub.total_qty,
    quantity_reserved = i.quantity_reserved - sub.total_qty,
    updated_at = CURRENT_TIMESTAMP
FROM (
    SELECT oi.product_id, SUM(oi.quantity) AS total_qty
    FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    WHERE o.status = 'completed'
    GROUP BY oi.product_id
) AS sub
WHERE i.product_id = sub.product_id;

-- Compute and insert performance analytics records dynamically
INSERT INTO analytics_daily_sales (sales_date, total_orders, gross_sales, tax_collected, shipping_charged, discounts_applied, net_sales, avg_order_value)
SELECT
    DATE_TRUNC('day', placed_at)::DATE AS sales_date,
    COUNT(order_id) AS total_orders,
    SUM(subtotal_amount) AS gross_sales,
    SUM(tax_amount) AS tax_collected,
    SUM(shipping_amount) AS shipping_charged,
    SUM(discount_amount) AS discounts_applied,
    SUM(total_amount) AS net_sales,
    COALESCE(SUM(total_amount) / NULLIF(COUNT(order_id), 0), 0.0000) AS avg_order_value
FROM orders
GROUP BY DATE_TRUNC('day', placed_at)::DATE
ON CONFLICT (sales_date) DO UPDATE
SET
    total_orders = EXCLUDED.total_orders,
    gross_sales = EXCLUDED.gross_sales,
    tax_collected = EXCLUDED.tax_collected,
    shipping_charged = EXCLUDED.shipping_charged,
    discounts_applied = EXCLUDED.discounts_applied,
    net_sales = EXCLUDED.net_sales,
    avg_order_value = EXCLUDED.avg_order_value,
    last_updated_at = CURRENT_TIMESTAMP;

-- Long complex query generating strategic monthly analytical summaries
INSERT INTO analytics_monthly_reports (
    report_year,
    report_month,
    total_revenue,
    total_orders,
    unique_customers,
    avg_items_per_order,
    top_selling_product_id,
    highest_order_value
)
WITH monthly_orders AS (
    SELECT
        EXTRACT(YEAR FROM o.placed_at)::INT AS yr,
        EXTRACT(MONTH FROM o.placed_at)::INT AS mth,
        o.order_id,
        o.customer_id,
        o.total_amount,
        COALESCE((SELECT SUM(oi.quantity) FROM order_items oi WHERE oi.order_id = o.order_id), 0) AS total_qty
    FROM orders o
),
monthly_aggregates AS (
    SELECT
        yr,
        mth,
        SUM(total_amount) AS total_rev,
        COUNT(DISTINCT order_id) AS order_cnt,
        COUNT(DISTINCT customer_id) AS customer_cnt,
        AVG(total_qty) AS avg_qty,
        MAX(total_amount) AS max_val
    FROM monthly_orders
    GROUP BY yr, mth
),
product_sales AS (
    SELECT
        EXTRACT(YEAR FROM o.placed_at)::INT AS yr,
        EXTRACT(MONTH FROM o.placed_at)::INT AS mth,
        oi.product_id,
        SUM(oi.quantity) AS total_units,
        ROW_NUMBER() OVER (
            PARTITION BY EXTRACT(YEAR FROM o.placed_at)::INT, EXTRACT(MONTH FROM o.placed_at)::INT
            ORDER BY SUM(oi.quantity) DESC
        ) as rn
    FROM order_items oi
    JOIN orders o ON oi.order_id = o.order_id
    GROUP BY EXTRACT(YEAR FROM o.placed_at)::INT, EXTRACT(MONTH FROM o.placed_at)::INT, oi.product_id
),
top_products AS (
    SELECT yr, mth, product_id
    FROM product_sales
    WHERE rn = 1
)
SELECT
    ma.yr,
    ma.mth,
    ma.total_rev,
    ma.order_cnt,
    ma.customer_cnt,
    COALESCE(ma.avg_qty, 0.00),
    tp.product_id,
    COALESCE(ma.max_val, 0.0000)
FROM monthly_aggregates ma
LEFT JOIN top_products tp ON ma.yr = tp.yr AND ma.mth = tp.mth
ON CONFLICT (report_year, report_month) DO UPDATE
SET
    total_revenue = EXCLUDED.total_revenue,
    total_orders = EXCLUDED.total_orders,
    unique_customers = EXCLUDED.unique_customers,
    avg_items_per_order = EXCLUDED.avg_items_per_order,
    top_selling_product_id = EXCLUDED.top_selling_product_id,
    highest_order_value = EXCLUDED.highest_order_value,
    created_at = CURRENT_TIMESTAMP;

-- -------------------------------------------------------------------------
-- 7. ROBUST SYSTEM GRANTS & ACCESS CONTROL SECTION
-- -------------------------------------------------------------------------

-- Readonly Permissions
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly;

-- Read-Write Permissions
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_readwrite;
GRANT SELECT, USAGE ON ALL SEQUENCES IN SCHEMA public TO migration_readwrite;

-- Administrator Permissions
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;