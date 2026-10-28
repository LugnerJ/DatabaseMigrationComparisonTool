DROP VIEW IF EXISTS view_warehouse_inventory_analysis;
DROP VIEW IF EXISTS view_shipment_details;
DROP VIEW IF EXISTS view_warehouse_metrics;
DROP TABLE IF EXISTS shipment_logs;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS inventory_items;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS users_registry;

DROP ROLE IF EXISTS logistics_admin;
DROP ROLE IF EXISTS logistics_viewer;

CREATE ROLE logistics_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE logistics_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_registry (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(150) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    user_metadata JSONB DEFAULT '{}'::jsonb
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_code VARCHAR(50) NOT NULL UNIQUE,
    warehouse_name VARCHAR(150) NOT NULL,
    capacity_cubic_meters DECIMAL(12, 2) NOT NULL,
    manager_id INT REFERENCES users_registry(user_id) ON DELETE CASCADE,
    street_address VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_items (
    item_id BIGSERIAL PRIMARY KEY,
    warehouse_id INT REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    quantity INT NOT NULL DEFAULT 0,
    unit_price DECIMAL(10, 2) NOT NULL,
    weight_kg DECIMAL(8, 2) NOT NULL,
    dimensions_json JSONB DEFAULT '{}'::jsonb,
    last_updated TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    origin_warehouse_id INT REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    destination_warehouse_id INT REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    carrier_name VARCHAR(150) NOT NULL,
    tracking_number VARCHAR(100) UNIQUE,
    shipment_status VARCHAR(50) NOT NULL,
    shipment_cost DECIMAL(10, 2) NOT NULL DEFAULT 0.00,
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipment_logs (
    log_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT REFERENCES shipments(shipment_id) ON DELETE CASCADE,
    status_update VARCHAR(50) NOT NULL,
    notes TEXT,
    updated_by INT REFERENCES users_registry(user_id) ON DELETE CASCADE,
    logged_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE users_registry ADD COLUMN updated_at TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE inventory_items ADD COLUMN minimum_stock_level INT DEFAULT 10;

CREATE VIEW view_warehouse_metrics AS
SELECT
    w.warehouse_id,
    w.warehouse_code,
    w.warehouse_name,
    w.capacity_cubic_meters,
    COUNT(i.item_id) AS unique_item_count,
    SUM(i.quantity) AS total_item_quantity,
    COALESCE(SUM(i.quantity * i.unit_price), 0.00) AS total_inventory_value,
    COALESCE(SUM(i.quantity * i.weight_kg), 0.00) AS total_weight_kg,
    CASE
        WHEN w.capacity_cubic_meters > 0 THEN
            (COALESCE(SUM(i.quantity * CAST(NULLIF(i.dimensions_json->>'volume', '') AS DECIMAL)), 0.00) / w.capacity_cubic_meters) * 100
        ELSE 0.00
    END AS capacity_utilization_percentage
FROM warehouses w
LEFT JOIN inventory_items i ON w.warehouse_id = i.warehouse_id
GROUP BY w.warehouse_id, w.warehouse_code, w.warehouse_name, w.capacity_cubic_meters;

CREATE VIEW view_shipment_details AS
SELECT
    s.shipment_id,
    s.carrier_name,
    s.tracking_number,
    s.shipment_status,
    s.shipment_cost,
    s.estimated_delivery,
    s.actual_delivery,
    w_orig.warehouse_name AS origin_name,
    w_orig.city AS origin_city,
    w_orig.country AS origin_country,
    w_dest.warehouse_name AS destination_name,
    w_dest.city AS destination_city,
    w_dest.country AS destination_country,
    COALESCE(
        (SELECT sl.notes
         FROM shipment_logs sl
         WHERE sl.shipment_id = s.shipment_id
         ORDER BY sl.logged_at DESC
         LIMIT 1),
        'No logs available'
    ) AS latest_log_note,
    EXTRACT(EPOCH FROM (s.actual_delivery - s.created_at))/3600 AS transit_duration_hours,
    CASE
        WHEN s.actual_delivery IS NULL AND CURRENT_TIMESTAMP > s.estimated_delivery THEN 'DELAYED'
        WHEN s.actual_delivery IS NOT NULL AND s.actual_delivery > s.estimated_delivery THEN 'DELIVERED LATE'
        WHEN s.actual_delivery IS NOT NULL AND s.actual_delivery <= s.estimated_delivery THEN 'DELIVERED ON TIME'
        ELSE 'IN TRANSIT'
    END AS delivery_performance_status
FROM shipments s
JOIN warehouses w_orig ON s.origin_warehouse_id = w_orig.warehouse_id
JOIN warehouses w_dest ON s.destination_warehouse_id = w_dest.warehouse_id;

CREATE VIEW view_warehouse_inventory_analysis AS
WITH inventory_ranked AS (
    SELECT
        i.item_id,
        i.sku,
        i.product_name,
        i.quantity,
        i.unit_price,
        i.quantity * i.unit_price AS total_value,
        w.warehouse_id,
        w.warehouse_code,
        w.warehouse_name,
        ROW_NUMBER() OVER (PARTITION BY w.warehouse_id ORDER BY (i.quantity * i.unit_price) DESC) as value_rank
    FROM inventory_items i
    JOIN warehouses w ON i.warehouse_id = w.warehouse_id
)
SELECT
    ir.warehouse_id,
    ir.warehouse_code,
    ir.warehouse_name,
    ir.sku AS top_value_sku,
    ir.product_name AS top_value_product_name,
    ir.quantity AS top_value_quantity,
    ir.unit_price AS top_value_unit_price,
    ir.total_value AS top_value_total_worth,
    (SELECT SUM(quantity * unit_price) FROM inventory_items WHERE warehouse_id = ir.warehouse_id) AS overall_warehouse_value,
    ROUND((ir.total_value / NULLIF((SELECT SUM(quantity * unit_price) FROM inventory_items WHERE warehouse_id = ir.warehouse_id), 0)) * 100, 2) AS percent_of_total_warehouse_value
FROM inventory_ranked ir
WHERE ir.value_rank = 1;

INSERT INTO users_registry (username, email, password_hash, user_metadata)
VALUES
('system_admin', 'admin@logistics.corp', 'hash_sha256_placeholder_value_1', '{"role": "superuser", "dept": "IT"}'),
('warehouse_mgr_1', 'mgr1@logistics.corp', 'hash_sha256_placeholder_value_2', '{"role": "manager", "dept": "Logistics"}'),
('warehouse_mgr_2', 'mgr2@logistics.corp', 'hash_sha256_placeholder_value_3', '{"role": "manager", "dept": "Logistics"}'),
('operator_jim', 'jim@logistics.corp', 'hash_sha256_placeholder_value_4', '{"role": "operator", "dept": "Floor"}');

INSERT INTO warehouses (warehouse_code, warehouse_name, capacity_cubic_meters, manager_id, street_address, city, country)
VALUES
('WH-EAST-01', 'Boston Logistics Hub', 50000.00, (SELECT user_id FROM users_registry WHERE username = 'warehouse_mgr_1'), '100 Terminal St', 'Boston', 'USA'),
('WH-WEST-02', 'Seattle Distribution Center', 75000.00, (SELECT user_id FROM users_registry WHERE username = 'warehouse_mgr_2'), '4500 Industry Way', 'Seattle', 'USA');

INSERT INTO inventory_items (warehouse_id, sku, product_name, quantity, unit_price, weight_kg, dimensions_json, minimum_stock_level)
VALUES
((SELECT warehouse_id FROM warehouses WHERE warehouse_code = 'WH-EAST-01'), 'SKU-APP-001', 'Industrial Air Pump', 120, 299.99, 14.50, '{"width": 0.5, "height": 0.4, "length": 0.6, "volume": 0.12}', 15),
((SELECT warehouse_id FROM warehouses WHERE warehouse_code = 'WH-EAST-01'), 'SKU-VAL-002', 'High-Pressure Valve Set', 450, 45.50, 2.10, '{"width": 0.2, "height": 0.2, "length": 0.3, "volume": 0.012}', 50),
((SELECT warehouse_id FROM warehouses WHERE warehouse_code = 'WH-WEST-02'), 'SKU-APP-001', 'Industrial Air Pump', 85, 299.99, 14.50, '{"width": 0.5, "height": 0.4, "length": 0.6, "volume": 0.12}', 15),
((SELECT warehouse_id FROM warehouses WHERE warehouse_code = 'WH-WEST-02'), 'SKU-GEN-003', 'Heavy Duty Generator', 15, 1250.00, 185.00, '{"width": 1.2, "height": 1.0, "length": 1.5, "volume": 1.80}', 5);

INSERT INTO shipments (origin_warehouse_id, destination_warehouse_id, carrier_name, tracking_number, shipment_status, shipment_cost, estimated_delivery, actual_delivery)
VALUES
(
    (SELECT warehouse_id FROM warehouses WHERE warehouse_code = 'WH-EAST-01'),
    (SELECT warehouse_id FROM warehouses WHERE warehouse_code = 'WH-WEST-02'),
    'FastFreight Corp',
    'TRK-98237198-US',
    'DELIVERED',
    1450.00,
    CURRENT_TIMESTAMP - INTERVAL '2 DAYS',
    CURRENT_TIMESTAMP - INTERVAL '2 DAYS' - INTERVAL '4 HOURS'
),
(
    (SELECT warehouse_id FROM warehouses WHERE warehouse_code = 'WH-WEST-02'),
    (SELECT warehouse_id FROM warehouses WHERE warehouse_code = 'WH-EAST-01'),
    'SwiftCargo Inc',
    'TRK-10928301-US',
    'IN_TRANSIT',
    890.50,
    CURRENT_TIMESTAMP + INTERVAL '3 DAYS',
    NULL
);

INSERT INTO shipment_logs (shipment_id, status_update, notes, updated_by)
VALUES
(
    (SELECT shipment_id FROM shipments WHERE tracking_number = 'TRK-98237198-US'),
    'PICKED_UP',
    'Cargo collected from origin terminal. All packages secured.',
    (SELECT user_id FROM users_registry WHERE username = 'operator_jim')
),
(
    (SELECT shipment_id FROM shipments WHERE tracking_number = 'TRK-98237198-US'),
    'DELIVERED',
    'Delivered at receiving dock. Received by warehouse floor lead.',
    (SELECT user_id FROM users_registry WHERE username = 'warehouse_mgr_2')
),
(
    (SELECT shipment_id FROM shipments WHERE tracking_number = 'TRK-10928301-US'),
    'PICKED_UP',
    'Shipment route initialized.',
    (SELECT user_id FROM users_registry WHERE username = 'operator_jim')
);

GRANT USAGE ON SCHEMA public TO logistics_admin;
GRANT USAGE ON SCHEMA public TO logistics_viewer;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO logistics_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO logistics_viewer;

GRANT SELECT, UPDATE, USAGE ON ALL SEQUENCES IN SCHEMA public TO logistics_admin;
GRANT SELECT, USAGE ON ALL SEQUENCES IN SCHEMA public TO logistics_viewer;