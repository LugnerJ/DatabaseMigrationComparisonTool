DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_activity_metrics;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS sales_summaries;

DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(150) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(50),
    phone VARCHAR(30),
    email VARCHAR(100),
    address_line1 VARCHAR(255),
    address_line2 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    parent_category_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (parent_category_id) REFERENCES categories(category_id) ON DELETE CASCADE
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    supplier_id INTEGER,
    category_id INTEGER,
    quantity_per_unit VARCHAR(50),
    unit_price NUMERIC(12, 2) NOT NULL,
    msrp NUMERIC(12, 2),
    weight_kg NUMERIC(8, 3),
    is_discontinued BOOLEAN DEFAULT FALSE,
    attributes JSON,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (supplier_id) REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    FOREIGN KEY (category_id) REFERENCES categories(category_id) ON DELETE CASCADE
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_uuid UUID DEFAULT gen_random_uuid() UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone VARCHAR(30),
    date_of_birth DATE,
    shipping_address TEXT,
    billing_address TEXT,
    marketing_opt_in BOOLEAN DEFAULT FALSE,
    account_balance NUMERIC(12, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id SERIAL PRIMARY KEY,
    product_id INTEGER UNIQUE NOT NULL,
    warehouse_location VARCHAR(100),
    units_in_stock INTEGER DEFAULT 0,
    units_on_order INTEGER DEFAULT 0,
    reorder_level INTEGER DEFAULT 10,
    last_stock_take TIMESTAMP,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP,
    shipped_date TIMESTAMP,
    ship_via VARCHAR(100),
    freight_charge NUMERIC(10, 2) DEFAULT 0.00,
    sales_tax_rate NUMERIC(5, 2) DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'Pending',
    shipping_notes TEXT,
    billing_notes TEXT,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    discount_percent NUMERIC(5, 2) DEFAULT 0.00,
    tax_percent NUMERIC(5, 2) DEFAULT 0.00,
    estimated_delivery_date DATE,
    FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE CASCADE
);

CREATE TABLE audit_logs (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    old_state JSON,
    new_state JSON,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE sales_summaries (
    summary_id SERIAL PRIMARY KEY,
    calculation_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    total_sales_amount NUMERIC(16, 4),
    discount_impact_amount NUMERIC(16, 4),
    effective_tax_collected NUMERIC(16, 4),
    highest_selling_category VARCHAR(150),
    efficiency_ratio NUMERIC(10, 6)
);

CREATE TABLE user_activity_metrics (
    metric_id SERIAL PRIMARY KEY,
    user_name VARCHAR(100) NOT NULL,
    action_performed VARCHAR(150) NOT NULL,
    session_duration_minutes INTEGER,
    requests_processed NUMERIC(10, 2),
    anomaly_detected BOOLEAN DEFAULT FALSE,
    payload_metadata JSON,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO categories (category_name, description, parent_category_id) VALUES 
('Electronics', 'Devices, gadgets, and general electronic equipment including smart home gear and computing peripherals', NULL),
('Computers', 'Laptops, Desktops, Servers, and integrated systems', 1),
('Smartphones', 'Mobile communication devices and handheld cellular computers', 1),
('Home Appliances', 'Household equipment including kitchen tools, cleaning machines, and climate control devices', NULL),
('Kitchen', 'Ovens, microwaves, refrigerators, and minor cooking utilities', 4);

INSERT INTO suppliers (company_name, contact_name, contact_title, phone, email, address_line1, city, postal_code, country) VALUES
('TechCorp Solutions', 'Alice Vance', 'Sales Director', '+1-555-0199', 'sales@techcorp.example.com', '100 Silicon Way', 'San Jose', '95110', 'USA'),
('Apex Logistics & Parts', 'Bob Miller', 'Lead Broker', '+44-20-7946-0192', 'bob@apexparts.example.co.uk', '45 Thames St', 'London', 'EC1A 1BB', 'UK'),
('Global Appliance MFG', 'Chen Wei', 'Export Coordinator', '+86-21-6213-7890', 'export@globalmfg.example.cn', '888 Pudong Ave', 'Shanghai', '200120', 'China');

INSERT INTO products (sku, product_name, supplier_id, category_id, quantity_per_unit, unit_price, msrp, weight_kg, attributes) VALUES
('TECH-LAP-001', 'QuantumBook 15 Pro', 1, 2, '1 unit', 1299.99, 1499.99, 1.850, CAST('{"cpu": "Intel i9", "ram": "32GB", "storage": "1TB SSD", "color": "Space Gray", "warranty_years": 3}' AS json)),
('TECH-PHN-099', 'Nexus 12 Ultra', 1, 3, '1 unit', 899.00, 999.00, 0.210, CAST('{"screen": "6.7 inch OLED", "camera": "108MP", "battery": "5000mAh", "os": "Android 14", "waterproof": true}' AS json)),
('APLX-MWR-023', 'Inverter Wave Microwave', 3, 5, '1 unit', 189.50, 220.00, 12.300, CAST('{"capacity_liters": 25, "power_watts": 900, "modes": ["Defrost", "Grill", "Popcorn"], "color": "Stainless Steel"}' AS json)),
('TECH-MOU-444', 'Pro-Glide Wireless Mouse', 2, 2, '5 units per box', 45.00, 59.99, 0.095, CAST('{"connectivity": "Bluetooth & 2.4GHz USB", "dpi": 16000, "battery_life_days": 70}' AS json));

INSERT INTO customers (first_name, last_name, email, phone, date_of_birth, shipping_address, billing_address, marketing_opt_in, account_balance) VALUES
('John', 'Doe', 'john.doe@example.com', '+1-234-567-8901', '1985-05-15', '123 Elm St, Springfield, OR, 97477', '123 Elm St, Springfield, OR, 97477', TRUE, 150.00),
('Jane', 'Smith', 'jane.smith@example.org', '+1-987-654-3210', '1990-11-23', '456 Oak Ave, Metropolis, NY, 10001', 'PO Box 9998, Metropolis, NY, 10001', FALSE, 0.00),
('Alex', 'Gomez', 'alex.g@example.io', '+34-612-345-678', '1995-02-02', 'Calle Mayor 12, Madrid, 28013, Spain', 'Calle Mayor 12, Madrid, 28013, Spain', TRUE, 12.50);

INSERT INTO inventory (product_id, warehouse_location, units_in_stock, units_on_order, reorder_level, last_stock_take) VALUES
(1, 'WH-A-Row3-Shelf2', 45, 10, 15, '2023-10-01 08:30:00'),
(2, 'WH-A-Row4-Shelf1', 120, 50, 30, '2023-10-01 09:00:00'),
(3, 'WH-B-Row1-Shelf5', 12, 5, 5, '2023-09-28 14:15:00'),
(4, 'WH-A-Row1-Shelf1', 350, 0, 50, '2023-10-02 11:45:00');

INSERT INTO orders (customer_id, order_date, required_date, shipped_date, ship_via, freight_charge, sales_tax_rate, status, shipping_notes, billing_notes) VALUES
(1, '2023-10-05 10:00:00', '2023-10-12 10:00:00', '2023-10-06 14:00:00', 'FedEx Ground', 15.50, 8.25, 'Shipped', 'Leave on back porch if not home', 'Charged to card ending in 4321'),
(2, '2023-10-06 11:30:00', '2023-10-13 11:30:00', NULL, 'DHL Express', 45.00, 0.00, 'Processing', 'Requires signature', 'Invoice set to corporate HQ'),
(3, '2023-10-07 09:15:00', '2023-10-14 09:15:00', '2023-10-08 16:30:00', 'Local Post', 5.00, 21.00, 'Delivered', 'Ring bell 2B', 'Tax exempted for international trade group');

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_percent, tax_percent, estimated_delivery_date) VALUES
(1, 1, 1, 1299.99, 5.00, 8.25, '2023-10-10'),
(1, 4, 2, 45.00, 0.00, 8.25, '2023-10-10'),
(2, 2, 3, 899.00, 10.00, 0.00, '2023-10-11'),
(3, 3, 1, 189.50, 0.00, 21.00, '2023-10-12');

INSERT INTO audit_logs (table_name, action_type, old_state, new_state, performed_by)
SELECT 
    'products' AS table_name,
    'PRICE_DIVERGENCE_ADJUSTMENT' AS action_type,
    NULL::json AS old_state,
    CAST('{"sku": "' || p.sku || '", "old_msrp": ' || p.msrp || ', "new_calculated_target": ' || (p.unit_price * 1.15) || '}' AS json) AS new_state,
    'SYSTEM_DAEMON' AS performed_by
FROM products p
WHERE p.msrp > (p.unit_price * 1.10);

INSERT INTO sales_summaries (total_sales_amount, discount_impact_amount, effective_tax_collected, highest_selling_category, efficiency_ratio)
WITH order_breakdown AS (
    SELECT 
        oi.order_id,
        (oi.quantity * oi.unit_price) AS raw_subtotal,
        ((oi.quantity * oi.unit_price) * (oi.discount_percent / 100.00)) AS absolute_discount,
        (((oi.quantity * oi.unit_price) - ((oi.quantity * oi.unit_price) * (oi.discount_percent / 100.00))) * (oi.tax_percent / 100.00)) AS calculated_tax
    FROM order_items oi
),
order_aggregates AS (
    SELECT
        ob.order_id,
        SUM(ob.raw_subtotal) AS gross,
        SUM(ob.absolute_discount) AS discount,
        SUM(ob.calculated_tax) AS tax,
        (SUM(ob.raw_subtotal) - SUM(ob.absolute_discount) + SUM(ob.calculated_tax)) AS net
    FROM order_breakdown ob
    GROUP BY ob.order_id
),
category_sales AS (
    SELECT 
        c.category_name,
        SUM(oi.quantity * oi.unit_price) AS total_gross
    FROM order_items oi
    JOIN products p ON oi.product_id = p.product_id
    JOIN categories c ON p.category_id = c.category_id
    GROUP BY c.category_name
),
top_category AS (
    SELECT category_name 
    FROM category_sales 
    ORDER BY total_gross DESC 
    LIMIT 1
)
SELECT 
    COALESCE(SUM(oa.net), 0.00) AS total_sales_amount,
    COALESCE(SUM(oa.discount), 0.00) AS discount_impact_amount,
    COALESCE(SUM(oa.tax), 0.00) AS effective_tax_collected,
    COALESCE((SELECT category_name FROM top_category), 'Unknown') AS highest_selling_category,
    COALESCE(
        (SUM(oa.net) / NULLIF(SUM(oa.gross), 0.00)) * 
        (1.000000 - (SUM(oa.discount) / NULLIF(SUM(oa.gross), 0.00))),
        1.000000
    ) AS efficiency_ratio
FROM order_aggregates oa;

UPDATE inventory iv
SET units_on_order = iv.units_on_order + CAST(
    CEIL(
        (iv.reorder_level - iv.units_in_stock) * 1.50 + 
        CASE 
            WHEN iv.warehouse_location LIKE 'WH-A%' THEN 10 
            ELSE 5 
        END
    ) AS INTEGER
)
FROM products p
WHERE iv.product_id = p.product_id
  AND iv.units_in_stock < iv.reorder_level;

INSERT INTO user_activity_metrics (user_name, action_performed, session_duration_minutes, requests_processed, anomaly_detected, payload_metadata)
VALUES (
    'application_user',
    UPPER('inventory_sync_' || TO_CHAR(CURRENT_TIMESTAMP, 'YYYYMMDD_HH24MISS')),
    95,
    CAST(ABS(ROUND(CAST(SIN(EXTRACT(EPOCH FROM CURRENT_TIMESTAMP)) * 1000.00 AS numeric), 2)) AS NUMERIC),
    CASE 
        WHEN ABS(ROUND(CAST(SIN(EXTRACT(EPOCH FROM CURRENT_TIMESTAMP)) * 1000.00 AS numeric), 2)) > 800.00 THEN TRUE 
        ELSE FALSE 
    END,
    CAST('{"engine": "PostgreSQL 16", "process_pid": ' || pg_backend_pid() || '}' AS json)
);

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM public;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM public;

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE suppliers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE categories TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO application_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_activity_metrics TO application_user;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO application_user;

GRANT SELECT ON TABLE suppliers TO reporting_user;
GRANT SELECT ON TABLE categories TO reporting_user;
GRANT SELECT ON TABLE products TO reporting_user;
GRANT SELECT ON TABLE inventory TO reporting_user;
GRANT SELECT ON TABLE sales_summaries TO reporting_user;
GRANT SELECT ON TABLE user_activity_metrics TO reporting_user;

GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO reporting_user;