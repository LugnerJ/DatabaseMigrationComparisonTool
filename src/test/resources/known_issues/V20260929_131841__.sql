DROP VIEW IF EXISTS view_warehouse_efficiency;
DROP VIEW IF EXISTS view_product_profitability;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS regions;
DROP TABLE IF EXISTS audit_logs;

CREATE FUNCTION public.clean_up_roles() RETURNS void AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'logistics_admin') THEN
        REVOKE ALL PRIVILEGES ON SCHEMA public FROM logistics_admin;
        DROP USER logistics_admin;
    END IF;
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'logistics_analyst') THEN
        REVOKE ALL PRIVILEGES ON SCHEMA public FROM logistics_analyst;
        DROP USER logistics_analyst;
    END IF;
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'logistics_app') THEN
        REVOKE ALL PRIVILEGES ON SCHEMA public FROM logistics_app;
        DROP USER logistics_app;
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT public.clean_up_roles();
DROP FUNCTION public.clean_up_roles();

CREATE USER logistics_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER logistics_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER logistics_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE regions (
    region_id BIGSERIAL PRIMARY KEY,
    region_name VARCHAR(150) NOT NULL UNIQUE,
    region_code VARCHAR(10) NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    region_id BIGINT,
    warehouse_name VARCHAR(255) NOT NULL,
    capacity_cubic_meters NUMERIC(12, 2) DEFAULT 10000.00,
    operational_cost_per_month NUMERIC(12, 2) DEFAULT 5000.00,
    is_refrigerated BOOLEAN DEFAULT FALSE,
    address_details JSONB,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE suppliers (
    supplier_id BIGSERIAL PRIMARY KEY,
    supplier_name VARCHAR(255) NOT NULL,
    contract_start_date DATE NOT NULL,
    contract_end_date DATE,
    rating NUMERIC(3, 2) DEFAULT 5.00,
    supplier_status VARCHAR(50) DEFAULT 'ACTIVE',
    contact_email VARCHAR(255),
    performance_index NUMERIC(5, 2) DEFAULT 100.00
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) UNIQUE NOT NULL,
    base_cost NUMERIC(12, 2) NOT NULL,
    retail_price NUMERIC(12, 2) NOT NULL,
    weight_kg NUMERIC(8, 2) DEFAULT 1.00,
    dimensions_multiplier NUMERIC(8, 2) DEFAULT 1.00,
    is_perishable BOOLEAN DEFAULT FALSE,
    hazard_class VARCHAR(50) DEFAULT 'NONE'
);

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    warehouse_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity_on_hand INT DEFAULT 0,
    quantity_reserved INT DEFAULT 0,
    reorder_threshold INT DEFAULT 50,
    last_stocktake_date TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    supplier_id BIGINT NOT NULL,
    destination_warehouse_id BIGINT NOT NULL,
    shipment_status VARCHAR(50) DEFAULT 'PENDING',
    dispatch_date TIMESTAMP WITHOUT TIME ZONE,
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    shipping_cost NUMERIC(12, 2) DEFAULT 0.00
);

CREATE TABLE shipment_items (
    shipment_item_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    quantity_ordered INT NOT NULL,
    quantity_received INT DEFAULT 0,
    negotiated_unit_cost NUMERIC(12, 2) NOT NULL
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    db_user VARCHAR(100) DEFAULT CURRENT_USER,
    action_type VARCHAR(50) NOT NULL,
    affected_table VARCHAR(100) NOT NULL,
    old_state JSONB,
    new_state JSONB,
    severity_level VARCHAR(20) DEFAULT 'INFO'
);

ALTER TABLE warehouses ADD CONSTRAINT fk_warehouses_regions FOREIGN KEY (region_id) REFERENCES regions (region_id) ON DELETE CASCADE;
ALTER TABLE inventory ADD CONSTRAINT fk_inventory_warehouses FOREIGN KEY (warehouse_id) REFERENCES warehouses (warehouse_id) ON DELETE CASCADE;
ALTER TABLE inventory ADD CONSTRAINT fk_inventory_products FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE;
ALTER TABLE shipments ADD CONSTRAINT fk_shipments_suppliers FOREIGN KEY (supplier_id) REFERENCES suppliers (supplier_id) ON DELETE CASCADE;
ALTER TABLE shipments ADD CONSTRAINT fk_shipments_warehouses FOREIGN KEY (destination_warehouse_id) REFERENCES warehouses (warehouse_id) ON DELETE CASCADE;
ALTER TABLE shipment_items ADD CONSTRAINT fk_shipment_items_shipments FOREIGN KEY (shipment_id) REFERENCES shipments (shipment_id) ON DELETE CASCADE;
ALTER TABLE shipment_items ADD CONSTRAINT fk_shipment_items_products FOREIGN KEY (product_id) REFERENCES products (product_id) ON DELETE CASCADE;

CREATE VIEW view_warehouse_efficiency AS
SELECT
    w.warehouse_id,
    w.warehouse_name,
    r.region_name,
    w.capacity_cubic_meters,
    COALESCE(SUM(i.quantity_on_hand * p.weight_kg * p.dimensions_multiplier), 0) AS estimated_used_volume,
    CASE
        WHEN w.capacity_cubic_meters = 0 THEN 0.00
        ELSE ROUND((COALESCE(SUM(i.quantity_on_hand * p.weight_kg * p.dimensions_multiplier), 0) / w.capacity_cubic_meters) * 100, 4)
    END AS utilization_percentage,
    COALESCE(SUM(i.quantity_on_hand * p.retail_price), 0) AS total_inventory_value,
    COALESCE(SUM(i.quantity_on_hand * (p.retail_price - p.base_cost)), 0) AS potential_profit,
    CASE
        WHEN COALESCE(SUM(i.quantity_on_hand * p.weight_kg * p.dimensions_multiplier), 0) > w.capacity_cubic_meters THEN 'OVERCAPACITY_CRITICAL'
        WHEN COALESCE(SUM(i.quantity_on_hand * p.weight_kg * p.dimensions_multiplier), 0) > (w.capacity_cubic_meters * 0.9) THEN 'WARNING_HIGH_LOAD'
        WHEN COALESCE(SUM(i.quantity_on_hand * p.weight_kg * p.dimensions_multiplier), 0) < (w.capacity_cubic_meters * 0.1) THEN 'UNDERUTILIZED'
        ELSE 'OPTIMAL'
    END AS utilization_status,
    ROUND(
        CAST(
            (w.operational_cost_per_month * 1.15) +
            (COALESCE(SUM(i.quantity_on_hand), 0) * 0.45) *
            (CASE WHEN w.is_refrigerated THEN 1.45 ELSE 1.00 END)
            AS NUMERIC
        ), 2
    ) AS adjusted_monthly_cost,
    DENSE_RANK() OVER (PARTITION BY r.region_id ORDER BY COALESCE(SUM(i.quantity_on_hand * p.retail_price), 0) DESC) AS regional_value_rank
FROM warehouses w
INNER JOIN regions r ON w.region_id = r.region_id
LEFT JOIN inventory i ON w.warehouse_id = i.warehouse_id
LEFT JOIN products p ON i.product_id = p.product_id
GROUP BY w.warehouse_id, w.warehouse_name, r.region_id, r.region_name, w.capacity_cubic_meters, w.operational_cost_per_month, w.is_refrigerated;

CREATE VIEW view_product_profitability AS
SELECT
    p.product_id,
    p.product_name,
    p.sku,
    p.base_cost,
    p.retail_price,
    (p.retail_price - p.base_cost) AS absolute_markup,
    CASE
        WHEN p.base_cost = 0 THEN 0.00
        ELSE ROUND(((p.retail_price - p.base_cost) / p.base_cost) * 100, 2)
    END AS markup_percentage,
    CASE
        WHEN p.is_perishable THEN 'PERISHABLE_HIGH_RISK'
        ELSE 'STABLE'
    END AS risk_profile,
    COALESCE(
        (
            SELECT SUM(si.quantity_ordered)
            FROM shipment_items si
            INNER JOIN shipments s ON si.shipment_id = s.shipment_id
            WHERE si.product_id = p.product_id AND s.shipment_status = 'DELIVERED'
        ), 0
    ) AS total_units_received,
    COALESCE(
        (
            SELECT SUM(si.quantity_ordered * si.negotiated_unit_cost)
            FROM shipment_items si
            INNER JOIN shipments s ON si.shipment_id = s.shipment_id
            WHERE si.product_id = p.product_id AND s.shipment_status = 'DELIVERED'
        ), 0.00
    ) AS total_procurement_spend,
    ROUND(
        CAST(
            (p.retail_price * 0.85) - (p.base_cost * 1.05) -
            (CASE
                WHEN p.hazard_class = 'HAZMAT_1' THEN 15.50
                WHEN p.hazard_class = 'HAZMAT_2' THEN 35.00
                ELSE 0.00
             END) -
            (p.weight_kg * 0.12)
            AS NUMERIC
        ), 2
    ) AS net_estimated_unit_profit
FROM products p;

INSERT INTO regions (region_name, region_code, active) VALUES
('North America Eastern Division', 'NA-EAST', TRUE),
('Europe Central Logistics Hub', 'EU-CENTRAL', TRUE),
('Asia Pacific Maritime Corridor', 'APAC-MAR', TRUE),
('South America Southern Cone', 'SA-SOUTH', FALSE);

INSERT INTO warehouses (region_id, warehouse_name, capacity_cubic_meters, operational_cost_per_month, is_refrigerated, address_details) VALUES
(1, 'New Jersey Port Terminal A', 150000.00, 12000.00, FALSE, '{"city": "Elizabeth", "state": "NJ", "zip": "07201"}'::jsonb),
(1, 'Boston Cold Chain Facility', 45000.00, 9500.00, TRUE, '{"city": "Boston", "state": "MA", "zip": "02108"}'::jsonb),
(2, 'Frankfurt Airport Distribution', 250000.00, 24000.00, FALSE, '{"city": "Frankfurt", "country": "Germany", "postal": "60549"}'::jsonb),
(3, 'Singapore Tuas Mega Depot', 500000.00, 45000.00, TRUE, '{"city": "Singapore", "sector": "Tuas", "postal": "637312"}'::jsonb);

INSERT INTO suppliers (supplier_name, contract_start_date, contract_end_date, rating, supplier_status, contact_email, performance_index) VALUES
('Global Tech Components Inc.', '2021-01-15', '2026-12-31', 4.85, 'ACTIVE', 'contracts@globaltech.com', 98.50),
('EuroFoods Logistics Group', '2020-06-01', '2025-05-31', 4.20, 'ACTIVE', 'support@eurofoods.eu', 89.10),
('Pacific Freight and Spares Ltd.', '2022-09-10', NULL, 3.90, 'ACTIVE', 'info@pacfreight.co.sg', 75.40),
('Apex Heavy Industries', '2018-03-22', '2023-03-22', 4.50, 'SUSPENDED', 'legal@apexheavy.com', 91.00);

INSERT INTO products (product_name, sku, base_cost, retail_price, weight_kg, dimensions_multiplier, is_perishable, hazard_class) VALUES
('Industrial Controller Unit X1', 'ICU-X1-9920', 120.50, 350.00, 2.50, 1.20, FALSE, 'NONE'),
('Premium Frozen Salmon Fillets 10kg', 'SALM-FRZ-10K', 45.00, 95.00, 10.00, 2.50, TRUE, 'NONE'),
('Lithium Ion Battery Pack 100Ah', 'LI-ION-100AH', 220.00, 599.99, 15.80, 1.80, FALSE, 'HAZMAT_1'),
('High Precision Laser Sensor', 'LAS-SEN-884', 85.00, 245.00, 0.45, 0.50, FALSE, 'NONE'),
('Refined Chemical Solvent Type B', 'CHEM-SOLV-B', 310.00, 750.00, 200.00, 5.00, FALSE, 'HAZMAT_2');

INSERT INTO inventory (warehouse_id, product_id, quantity_on_hand, quantity_reserved, reorder_threshold, last_stocktake_date) VALUES
(1, 1, 450, 50, 100, CURRENT_TIMESTAMP - INTERVAL '5 days'),
(1, 3, 120, 25, 30, CURRENT_TIMESTAMP - INTERVAL '2 days'),
(2, 2, 850, 150, 200, CURRENT_TIMESTAMP - INTERVAL '1 days'),
(3, 4, 3000, 450, 500, CURRENT_TIMESTAMP - INTERVAL '12 days'),
(3, 5, 45, 10, 15, CURRENT_TIMESTAMP - INTERVAL '6 days'),
(4, 2, 1200, 300, 400, CURRENT_TIMESTAMP - INTERVAL '3 days');

INSERT INTO shipments (supplier_id, destination_warehouse_id, shipment_status, dispatch_date, estimated_delivery, actual_delivery, shipping_cost) VALUES
(1, 1, 'DELIVERED', CURRENT_TIMESTAMP - INTERVAL '20 days', CURRENT_TIMESTAMP - INTERVAL '15 days', CURRENT_TIMESTAMP - INTERVAL '14 days', 1250.00),
(2, 2, 'DELIVERED', CURRENT_TIMESTAMP - INTERVAL '10 days', CURRENT_TIMESTAMP - INTERVAL '5 days', CURRENT_TIMESTAMP - INTERVAL '5 days', 850.00),
(3, 4, 'IN_TRANSIT', CURRENT_TIMESTAMP - INTERVAL '3 days', CURRENT_TIMESTAMP + INTERVAL '4 days', NULL, 3400.00),
(1, 3, 'PENDING', NULL, NULL, NULL, 0.00);

INSERT INTO shipment_items (shipment_id, product_id, quantity_ordered, quantity_received, negotiated_unit_cost) VALUES
(1, 1, 200, 200, 115.00),
(1, 4, 500, 500, 80.00),
(2, 2, 1000, 1000, 42.50),
(3, 3, 150, 0, 215.00),
(3, 5, 20, 0, 300.00);

GRANT USAGE ON SCHEMA public TO logistics_admin;
GRANT USAGE ON SCHEMA public TO logistics_analyst;
GRANT USAGE ON SCHEMA public TO logistics_app;

GRANT ALL PRIVILEGES ON TABLE regions, warehouses, suppliers, products, inventory, shipments, shipment_items, audit_logs TO logistics_admin;
GRANT ALL PRIVILEGES ON TABLE view_warehouse_efficiency, view_product_profitability TO logistics_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO logistics_admin;

GRANT SELECT ON TABLE regions, warehouses, suppliers, products, inventory, shipments, shipment_items TO logistics_analyst;
GRANT SELECT ON TABLE view_warehouse_efficiency, view_product_profitability TO logistics_analyst;

GRANT SELECT, INSERT, UPDATE ON TABLE inventory, shipments, shipment_items, audit_logs TO logistics_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO logistics_app;