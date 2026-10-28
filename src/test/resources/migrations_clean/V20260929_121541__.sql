DROP TABLE IF EXISTS supplier_evaluations;
DROP TABLE IF EXISTS warehouse_transfers;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS supply_admin;
DROP USER IF EXISTS supply_analyst;

CREATE USER supply_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER supply_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_performed VARCHAR(50) NOT NULL,
    performed_by VARCHAR(100) DEFAULT CURRENT_USER,
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_state TEXT,
    new_state TEXT,
    reconciliation_status VARCHAR(50) DEFAULT 'PENDING'
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_code VARCHAR(50) UNIQUE NOT NULL,
    warehouse_name VARCHAR(150) NOT NULL,
    regional_zone VARCHAR(100) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    max_capacity_cubic_meters NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_capacity CHECK (max_capacity_cubic_meters > 0.00)
);

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    supplier_name VARCHAR(200) NOT NULL,
    contact_email VARCHAR(150) NOT NULL,
    performance_rating NUMERIC(3, 2) DEFAULT 5.00,
    is_preferred BOOLEAN DEFAULT FALSE,
    contract_details TEXT,
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_rating CHECK (performance_rating >= 0.00 AND performance_rating <= 5.00)
);

CREATE TABLE categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    risk_level VARCHAR(50) DEFAULT 'LOW',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    product_sku VARCHAR(100) UNIQUE NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    category_id INT REFERENCES categories(category_id) ON DELETE CASCADE,
    supplier_id INT REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    unit_price NUMERIC(10, 2) NOT NULL,
    weight_kg NUMERIC(8, 2) NOT NULL,
    dimensions_cubic_meters NUMERIC(8, 4) NOT NULL,
    hazard_class VARCHAR(50) DEFAULT 'NONE',
    is_discontinued BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_unit_price CHECK (unit_price >= 0.00),
    CONSTRAINT chk_weight CHECK (weight_kg > 0.00)
);

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    warehouse_id INT REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity_on_hand INT NOT NULL DEFAULT 0,
    quantity_reserved INT NOT NULL DEFAULT 0,
    reorder_threshold INT NOT NULL DEFAULT 10,
    last_stocktake TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_qty_on_hand CHECK (quantity_on_hand >= 0),
    CONSTRAINT chk_qty_reserved CHECK (quantity_reserved >= 0),
    CONSTRAINT chk_reserved_limit CHECK (quantity_reserved <= quantity_on_hand)
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    order_reference VARCHAR(100) UNIQUE NOT NULL,
    warehouse_id INT REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    order_status VARCHAR(50) DEFAULT 'DRAFT',
    total_amount NUMERIC(12, 2) DEFAULT 0.00,
    tax_rate NUMERIC(4, 2) DEFAULT 0.19,
    discount_rate NUMERIC(4, 2) DEFAULT 0.00,
    shipping_cost NUMERIC(10, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity INT NOT NULL,
    unit_price_at_order NUMERIC(10, 2) NOT NULL,
    line_total_amount NUMERIC(12, 2) NOT NULL,
    CONSTRAINT chk_quantity CHECK (quantity > 0)
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT REFERENCES orders(order_id) ON DELETE CASCADE,
    carrier_name VARCHAR(150) NOT NULL,
    tracking_number VARCHAR(150),
    shipment_status VARCHAR(50) DEFAULT 'PREPARING',
    dispatched_at TIMESTAMP,
    delivered_at TIMESTAMP
);

CREATE TABLE supplier_evaluations (
    evaluation_id BIGSERIAL PRIMARY KEY,
    supplier_id INT REFERENCES suppliers(supplier_id) ON DELETE CASCADE,
    evaluation_date DATE NOT NULL,
    delivery_score NUMERIC(5, 2) NOT NULL,
    quality_score NUMERIC(5, 2) NOT NULL,
    pricing_score NUMERIC(5, 2) NOT NULL,
    overall_performance_index NUMERIC(5, 2) NOT NULL,
    remarks TEXT
);

CREATE TABLE warehouse_transfers (
    transfer_id BIGSERIAL PRIMARY KEY,
    source_warehouse_id INT REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    destination_warehouse_id INT REFERENCES warehouses(warehouse_id) ON DELETE CASCADE,
    product_id BIGINT REFERENCES products(product_id) ON DELETE CASCADE,
    quantity_to_transfer INT NOT NULL,
    transfer_status VARCHAR(50) DEFAULT 'INITIATED',
    initiated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_transfer_qty CHECK (quantity_to_transfer > 0),
    CONSTRAINT chk_different_warehouses CHECK (source_warehouse_id <> destination_warehouse_id)
);

INSERT INTO categories (category_name, description, risk_level) VALUES
('Electronics', 'Consumer electronics and devices', 'MEDIUM'),
('Industrial Machinery', 'Heavy industrial and factory machinery', 'HIGH'),
('Office Supplies', 'General office stationery and paper products', 'LOW'),
('Chemicals', 'Industrial grade chemical supplies', 'HIGH'),
('Apparel', 'Protective gear and work uniforms', 'LOW');

INSERT INTO warehouses (warehouse_code, warehouse_name, regional_zone, max_capacity_cubic_meters) VALUES
('WH-EU-01', 'Frankfurt Logistics Hub', 'EUROPE-WEST', (100 * 50 * 12)),
('WH-US-01', 'Chicago Distribution Center', 'USA-MIDWEST', (150 * 80 * 15)),
('WH-AS-01', 'Singapore Port Warehouse', 'ASIA-EAST', (80 * 40 * 10)),
('WH-US-02', 'Austin Terminal', 'USA-SOUTH', (120 * 60 * 14));

INSERT INTO suppliers (supplier_name, contact_email, performance_rating, is_preferred, contract_details) VALUES
('Global Tech Corp', 'contact@globaltech.com', 4.85, TRUE, 'SLA compliance agreed at ninety-eight percent for twenty-four months duration'),
('Apex Machinery Ltd', 'info@apexmachinery.co.uk', 4.12, FALSE, 'SLA compliance agreed at ninety-two percent for twelve months duration'),
('EcoOffice Group', 'sales@ecooffice.org', 4.90, TRUE, 'SLA compliance agreed at ninety-nine percent for thirty-six months duration'),
('ChemSolutions Inc', 'safety@chemsolutions.io', 3.75, FALSE, 'SLA compliance agreed at eighty-five percent for twelve months duration');

INSERT INTO products (product_sku, product_name, category_id, supplier_id, unit_price, weight_kg, dimensions_cubic_meters, hazard_class)
SELECT 'SKU-ELEC-001', 'Enterprise Server Rack v4', c.category_id, s.supplier_id, 2450.00, 85.50, 2.1000, 'NONE'
FROM categories c, suppliers s WHERE c.category_name = 'Electronics' AND s.supplier_name = 'Global Tech Corp';

INSERT INTO products (product_sku, product_name, category_id, supplier_id, unit_price, weight_kg, dimensions_cubic_meters, hazard_class)
SELECT 'SKU-MACH-002', 'Hydraulic Press HP-500', c.category_id, s.supplier_id, 12500.00, 450.00, 5.8000, 'NONE'
FROM categories c, suppliers s WHERE c.category_name = 'Industrial Machinery' AND s.supplier_name = 'Apex Machinery Ltd';

INSERT INTO products (product_sku, product_name, category_id, supplier_id, unit_price, weight_kg, dimensions_cubic_meters, hazard_class)
SELECT 'SKU-CHEM-003', 'Isopropanol Solvent 99%', c.category_id, s.supplier_id, 45.00, 18.00, 0.0500, 'FLAMMABLE_LIQUID'
FROM categories c, suppliers s WHERE c.category_name = 'Chemicals' AND s.supplier_name = 'ChemSolutions Inc';

INSERT INTO products (product_sku, product_name, category_id, supplier_id, unit_price, weight_kg, dimensions_cubic_meters, hazard_class)
SELECT 'SKU-OFFI-004', 'Recycled A4 Paper Box x5', c.category_id, s.supplier_id, 12.50, 12.50, 0.0350, 'NONE'
FROM categories c, suppliers s WHERE c.category_name = 'Office Supplies' AND s.supplier_name = 'EcoOffice Group';

INSERT INTO inventory (warehouse_id, product_id, quantity_on_hand, quantity_reserved, reorder_threshold)
SELECT 
    w.warehouse_id, 
    p.product_id, 
    (ABS(MOD(CAST(p.product_id * w.warehouse_id * 17 AS INT), 500)) + 50) AS quantity_on_hand,
    (ABS(MOD(CAST(p.product_id * w.warehouse_id * 3 AS INT), 20))) AS quantity_reserved,
    (ABS(MOD(CAST(p.product_id * w.warehouse_id * 7 AS INT), 30)) + 15) AS reorder_threshold
FROM warehouses w
CROSS JOIN products p;

UPDATE products
SET unit_price = unit_price * (
    CASE 
        WHEN hazard_class = 'FLAMMABLE_LIQUID' THEN 1.15
        WHEN hazard_class = 'TOXIC' THEN 1.25
        ELSE 1.00
    END
) * (
    CASE 
        WHEN weight_kg > 100.00 THEN 1.10
        ELSE 1.05
    END
)
WHERE is_discontinued = FALSE;

INSERT INTO orders (order_reference, warehouse_id, order_status, shipping_cost)
SELECT 'ORD-2023-0001', warehouse_id, 'PROCESSING', 150.00
FROM warehouses
WHERE warehouse_code = 'WH-EU-01';

INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_order, line_total_amount)
SELECT 
    o.order_id, 
    p.product_id, 
    10 AS quantity, 
    p.unit_price, 
    (10 * p.unit_price) AS line_total_amount
FROM orders o
CROSS JOIN products p
WHERE o.order_reference = 'ORD-2023-0001' AND p.product_sku = 'SKU-ELEC-001';

INSERT INTO order_items (order_id, product_id, quantity, unit_price_at_order, line_total_amount)
SELECT 
    o.order_id, 
    p.product_id, 
    2 AS quantity, 
    p.unit_price, 
    (2 * p.unit_price) AS line_total_amount
FROM orders o
CROSS JOIN products p
WHERE o.order_reference = 'ORD-2023-0001' AND p.product_sku = 'SKU-OFFI-004';

UPDATE orders o
SET total_amount = (
    SELECT COALESCE(SUM(oi.line_total_amount), 0.00) 
    FROM order_items oi 
    WHERE oi.order_id = o.order_id
) * (1.00 + o.tax_rate) * (1.00 - o.discount_rate) + o.shipping_cost
WHERE o.order_reference = 'ORD-2023-0001';

INSERT INTO audit_logs (table_name, action_performed, old_state, new_state, reconciliation_status)
VALUES (
    'orders',
    'UPDATE_TOTAL_AMOUNT',
    'order_reference: ORD-2023-0001, old_total: 0.00',
    'order_reference: ORD-2023-0001, updated total successfully calculated and adjusted with regional taxes',
    'COMPLETED'
);

INSERT INTO supplier_evaluations (supplier_id, evaluation_date, delivery_score, quality_score, pricing_score, overall_performance_index, remarks)
SELECT 
    supplier_id, 
    CURRENT_DATE - 5,
    95.00,
    92.50,
    88.00,
    ((95.00 * 0.40) + (92.50 * 0.40) + (88.00 * 0.20)),
    'Excellent performance demonstrated over past quarter operations.'
FROM suppliers
WHERE supplier_name = 'Global Tech Corp';

INSERT INTO warehouse_transfers (source_warehouse_id, destination_warehouse_id, product_id, quantity_to_transfer, transfer_status)
SELECT 
    w1.warehouse_id,
    w2.warehouse_id,
    p.product_id,
    25,
    'APPROVED'
FROM warehouses w1
CROSS JOIN warehouses w2
CROSS JOIN products p
WHERE w1.warehouse_code = 'WH-EU-01' 
  AND w2.warehouse_code = 'WH-US-01' 
  AND p.product_sku = 'SKU-CHEM-003';

UPDATE inventory i
SET quantity_on_hand = quantity_on_hand + 100
FROM products p
WHERE i.product_id = p.product_id
  AND i.quantity_on_hand <= i.reorder_threshold
  AND p.is_discontinued = FALSE
  AND p.hazard_class != 'HIGHLY_TOXIC';

UPDATE products
SET unit_price = ROUND(
    (unit_price * 1.05) + 
    (weight_kg * 0.12) + 
    (dimensions_cubic_meters * 15.50) - 
    (CASE WHEN category_id IN (SELECT category_id FROM categories WHERE risk_level = 'HIGH') THEN 5.00 ELSE 0.00 END), 
    2
)
WHERE is_discontinued = FALSE;

REVOKE ALL ON SCHEMA public FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO supply_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouses TO supply_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON suppliers TO supply_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON categories TO supply_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO supply_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory TO supply_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO supply_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO supply_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipments TO supply_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON supplier_evaluations TO supply_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON warehouse_transfers TO supply_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO supply_admin;

GRANT USAGE, SELECT ON SEQUENCE warehouses_warehouse_id_seq TO supply_admin;
GRANT USAGE, SELECT ON SEQUENCE suppliers_supplier_id_seq TO supply_admin;
GRANT USAGE, SELECT ON SEQUENCE categories_category_id_seq TO supply_admin;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO supply_admin;
GRANT USAGE, SELECT ON SEQUENCE inventory_inventory_id_seq TO supply_admin;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO supply_admin;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO supply_admin;
GRANT USAGE, SELECT ON SEQUENCE shipments_shipment_id_seq TO supply_admin;
GRANT USAGE, SELECT ON SEQUENCE supplier_evaluations_evaluation_id_seq TO supply_admin;
GRANT USAGE, SELECT ON SEQUENCE warehouse_transfers_transfer_id_seq TO supply_admin;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO supply_admin;

GRANT USAGE ON SCHEMA public TO supply_analyst;
GRANT SELECT ON warehouses TO supply_analyst;
GRANT SELECT ON suppliers TO supply_analyst;
GRANT SELECT ON categories TO supply_analyst;
GRANT SELECT ON products TO supply_analyst;
GRANT SELECT ON inventory TO supply_analyst;
GRANT SELECT ON supplier_evaluations TO supply_analyst;
GRANT SELECT ON warehouse_transfers TO supply_analyst;