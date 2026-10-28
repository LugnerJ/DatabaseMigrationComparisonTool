DROP VIEW IF EXISTS product_performance_report;
DROP VIEW IF EXISTS customer_order_analytics;
DROP VIEW IF EXISTS warehouse_stock_report;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;

DROP ROLE IF EXISTS app_developer;
DROP ROLE IF EXISTS report_analyst;

CREATE ROLE app_developer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE report_analyst WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone VARCHAR(50),
    company_name VARCHAR(150),
    billing_address TEXT NOT NULL,
    shipping_address TEXT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    credit_limit NUMERIC(12, 2) DEFAULT 1000.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    category VARCHAR(100) NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    cost_price NUMERIC(10, 2) NOT NULL,
    weight_kg NUMERIC(6, 2),
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_code VARCHAR(50) NOT NULL UNIQUE,
    warehouse_name VARCHAR(100) NOT NULL,
    location_address TEXT NOT NULL,
    manager_name VARCHAR(150),
    capacity_cubic_meters NUMERIC(10, 2),
    is_operational BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    warehouse_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    last_stocktake_date TIMESTAMP,
    FOREIGN KEY (warehouse_id) REFERENCES warehouses (warehouse_id) ON DELETE RESTRICT,
    FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE RESTRICT,
    UNIQUE (warehouse_id, product_id)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    order_number VARCHAR(100) NOT NULL UNIQUE,
    order_status VARCHAR(50) NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    tax_amount NUMERIC(10, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    promo_code VARCHAR(50),
    notes TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id) ON DELETE RESTRICT
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    product_id INT NOT NULL,
    quantity INT NOT NULL,
    unit_price NUMERIC(10, 2) NOT NULL,
    discount_amount NUMERIC(10, 2) DEFAULT 0.00,
    tax_rate NUMERIC(4, 2) DEFAULT 0.00,
    FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE RESTRICT
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INT NOT NULL,
    warehouse_id INT NOT NULL,
    tracking_number VARCHAR(150),
    carrier_name VARCHAR(100),
    shipment_status VARCHAR(50) NOT NULL,
    shipped_date TIMESTAMP,
    estimated_delivery TIMESTAMP,
    actual_delivery TIMESTAMP,
    FOREIGN KEY (order_id) REFERENCES orders (order_id) ON DELETE RESTRICT,
    FOREIGN KEY (warehouse_id) REFERENCES warehouses (warehouse_id) ON DELETE RESTRICT
);

CREATE TABLE audit_logs (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    record_id INT NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(100),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_email ON customers (email);
CREATE INDEX idx_products_sku ON products (sku);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_orders_order_date ON orders (order_date);
CREATE INDEX idx_inventory_product_warehouse ON inventory (product_id, warehouse_id);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_shipments_order_id ON shipments (order_id);

INSERT INTO customers (first_name, last_name, email, phone, company_name, billing_address, shipping_address, credit_limit) VALUES
('John', 'Doe', 'john.doe@example.com', '555-0100', 'Acme Corp', '123 Main St, Springfield', '123 Main St, Springfield', 5000.00),
('Jane', 'Smith', 'jane.smith@example.com', '555-0101', 'TechStart Inc', '456 Innovation Way, Boston', '456 Innovation Way, Boston', 10000.00),
('Bob', 'Johnson', 'bob.johnson@example.com', '555-0102', NULL, '789 Pine Rd, Seattle', '789 Pine Rd, Seattle', 1500.00),
('Alice', 'Williams', 'alice.williams@example.com', '555-0103', 'Retail Solutions', '321 Maple Ave, Austin', '321 Maple Ave, Austin', 7500.00),
('Charlie', 'Brown', 'charlie.brown@example.com', '555-0104', NULL, '147 Elm St, Minneapolis', '147 Elm St, Minneapolis', 500.00);

INSERT INTO products (sku, product_name, product_description, category, price, cost_price, weight_kg) VALUES
('PROD-001', 'High-Performance Laptop', '15-inch screen, 16GB RAM, 512GB SSD', 'Electronics', 1200.00, 800.00, 2.10),
('PROD-002', 'Wireless Noise-Cancelling Headphones', 'Over-ear Bluetooth headphones with active noise cancellation', 'Electronics', 250.00, 150.00, 0.35),
('PROD-003', 'Ergonomic Office Chair', 'Adjustable lumbar support and 3D armrests', 'Furniture', 350.00, 200.00, 15.00),
('PROD-004', 'Stainless Steel Water Bottle', 'Double-wall vacuum insulated 1-liter flask', 'Kitchenware', 30.00, 12.00, 0.45),
('PROD-005', 'Mechanical Gaming Keyboard', 'RGB backlit, tactile mechanical switches', 'Electronics', 120.00, 70.00, 1.10);

INSERT INTO warehouses (warehouse_code, warehouse_name, location_address, manager_name, capacity_cubic_meters) VALUES
('WH-EAST', 'East Coast Logistics Hub', '100 Distribution Dr, Newark NJ', 'Sarah Connor', 50000.00),
('WH-WEST', 'Pacific Distribution Center', '500 Portside Ave, Tacoma WA', 'John Connor', 75000.00),
('WH-CENTRAL', 'Midwest Fulfillment Center', '250 Prairie Lane, Chicago IL', 'Ellen Ripley', 60000.00);

INSERT INTO inventory (warehouse_id, product_id, quantity_on_hand, quantity_reserved, reorder_level, last_stocktake_date) VALUES
(1, 1, 50, 5, 10, '2024-01-15 09:00:00'),
(1, 2, 120, 20, 25, '2024-01-15 09:30:00'),
(1, 4, 300, 15, 50, '2024-01-15 10:00:00'),
(2, 1, 30, 2, 10, '2024-01-16 08:30:00'),
(2, 3, 80, 10, 15, '2024-01-16 09:15:00'),
(2, 5, 150, 25, 30, '2024-01-16 10:00:00'),
(3, 2, 90, 8, 20, '2024-01-17 11:00:00'),
(3, 3, 40, 5, 15, '2024-01-17 11:30:00'),
(3, 4, 250, 30, 50, '2024-01-17 12:00:00'),
(3, 5, 80, 12, 20, '2024-01-17 12:30:00');

INSERT INTO orders (customer_id, order_number, order_status, shipping_cost, tax_amount, total_amount, promo_code, notes) VALUES
(1, 'ORD-2024-001', 'Shipped', 15.00, 96.00, 1311.00, NULL, 'Signature required upon delivery'),
(2, 'ORD-2024-002', 'Processing', 0.00, 21.00, 271.00, 'WELCOME10', 'Leave at the front desk'),
(3, 'ORD-2024-003', 'Delivered', 25.00, 56.00, 781.00, NULL, NULL),
(4, 'ORD-2024-004', 'Pending', 10.00, 9.60, 139.60, 'FREESHIP', 'Deliver after 5 PM'),
(1, 'ORD-2024-005', 'Processing', 15.00, 48.00, 663.00, NULL, 'Expedited shipping requested');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_amount, tax_rate) VALUES
(1, 1, 1, 1200.00, 0.00, 0.08),
(2, 2, 1, 250.00, 25.00, 0.08),
(2, 4, 1, 30.00, 0.00, 0.08),
(3, 3, 2, 350.00, 0.00, 0.08),
(3, 4, 2, 30.00, 10.00, 0.08),
(4, 5, 1, 120.00, 10.00, 0.08),
(5, 2, 2, 250.00, 0.00, 0.08),
(5, 5, 1, 120.00, 0.00, 0.08);

INSERT INTO shipments (order_id, warehouse_id, tracking_number, carrier_name, shipment_status, shipped_date, estimated_delivery, actual_delivery) VALUES
(1, 1, '1Z999AA10123456784', 'UPS', 'Delivered', '2024-01-18 14:00:00', '2024-01-21 17:00:00', '2024-01-21 11:30:00'),
(3, 2, '940011189956321078', 'USPS', 'Delivered', '2024-01-19 10:00:00', '2024-01-23 18:00:00', '2024-01-22 15:45:00');

INSERT INTO audit_logs (table_name, action_type, record_id, old_values, new_values, performed_by) VALUES
('orders', 'INSERT', 1, NULL, '{"order_id": 1, "total_amount": 1311.00}', 'system_job'),
('orders', 'INSERT', 2, NULL, '{"order_id": 2, "total_amount": 271.00}', 'system_job'),
('shipments', 'UPDATE', 1, '{"shipment_status": "Shipped"}', '{"shipment_status": "Delivered"}', 'carrier_webhook');

CREATE VIEW customer_order_analytics AS
SELECT 
    c.customer_id,
    c.first_name || ' ' || c.last_name AS customer_full_name,
    c.company_name,
    COUNT(DISTINCT o.order_id) AS total_orders_placed,
    COALESCE(SUM(o.total_amount), 0.00) AS lifetime_value,
    COALESCE(AVG(o.total_amount), 0.00) AS average_order_value,
    MAX(o.order_date) AS most_recent_order_date,
    MIN(o.order_date) AS first_order_date,
    SUM(oi.quantity) AS total_items_purchased,
    COUNT(DISTINCT oi.product_id) AS unique_products_purchased,
    CASE 
        WHEN COALESCE(SUM(o.total_amount), 0.00) >= 5000.00 THEN 'VIP Gold'
        WHEN COALESCE(SUM(o.total_amount), 0.00) >= 1500.00 THEN 'VIP Silver'
        ELSE 'Standard'
    END AS customer_tier,
    DENSE_RANK() OVER (ORDER BY COALESCE(SUM(o.total_amount), 0.00) DESC) AS customer_revenue_rank
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
LEFT JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_id, c.first_name, c.last_name, c.company_name;

CREATE VIEW warehouse_stock_report AS
SELECT 
    w.warehouse_id,
    w.warehouse_code,
    w.warehouse_name,
    p.product_id,
    p.sku,
    p.product_name,
    p.category,
    i.quantity_on_hand,
    i.quantity_reserved,
    (i.quantity_on_hand - i.quantity_reserved) AS quantity_available,
    i.reorder_level,
    CASE 
        WHEN (i.quantity_on_hand - i.quantity_reserved) <= i.reorder_level THEN 'REORDER NOW'
        WHEN (i.quantity_on_hand - i.quantity_reserved) <= (i.reorder_level * 1.5) THEN 'STOCK LOW'
        ELSE 'OK'
    END AS stock_status,
    (i.quantity_on_hand * p.cost_price) AS total_inventory_cost_value,
    (i.quantity_on_hand * p.price) AS total_inventory_retail_value
FROM warehouses w
JOIN inventory i ON w.warehouse_id = i.warehouse_id
JOIN products p ON i.product_id = p.product_id;

CREATE VIEW product_performance_report AS
SELECT 
    p.product_id,
    p.sku,
    p.product_name,
    p.category,
    COALESCE(SUM(oi.quantity), 0) AS total_units_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0.00) AS gross_sales,
    COALESCE(SUM(oi.discount_amount), 0.00) AS total_discounts,
    COALESCE(SUM(oi.quantity * oi.unit_price) - SUM(oi.discount_amount), 0.00) AS net_sales,
    COALESCE(SUM(oi.quantity * p.cost_price), 0.00) AS total_product_cost,
    COALESCE((SUM(oi.quantity * oi.unit_price) - SUM(oi.discount_amount)) - SUM(oi.quantity * p.cost_price), 0.00) AS net_profit,
    CASE 
        WHEN COALESCE(SUM(oi.quantity * oi.unit_price) - SUM(oi.discount_amount), 0.00) = 0 THEN 0.00
        ELSE ROUND((COALESCE(((SUM(oi.quantity * oi.unit_price) - SUM(oi.discount_amount)) - SUM(oi.quantity * p.cost_price)), 0.00) / COALESCE(SUM(oi.quantity * oi.unit_price) - SUM(oi.discount_amount), 1.00)) * 100, 2)
    END AS profit_margin_percentage
FROM products p
LEFT JOIN order_items oi ON p.product_id = oi.product_id
GROUP BY p.product_id, p.sku, p.product_name, p.category;

GRANT USAGE ON SCHEMA public TO app_developer;
GRANT USAGE ON SCHEMA public TO report_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_developer;
GRANT SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_developer;

GRANT SELECT ON customer_order_analytics TO report_analyst;
GRANT SELECT ON warehouse_stock_report TO report_analyst;
GRANT SELECT ON product_performance_report TO report_analyst;