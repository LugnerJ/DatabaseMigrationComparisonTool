DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS shipping_carriers;

DROP USER IF EXISTS logistics_admin;
DROP USER IF EXISTS logistics_viewer;

CREATE USER logistics_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER logistics_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE shipping_carriers (
    carrier_id SERIAL PRIMARY KEY,
    carrier_name VARCHAR(255) NOT NULL UNIQUE,
    api_endpoint TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT carrier_name_length CHECK (char_length(carrier_name) >= 3)
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_name VARCHAR(255) NOT NULL,
    street_address VARCHAR(500) NOT NULL,
    city VARCHAR(100) NOT NULL,
    state VARCHAR(100) NOT NULL,
    postal_code VARCHAR(20) NOT NULL,
    country VARCHAR(100) DEFAULT 'United States',
    capacity_cubic_meters NUMERIC(12, 2) DEFAULT 10000.00,
    operating_costs NUMERIC(12, 2) DEFAULT (5000.00 * 1.05 - 250.00),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_operating_costs CHECK (operating_costs >= 0.00),
    CONSTRAINT check_capacity CHECK (capacity_cubic_meters > 0.00)
);

CREATE TABLE inventory_items (
    item_id SERIAL PRIMARY KEY,
    warehouse_id INTEGER NOT NULL REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    sku VARCHAR(100) NOT NULL UNIQUE,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    quantity_on_hand INTEGER DEFAULT 0,
    quantity_reserved INTEGER DEFAULT 0,
    unit_cost NUMERIC(12, 2) NOT NULL,
    suggested_retail_price NUMERIC(12, 2) DEFAULT (1.50 * 1.20),
    weight_kg NUMERIC(8, 2),
    dimensions_multiplier NUMERIC(10, 4) DEFAULT (2.54 * 12.00 / 100.00),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_quantity_on_hand CHECK (quantity_on_hand >= 0),
    CONSTRAINT check_quantity_reserved CHECK (quantity_reserved >= 0),
    CONSTRAINT check_inventory_limits CHECK (quantity_on_hand >= quantity_reserved),
    CONSTRAINT check_unit_cost CHECK (unit_cost > 0.00),
    CONSTRAINT check_retail_price CHECK (suggested_retail_price >= unit_cost)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_identifier VARCHAR(100) NOT NULL,
    order_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    order_status VARCHAR(50) DEFAULT 'Pending',
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    shipping_address TEXT NOT NULL,
    billing_address TEXT NOT NULL,
    currency VARCHAR(3) DEFAULT 'USD',
    discount_code VARCHAR(50),
    CONSTRAINT check_total_amount CHECK (total_amount >= 0.00),
    CONSTRAINT check_currency_length CHECK (char_length(currency) = 3)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    item_id INTEGER NOT NULL REFERENCES inventory_items(item_id) ON DELETE CASCADE,
    quantity_ordered INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    tax_rate NUMERIC(5, 4) DEFAULT (0.05 + 0.03 - 0.01),
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    CONSTRAINT check_quantity_ordered CHECK (quantity_ordered > 0),
    CONSTRAINT check_unit_price CHECK (unit_price >= 0.00),
    CONSTRAINT check_tax_rate CHECK (tax_rate >= 0.0000 AND tax_rate <= 1.0000),
    CONSTRAINT check_discount_amount CHECK (discount_amount >= 0.00 AND discount_amount <= unit_price * quantity_ordered)
);

CREATE TABLE shipments (
    shipment_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier_id INTEGER NOT NULL REFERENCES shipping_carriers(carrier_id) ON DELETE CASCADE,
    tracking_number VARCHAR(100),
    shipment_status VARCHAR(50) DEFAULT 'Manifested',
    shipped_at TIMESTAMP WITH TIME ZONE,
    estimated_delivery TIMESTAMP WITH TIME ZONE DEFAULT (CURRENT_TIMESTAMP + INTERVAL '5 days'),
    actual_delivery TIMESTAMP WITH TIME ZONE,
    shipping_cost NUMERIC(12, 2) DEFAULT 0.00,
    CONSTRAINT check_shipping_cost CHECK (shipping_cost >= 0.00),
    CONSTRAINT check_delivery_dates CHECK (shipped_at IS NULL OR actual_delivery IS NULL OR shipped_at <= actual_delivery)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    record_id INTEGER NOT NULL,
    old_values_text TEXT,
    new_values_text TEXT,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

COMMENT ON TABLE shipping_carriers IS 'Carriers contracted for delivering packages to retail customers';
COMMENT ON COLUMN shipping_carriers.api_endpoint IS 'Endpoint used to post parcel manifesting details';
COMMENT ON TABLE warehouses IS 'Physical nodes where inventory items are allocated and stored';
COMMENT ON TABLE inventory_items IS 'Individual SKUs mapped to physical warehouse locations';
COMMENT ON TABLE orders IS 'Customer orders containing header transaction elements';
COMMENT ON TABLE order_items IS 'Line items purchased under a transaction header';
COMMENT ON TABLE shipments IS 'Fulfillment details generated when handoff to carrier occurs';
COMMENT ON TABLE audit_logs IS 'System trace log tracking structural record alterations';

INSERT INTO shipping_carriers (carrier_name, api_endpoint, is_active, tax_identifier)
VALUES
('Global Express Logistics', 'https://api.globalexpress.example.com/v2/shipments', TRUE, 'TX-998124-A'),
('Swift Parcel Service', 'https://swiftparcel.example.org/api/v1', TRUE, 'TX-112233-B'),
('Oceanic Cargo Corp', 'https://oceanic-cargo.example.net/services', FALSE, 'TX-556677-C');

INSERT INTO warehouses (warehouse_name, street_address, city, state, postal_code, country, capacity_cubic_meters, operating_costs)
VALUES
('Eastern Distribution Center', '100 Logistics Blvd Suite A', 'Newark', 'NJ', '07101', 'United States', 25000.00, 12500.00),
('Western Logistics Hub', '500 Commerce Way', 'Reno', 'NV', '89501', 'United States', 35000.00, 18200.00 + 450.50),
('Southern Storage Annex', '12 Industry Dr', 'Dallas', 'TX', '75201', 'United States', 15000.00, (4000.00 * 1.10));

INSERT INTO inventory_items (warehouse_id, sku, title, description, quantity_on_hand, quantity_reserved, unit_cost, suggested_retail_price, weight_kg)
VALUES
(1, 'SKU-DRONE-X1', 'Enterprise Delivery Drone X1', 'High endurance octocopter for light payloads', 50, 5, 1200.00, 1200.00 * 1.65, 12.50),
(1, 'SKU-BATTERY-LP', 'Lithium Polymer Battery Pack', 'Spare battery for enterprise drone model X1', 200, 15, 150.00, 150.00 * 1.80, 1.85),
(2, 'SKU-PROPELLER-4', 'Carbon Fiber Propellers (Set of 4)', 'Balanced high-efficiency propellers', 500, 0, 45.00, 45.00 * 2.00, 0.35),
(2, 'SKU-CONTROLLER-5G', 'Pro RC Controller 5G', 'Long range remote controller with built-in live display', 30, 2, 350.00, 350.00 * 1.50, 0.95),
(3, 'SKU-CHARGER-DOCK', 'Multi-Battery Charging Station', 'Industrial smart charger for up to 6 batteries simultaneously', 15, 1, 450.00, 450.00 * 1.45, 4.20);

INSERT INTO orders (customer_identifier, order_status, total_amount, shipping_address, billing_address, discount_code)
VALUES
('CUST-4491-A', 'Processing', (1980.00 + 270.00 - 50.00), '123 Meadow Lane, Short Hills, NJ, 07078', '123 Meadow Lane, Short Hills, NJ, 07078', 'WELCOME10'),
('CUST-8102-B', 'Completed', (90.00 + 525.00), '789 Sunset Blvd, Los Angeles, CA, 90028', '789 Sunset Blvd, Los Angeles, CA, 90028', NULL),
('CUST-3312-C', 'Pending', (1980.00 * 2), '456 Oak Ave, Austin, TX, 78701', '456 Oak Ave, Austin, TX, 78701', 'BULKSAVE');

INSERT INTO order_items (order_id, item_id, quantity_ordered, unit_price, tax_rate, discount_amount)
VALUES
(1, 1, 1, 1980.00, 0.0700, 50.00),
(1, 2, 1, 270.00, 0.0700, 0.00),
(2, 3, 2, 90.00, 0.0825, 0.00),
(2, 4, 1, 525.00, 0.0825, 0.00),
(3, 1, 2, 1980.00, 0.0625, 150.00);

INSERT INTO shipments (order_id, carrier_id, tracking_number, shipment_status, shipped_at, estimated_delivery, shipping_cost)
VALUES
(1, 1, 'TRK-GLOBAL-99882211', 'In Transit', CURRENT_TIMESTAMP - INTERVAL '1 day', CURRENT_TIMESTAMP + INTERVAL '3 days', 45.50),
(2, 2, 'TRK-SWIFT-11223344', 'Delivered', CURRENT_TIMESTAMP - INTERVAL '3 days', CURRENT_TIMESTAMP - INTERVAL '1 day', 15.00 + 3.50);

INSERT INTO audit_logs (table_name, action_type, record_id, old_values_text, new_values_text)
VALUES
('inventory_items', 'UPDATE', 1, 'quantity_on_hand: 55, quantity_reserved: 0', 'quantity_on_hand: 50, quantity_reserved: 5'),
('orders', 'INSERT', 1, NULL, 'customer_identifier: CUST-4491-A, total_amount: 2200.00'),
('shipments', 'UPDATE', 2, 'shipment_status: Manifested', 'shipment_status: Delivered');

REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM logistics_admin;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM logistics_viewer;

GRANT USAGE ON SCHEMA public TO logistics_admin, logistics_viewer;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipping_carriers TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_items TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipments TO logistics_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO logistics_admin;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO logistics_admin;

GRANT SELECT ON TABLE shipping_carriers TO logistics_viewer;
GRANT SELECT ON TABLE warehouses TO logistics_viewer;
GRANT SELECT ON TABLE inventory_items TO logistics_viewer;
GRANT SELECT ON TABLE orders TO logistics_viewer;
GRANT SELECT ON TABLE order_items TO logistics_viewer;
GRANT SELECT ON TABLE shipments TO logistics_viewer;
GRANT SELECT ON TABLE audit_logs TO logistics_viewer;