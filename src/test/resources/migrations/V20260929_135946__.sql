DROP VIEW IF EXISTS warehouse_inventory_valuation;
DROP VIEW IF EXISTS order_financial_summary;
DROP TABLE IF EXISTS product_warehouses;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory_transactions;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_write;
DROP USER IF EXISTS app_admin;

CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    parent_category_id INT REFERENCES categories(category_id),
    name VARCHAR(150) NOT NULL,
    description TEXT,
    slug VARCHAR(150) NOT NULL UNIQUE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_slug_length CHECK (length(slug) >= 3)
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(255),
    contact_title VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    phone VARCHAR(50),
    address TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    payment_terms VARCHAR(100) DEFAULT 'Net 30',
    metadata JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    category_id INT REFERENCES categories(category_id) ON DELETE CASCADE,
    supplier_id INT REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    cost_price NUMERIC(15, 4) NOT NULL DEFAULT 0.0000,
    sale_price NUMERIC(15, 4) NOT NULL DEFAULT 0.0000,
    compare_at_price NUMERIC(15, 4),
    inventory_qty INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    weight_kg NUMERIC(8, 3),
    dimensions_cm VARCHAR(50),
    is_discontinued BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    attributes JSONB DEFAULT '{}'::jsonb,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_cost_positive CHECK (cost_price >= 0),
    CONSTRAINT chk_sale_cost CHECK (sale_price >= cost_price)
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    location TEXT NOT NULL,
    manager_name VARCHAR(150),
    capacity_m3 NUMERIC(10, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_warehouses (
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_id INT REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    qty_on_hand INT NOT NULL DEFAULT 0,
    qty_reserved INT NOT NULL DEFAULT 0,
    PRIMARY KEY (product_id, warehouse_id),
    CONSTRAINT chk_qty_on_hand CHECK (qty_on_hand >= 0),
    CONSTRAINT chk_qty_reserved CHECK (qty_reserved >= 0)
);

CREATE TABLE inventory_transactions (
    transaction_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_id INT REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    transaction_type VARCHAR(50) NOT NULL,
    quantity INT NOT NULL,
    reference_number VARCHAR(100),
    notes TEXT,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    date_of_birth DATE,
    gender VARCHAR(20),
    billing_address TEXT,
    billing_city VARCHAR(100),
    billing_postal_code VARCHAR(20),
    billing_country VARCHAR(100),
    shipping_address TEXT,
    shipping_city VARCHAR(100),
    shipping_postal_code VARCHAR(20),
    shipping_country VARCHAR(100),
    is_verified BOOLEAN DEFAULT FALSE,
    loyalty_points INT DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT REFERENCES customers(customer_id) ON DELETE CASCADE,
    order_number VARCHAR(100) UNIQUE NOT NULL,
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    payment_status VARCHAR(50) NOT NULL DEFAULT 'UNPAID',
    fulfillment_status VARCHAR(50) NOT NULL DEFAULT 'UNFULFILLED',
    currency VARCHAR(3) DEFAULT 'USD',
    subtotal_amount NUMERIC(15, 4) NOT NULL DEFAULT 0.0000,
    tax_amount NUMERIC(15, 4) NOT NULL DEFAULT 0.0000,
    shipping_amount NUMERIC(15, 4) NOT NULL DEFAULT 0.0000,
    discount_amount NUMERIC(15, 4) NOT NULL DEFAULT 0.0000,
    total_amount NUMERIC(15, 4) NOT NULL DEFAULT 0.0000,
    shipping_method VARCHAR(100),
    tracking_number VARCHAR(100),
    ip_address VARCHAR(45),
    user_agent TEXT,
    notes TEXT,
    placed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_total_positive CHECK (total_amount >= 0)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    sku VARCHAR(100) NOT NULL,
    name VARCHAR(255) NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(15, 4) NOT NULL,
    discount_amount NUMERIC(15, 4) DEFAULT 0.0000,
    tax_rate NUMERIC(5, 4) DEFAULT 0.0000,
    total_price NUMERIC(15, 4) NOT NULL,
    fulfillment_warehouse_id INT REFERENCES warehouses(warehouse_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_item_quantity CHECK (quantity > 0)
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(50) NOT NULL,
    record_id BIGINT,
    old_values JSONB,
    new_values JSONB,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_supplier ON products(supplier_id);
CREATE INDEX idx_products_sku ON products(sku);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_orders_order_number ON orders(order_number);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_order_items_product ON order_items(product_id);
CREATE INDEX idx_inventory_tx_product ON inventory_transactions(product_id);
CREATE INDEX idx_inventory_tx_warehouse ON inventory_transactions(warehouse_id);
CREATE INDEX idx_audit_logs_table_record ON audit_logs(table_name, record_id);

CREATE VIEW order_financial_summary AS
SELECT 
    o.order_id,
    o.order_number,
    o.order_status,
    o.total_amount,
    o.placed_at,
    c.customer_id,
    CONCAT(c.first_name, ' ', c.last_name) AS customer_full_name,
    c.email AS customer_email,
    (SELECT COUNT(*) FROM order_items WHERE order_id = o.order_id) AS total_items_ordered,
    COALESCE(SUM(oi.quantity), 0) AS total_units_ordered,
    COALESCE(SUM(oi.total_price), 0.0000) AS computed_gross_total,
    COALESCE(SUM(oi.discount_amount), 0.0000) AS total_discounts_applied,
    CASE 
        WHEN o.total_amount > 500.0000 THEN 'HIGH_VALUE'
        WHEN o.total_amount BETWEEN 100.0000 AND 500.0000 THEN 'MEDIUM_VALUE'
        ELSE 'LOW_VALUE'
    END AS order_tier,
    EXTRACT(YEAR FROM o.placed_at) AS order_year,
    EXTRACT(MONTH FROM o.placed_at) AS order_month
FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY o.order_id, o.order_number, o.order_status, o.total_amount, o.placed_at, c.customer_id, c.first_name, c.last_name, c.email;

CREATE VIEW warehouse_inventory_valuation AS
SELECT 
    w.warehouse_id,
    w.name AS warehouse_name,
    COUNT(DISTINCT pw.product_id) AS unique_products,
    COALESCE(SUM(pw.qty_on_hand), 0) AS total_physical_units,
    COALESCE(SUM(pw.qty_on_hand * p.cost_price), 0.0000) AS total_inventory_cost,
    COALESCE(SUM(pw.qty_on_hand * p.sale_price), 0.0000) AS total_inventory_retail_value,
    COALESCE(SUM(pw.qty_on_hand * p.sale_price), 0.0000) - COALESCE(SUM(pw.qty_on_hand * p.cost_price), 0.0000) AS potential_gross_profit,
    CASE 
        WHEN COALESCE(SUM(pw.qty_on_hand * p.cost_price), 0.0000) > 0.0000 
        THEN ((COALESCE(SUM(pw.qty_on_hand * p.sale_price), 0.0000) - COALESCE(SUM(pw.qty_on_hand * p.cost_price), 0.0000)) / COALESCE(SUM(pw.qty_on_hand * p.cost_price), 1.0000)) * 100.0
        ELSE 0.0
    END AS markup_percentage
FROM warehouses w
LEFT JOIN product_warehouses pw ON w.warehouse_id = pw.warehouse_id
LEFT JOIN products p ON pw.product_id = p.product_id
GROUP BY w.warehouse_id, w.name;

INSERT INTO categories (parent_category_id, name, description, slug, is_active)
VALUES 
(NULL, 'Electronics', 'Devices, gadgets, and general electronic equipment.', 'electronics', TRUE),
(1, 'Smartphones', 'Mobile cellular devices with advanced computing capabilities.', 'electronics-smartphones', TRUE),
(1, 'Laptops', 'Portable personal computers.', 'electronics-laptops', TRUE);

INSERT INTO suppliers (company_name, contact_name, contact_title, email, phone, address, city, postal_code, country, payment_terms, metadata)
VALUES
('Global Tech Corp', 'Alice Smith', 'Sales Director', 'sales@globaltech.example.com', '+1-555-0199', '123 Tech Way', 'San Jose', '95112', 'USA', 'Net 30', '{"certified": true, "rating": 4.8}'),
('Apex Logistics & Parts', 'Bob Johnson', 'Account Executive', 'bob.johnson@apexlogistics.example.com', '+1-555-0245', '789 Logistics Blvd', 'Dallas', '75201', 'USA', 'Net 15', '{"certified": false, "rating": 3.9}');

INSERT INTO products (category_id, supplier_id, sku, name, description, cost_price, sale_price, compare_at_price, inventory_qty, reorder_level, weight_kg, dimensions_cm, tags, attributes)
VALUES
(2, 1, 'PHN-XYZ-128', 'Apex Phone 128GB', 'High-performance smartphone with 128GB storage.', 350.0000, 599.9900, 649.9900, 150, 20, 0.185, '15.2x7.1x0.8', ARRAY['smartphone', 'electronics', 'apex'], '{"color": "midnight black", "screen_size": "6.1 inches", "has_5g": true}'),
(3, 1, 'LAP-ULTRA-16', 'UltraBook Pro 16', 'Lightweight professional laptop with 16GB RAM and 512GB SSD.', 750.0000, 1199.9900, 1299.9900, 45, 10, 1.350, '31.2x22.1x1.5', ARRAY['laptop', 'computer', 'professional'], '{"ram_gb": 16, "cpu": "Intel Core i7", "storage_gb": 512}'),
(
    2, 
    1, 
    'PHN-PRO-256', 
    'Apex Phone Pro 256GB', 
    UPPER('Super advanced pro smartphone with double the storage.'), 
    450.0000 * 1.10,
    (450.0000 * 1.10) + (300.0000 * 1.5),
    ((450.0000 * 1.10) + (300.0000 * 1.5)) * 1.15,
    (10 + 20 + 30 + 40) / 2,
    15, 
    0.210, 
    '16.1x7.3x0.9', 
    ARRAY['smartphone', 'pro', 'apex', 'new-arrival'], 
    '{"color": "space grey", "screen_size": "6.7 inches", "has_5g": true, "cameras": 3}'::jsonb
);

INSERT INTO warehouses (name, location, manager_name, capacity_m3, is_active)
VALUES 
('Central Distribution Center', '456 Logistics Ave, Chicago, IL', 'Marcus Vance', 15000.00, TRUE),
('West Coast Fulfillment', '789 Pacific Blvd, Seattle, WA', 'Sarah Chang', 8500.50, TRUE);

INSERT INTO product_warehouses (product_id, warehouse_id, qty_on_hand, qty_reserved)
VALUES 
(1, 1, 100, 10),
(1, 2, 50, 5),
(2, 1, 30, 2),
(2, 2, 15, 1),
(3, 1, 40, 4),
(3, 2, 10, 0);

INSERT INTO customers (first_name, last_name, email, password_hash, phone, loyalty_points)
VALUES 
('John', 'Doe', 'john.doe@example.com', '$2b$12$6GqS/NlA7h8C29tI4DuxOuB9H5CgD/gZ6MpxP7f8v9K4h3J2N1p2m', '+1-555-1001', 120),
('Jane', 'Smith', 'jane.smith@example.com', '$2b$12$R9F2K2n4d8gS3j5p6t8u4y2W1r9L6v5B4N3m2k1J5H6G7F8E9D0C1', '+1-555-1002', 450);

INSERT INTO orders (customer_id, order_number, order_status, payment_status, fulfillment_status, subtotal_amount, tax_amount, shipping_amount, discount_amount, total_amount)
VALUES 
(
    1, 
    'ORD-2023-1001', 
    'COMPLETED', 
    'PAID', 
    'FULFILLED', 
    350.0000 + 750.0000, 
    (350.0000 + 750.0000) * 0.08, 
    15.00, 
    50.00, 
    (350.0000 + 750.0000) + ((350.0000 + 750.0000) * 0.08) + 15.00 - 50.00
);

INSERT INTO order_items (order_id, product_id, sku, name, quantity, unit_price, discount_amount, tax_rate, total_price, fulfillment_warehouse_id)
VALUES
(1, 1, 'PHN-XYZ-128', 'Apex Phone 128GB', 1, 599.9900, 0.0000, 0.0800, 599.9900, 1),
(1, 2, 'LAP-ULTRA-16', 'UltraBook Pro 16', 1, 1199.9900, 50.0000, 0.0800, 1149.9900, 1);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_write;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_write;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;