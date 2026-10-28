DROP VIEW IF EXISTS warehouse_utilization;
DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS product_inventory_status;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS customers;

DROP USER IF EXISTS app_read_only_user;
DROP USER IF EXISTS app_read_write_user;

CREATE USER app_read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(255),
    contact_email VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    address_state VARCHAR(100),
    address_country VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_supplier_email UNIQUE (contact_email)
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    CONSTRAINT unique_category_name UNIQUE (category_name)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    supplier_id INT REFERENCES suppliers(supplier_id),
    category_id INT REFERENCES categories(category_id),
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    msrp NUMERIC(12, 2),
    weight_kg NUMERIC(8, 2),
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_product_sku UNIQUE (sku),
    CONSTRAINT chk_unit_price CHECK (unit_price > 0),
    CONSTRAINT chk_msrp CHECK (msrp >= unit_price),
    CONSTRAINT chk_weight CHECK (weight_kg > 0)
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_name VARCHAR(100) NOT NULL,
    location VARCHAR(255) NOT NULL,
    capacity_m3 NUMERIC(10, 2) NOT NULL,
    CONSTRAINT unique_warehouse_name UNIQUE (warehouse_name),
    CONSTRAINT chk_capacity CHECK (capacity_m3 > 0)
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    warehouse_id INT REFERENCES warehouses(warehouse_id),
    product_id INT REFERENCES products(product_id),
    quantity_on_hand INT NOT NULL DEFAULT 0,
    reorder_level INT NOT NULL DEFAULT 10,
    last_stock_take TIMESTAMP,
    CONSTRAINT unique_warehouse_product UNIQUE (warehouse_id, product_id),
    CONSTRAINT chk_qty_on_hand CHECK (quantity_on_hand >= 0),
    CONSTRAINT chk_reorder_lvl CHECK (reorder_level >= 0)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    registration_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT unique_customer_email UNIQUE (email)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INT REFERENCES customers(customer_id),
    order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipped_date TIMESTAMP,
    status VARCHAR(50) NOT NULL DEFAULT 'Pending',
    shipping_address TEXT NOT NULL,
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    CONSTRAINT chk_order_status CHECK (status IN ('Pending', 'Processing', 'Shipped', 'Delivered', 'Cancelled')),
    CONSTRAINT chk_shipped_date CHECK (shipped_date IS NULL OR shipped_date >= order_date)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    product_id INT REFERENCES products(product_id),
    quantity INT NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount NUMERIC(5, 2) NOT NULL DEFAULT 0.00,
    CONSTRAINT chk_item_quantity CHECK (quantity > 0),
    CONSTRAINT chk_item_price CHECK (unit_price > 0),
    CONSTRAINT chk_item_discount CHECK (discount >= 0.00 AND discount <= 100.00)
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INT REFERENCES orders(order_id),
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(100),
    shipment_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    estimated_delivery TIMESTAMP,
    CONSTRAINT chk_delivery_date CHECK (estimated_delivery IS NULL OR estimated_delivery >= shipment_date)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    changed_by VARCHAR(100) DEFAULT CURRENT_USER,
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_value TEXT,
    new_value TEXT
);

CREATE INDEX idx_products_category ON products(category_id);
CREATE INDEX idx_products_supplier ON products(supplier_id);
CREATE INDEX idx_inventory_product ON inventory(product_id);
CREATE INDEX idx_orders_customer ON orders(customer_id);
CREATE INDEX idx_order_items_order ON order_items(order_id);
CREATE INDEX idx_shipments_order ON shipments(order_id);

INSERT INTO suppliers (company_name, contact_name, contact_email, phone, address_street, address_city, address_state, address_country, postal_code)
VALUES
('Global Tech Parts Inc', 'John Doe', 'john.doe@globaltech.example.com', '+1-555-0199', '123 Innovation Way', 'San Jose', 'California', 'USA', '95112'),
('EuroLogistics Components', 'Marie Dubois', 'marie.dubois@eurolog.example.com', '+33-1-422778', '45 Rue de la Gare', 'Paris', 'Île-de-France', 'France', '75001'),
('Pacific Rim Manufacturing', 'Akira Tanaka', 'tanaka@pacrim.example.co.jp', '+81-3-3210', '1-2 Chiyoda', 'Tokyo', 'Tokyo', 'Japan', '100-0001'),
('Southern Hemisphere Trade', 'Bruce Smith', 'bruce@southtrade.example.com.au', '+61-2-9200', '88 George St', 'Sydney', 'New South Wales', 'Australia', '2000'),
('Americas Supply Network', 'Carlos Gomez', 'carlos@amsupply.example.mx', '+52-55-5555', 'Av. Reforma 450', 'Mexico City', 'CDMX', 'Mexico', '06600');

INSERT INTO categories (category_name, description)
VALUES
('Electronics', 'Microcontrollers, sensors, processors, and other electrical semiconductor elements'),
('Mechanical Hardware', 'Fasteners, custom brackets, gears, pulleys, and robotic structures'),
('Power & Batteries', 'Lithium batteries, AC-to-DC converters, linear power supplies, and solar panels'),
('Cables & Harnesses', 'High-speed data cables, ribbon cables, high-voltage wires, and crimp connectors'),
('Enclosures & Cases', 'Aluminum extruded profiles, ABS plastic boxes, and customized metal sheets');

INSERT INTO products (supplier_id, category_id, product_name, sku, unit_price, msrp, weight_kg, is_discontinued)
SELECT
    s.supplier_id,
    c.category_id,
    'Prod-' || c.category_name || '-' || s.supplier_id || '-' || i AS product_name,
    'SKU-' || UPPER(SUBSTRING(c.category_name FROM 1 FOR 3)) || '-' || s.supplier_id || '-' || (1000 + i * 17) AS sku,
    ROUND(CAST(25.50 + (i * 12.35) % 150.00 AS NUMERIC), 2) AS unit_price,
    ROUND(CAST((25.50 + (i * 12.35) % 150.00) * 1.35 AS NUMERIC), 2) AS msrp,
    ROUND(CAST(0.15 + (i * 0.45) % 12.50 AS NUMERIC), 2) AS weight_kg,
    FALSE
FROM suppliers s
CROSS JOIN categories c
CROSS JOIN generate_series(1, 3) AS i;

INSERT INTO warehouses (warehouse_name, location, capacity_m3)
VALUES
('North America Central Hub', 'Chicago, Illinois, USA', 150000.00),
('Western Europe Depot', 'Rotterdam, Netherlands', 120000.00),
('Asia-Pacific Logistics Center', 'Singapore', 200000.00);

INSERT INTO inventory (warehouse_id, product_id, quantity_on_hand, reorder_level, last_stock_take)
SELECT
    w.warehouse_id,
    p.product_id,
    CAST((p.product_id * w.warehouse_id * 17) % 500 AS INT) AS quantity_on_hand,
    CAST(20 + (p.product_id * 3) % 40 AS INT) AS reorder_level,
    CURRENT_TIMESTAMP - CAST((p.product_id % 30) || ' days' AS INTERVAL)
FROM warehouses w
CROSS JOIN products p;

INSERT INTO customers (first_name, last_name, email, phone, registration_date)
VALUES
('Alice', 'Vance', 'alice.vance@customer.example.com', '+1-555-4321', '2023-01-15'),
('Bob', 'Marley', 'bob.marley@customer.example.com', '+1-555-8765', '2023-03-22'),
('Charlie', 'Chaplin', 'charlie.c@customer.example.com', '+44-20-7946', '2023-05-10'),
('Diana', 'Prince', 'diana.p@customer.example.com', '+1-555-1111', '2023-08-01'),
('Ethan', 'Hunt', 'ethan.h@customer.example.com', '+1-555-9999', '2023-11-12');

INSERT INTO orders (customer_id, order_date, shipped_date, status, shipping_address, total_amount)
SELECT
    c.customer_id,
    CURRENT_TIMESTAMP - CAST((c.customer_id * 5) || ' days' AS INTERVAL) AS order_date,
    CASE
        WHEN c.customer_id % 2 = 0 THEN CURRENT_TIMESTAMP - CAST((c.customer_id * 5 - 2) || ' days' AS INTERVAL)
        ELSE NULL
    END AS shipped_date,
    CASE
        WHEN c.customer_id % 2 = 0 THEN 'Shipped'::VARCHAR
        ELSE 'Pending'::VARCHAR
    END AS status,
    'Main Street No. ' || (c.customer_id * 12) || ', Cityville, Country',
    0.00
FROM customers c;

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount)
SELECT
    o.order_id,
    p.product_id,
    CAST(1 + (o.order_id + p.product_id) % 5 AS INT) AS quantity,
    p.unit_price,
    ROUND(CAST(((o.order_id * p.product_id) % 3) * 5.00 AS NUMERIC), 2) AS discount
FROM orders o
CROSS JOIN (SELECT * FROM products LIMIT 3) p;

UPDATE orders o
SET total_amount = COALESCE(
    (
        SELECT SUM(ROUND(oi.quantity * oi.unit_price * (1.0 - oi.discount / 100.0), 2))
        FROM order_items oi
        WHERE oi.order_id = o.order_id
    ),
    0.00
);

INSERT INTO shipments (order_id, carrier_name, tracking_number, shipment_date, estimated_delivery)
SELECT
    o.order_id,
    'DHL Express'::VARCHAR,
    'TRK-' || (o.order_id * 104857) || '-US',
    o.shipped_date,
    o.shipped_date + INTERVAL '3 days'
FROM orders o
WHERE o.shipped_date IS NOT NULL;

INSERT INTO audit_logs (table_name, action_type, old_value, new_value)
VALUES
('suppliers', 'INSERT', NULL, 'Bulk import of 5 reference suppliers'),
('categories', 'INSERT', NULL, 'Bulk import of 5 reference product categories'),
('products', 'INSERT', NULL, 'Bulk dynamic generation of product matrix'),
('inventory', 'INSERT', NULL, 'Initial warehouse inventory initialization');

CREATE VIEW product_inventory_status AS
SELECT
    p.product_id,
    p.product_name,
    p.sku,
    c.category_name,
    s.company_name AS supplier_name,
    SUM(i.quantity_on_hand) AS total_quantity,
    AVG(p.unit_price) AS unit_price,
    SUM(i.quantity_on_hand * p.unit_price) AS total_valuation,
    CASE
        WHEN SUM(i.quantity_on_hand) = 0 THEN 'OUT OF STOCK'
        WHEN SUM(i.quantity_on_hand) <= SUM(i.reorder_level) THEN 'REORDER REQUIRED'
        ELSE 'HEALTHY'
    END AS stock_status,
    RANK() OVER (PARTITION BY c.category_name ORDER BY SUM(i.quantity_on_hand * p.unit_price) DESC) AS rank_in_category
FROM products p
JOIN categories c ON p.category_id = c.category_id
JOIN suppliers s ON p.supplier_id = s.supplier_id
LEFT JOIN inventory i ON p.product_id = i.product_id
GROUP BY p.product_id, p.product_name, p.sku, c.category_name, s.company_name;

CREATE VIEW customer_order_summary AS
SELECT
    c.customer_id,
    UPPER(c.last_name) || ', ' || c.first_name AS customer_full_name,
    c.email,
    COUNT(o.order_id) AS total_orders,
    COALESCE(SUM(o.total_amount), 0.00) AS total_spend,
    COALESCE(AVG(o.total_amount), 0.00) AS average_order_value,
    MAX(o.order_date) AS most_recent_order_date,
    CASE
        WHEN COALESCE(SUM(o.total_amount), 0.00) >= 1000.00 THEN 'PLATINUM'
        WHEN COALESCE(SUM(o.total_amount), 0.00) >= 500.00 THEN 'GOLD'
        WHEN COALESCE(SUM(o.total_amount), 0.00) >= 100.00 THEN 'SILVER'
        ELSE 'BRONZE'
    END AS customer_tier
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_id, c.last_name, c.first_name, c.email;

CREATE VIEW warehouse_utilization AS
SELECT
    w.warehouse_id,
    w.warehouse_name,
    w.location,
    w.capacity_m3,
    SUM(i.quantity_on_hand * COALESCE(p.weight_kg, 1.0) * 0.005) AS estimated_used_m3,
    ROUND(
        CAST(
            (SUM(i.quantity_on_hand * COALESCE(p.weight_kg, 1.0) * 0.005) / w.capacity_m3) * 100.0
            AS NUMERIC
        ),
        2
    ) AS utilization_percentage
FROM warehouses w
LEFT JOIN inventory i ON w.warehouse_id = i.warehouse_id
LEFT JOIN products p ON i.product_id = p.product_id
GROUP BY w.warehouse_id, w.warehouse_name, w.location, w.capacity_m3;

ALTER TABLE suppliers ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE customers ADD COLUMN notes TEXT;
ALTER TABLE products ADD COLUMN lead_time_days INT DEFAULT 5;

GRANT USAGE ON SCHEMA public TO app_read_only_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only_user;

GRANT USAGE ON SCHEMA public TO app_read_write_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_read_write_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_read_write_user;