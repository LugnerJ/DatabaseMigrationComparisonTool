DROP VIEW IF EXISTS order_analytics_dashboard;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory_ledger;
DROP TABLE IF EXISTS product_catalog;
DROP TABLE IF EXISTS warehouse_hubs;
DROP TABLE IF EXISTS geographic_regions;
DROP TABLE IF EXISTS customer_profiles;
DROP TABLE IF EXISTS system_audit_trail;

DROP ROLE IF EXISTS migration_analyst_user;
DROP ROLE IF EXISTS migration_reporting_user;

CREATE ROLE migration_analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_reporting_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_audit_trail (
    audit_id UUID PRIMARY KEY,
    event_timestamp TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    severity_level VARCHAR(50) NOT NULL,
    event_source VARCHAR(255) NOT NULL,
    execution_duration_ms NUMERIC(10, 2) NOT NULL DEFAULT 0.00,
    message_payload TEXT NOT NULL,
    system_load_factor NUMERIC(5, 4) DEFAULT (RANDOM() * 0.99),
    CONSTRAINT chk_severity_level CHECK (severity_level IN ('DEBUG', 'INFO', 'WARN', 'ERROR', 'FATAL')),
    CONSTRAINT chk_positive_duration CHECK (execution_duration_ms >= 0.0)
);

CREATE TABLE geographic_regions (
    region_id UUID PRIMARY KEY,
    region_code VARCHAR(10) NOT NULL UNIQUE,
    region_name VARCHAR(100) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    tax_rate NUMERIC(5, 4) NOT NULL DEFAULT 0.0000,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    regional_multiplier NUMERIC(4, 2) DEFAULT (1.00 + (RANDOM() * 0.50)),
    CONSTRAINT chk_tax_rate CHECK (tax_rate >= 0.0000 AND tax_rate <= 1.0000)
);

CREATE TABLE customer_profiles (
    customer_id UUID PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    loyalty_tier VARCHAR(20) NOT NULL DEFAULT 'BRONZE',
    total_spent NUMERIC(15, 4) NOT NULL DEFAULT 0.0000,
    account_created TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_flagged BOOLEAN NOT NULL DEFAULT FALSE,
    calculated_risk_score NUMERIC(5, 4) DEFAULT (0.10 + (RANDOM() * 0.80)),
    CONSTRAINT chk_loyalty_tier CHECK (loyalty_tier IN ('BRONZE', 'SILVER', 'GOLD', 'PLATINUM')),
    CONSTRAINT chk_risk_score CHECK (calculated_risk_score BETWEEN 0.0000 AND 1.0000)
);

CREATE TABLE warehouse_hubs (
    warehouse_id UUID PRIMARY KEY,
    region_id UUID NOT NULL REFERENCES geographic_regions(region_id),
    warehouse_name VARCHAR(150) NOT NULL,
    max_capacity_tonnes NUMERIC(12, 3) NOT NULL,
    current_utilisation_ratio NUMERIC(5, 4) NOT NULL DEFAULT 0.0000,
    safety_status_passed BOOLEAN NOT NULL DEFAULT TRUE,
    established_date DATE DEFAULT CURRENT_DATE,
    CONSTRAINT chk_capacity CHECK (max_capacity_tonnes > 0.0),
    CONSTRAINT chk_utilisation CHECK (current_utilisation_ratio BETWEEN 0.0000 AND 1.0000)
);

CREATE TABLE product_catalog (
    product_id UUID PRIMARY KEY,
    sku_code VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(150) NOT NULL,
    unit_price NUMERIC(12, 4) NOT NULL,
    wholesale_cost NUMERIC(12, 4) NOT NULL,
    margin_value NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    release_date TIME WITH TIME ZONE DEFAULT CURRENT_TIME,
    CONSTRAINT chk_pricing CHECK (unit_price >= wholesale_cost),
    CONSTRAINT chk_positive_cost CHECK (wholesale_cost > 0.0000)
);

CREATE TABLE inventory_ledger (
    inventory_id UUID PRIMARY KEY,
    warehouse_id UUID NOT NULL REFERENCES warehouse_hubs(warehouse_id),
    product_id UUID NOT NULL REFERENCES product_catalog(product_id),
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    reorder_threshold INTEGER NOT NULL DEFAULT 10,
    last_audited_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_stock_levels CHECK (quantity_on_hand >= quantity_reserved),
    CONSTRAINT chk_non_negative_stock CHECK (quantity_on_hand >= 0 AND quantity_reserved >= 0)
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY,
    customer_id UUID NOT NULL REFERENCES customer_profiles(customer_id),
    region_id UUID NOT NULL REFERENCES geographic_regions(region_id),
    order_status VARCHAR(50) NOT NULL DEFAULT 'PENDING',
    order_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    shipping_cost NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    tax_amount NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    grand_total NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    CONSTRAINT chk_order_status CHECK (order_status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED'))
);

CREATE TABLE order_items (
    item_id UUID PRIMARY KEY,
    order_id UUID NOT NULL REFERENCES orders(order_id) ON DELETE CASCADE,
    product_id UUID NOT NULL REFERENCES product_catalog(product_id),
    quantity INTEGER NOT NULL,
    unit_price_at_sale NUMERIC(12, 4) NOT NULL,
    discount_applied NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    line_total NUMERIC(12, 4) NOT NULL DEFAULT 0.0000,
    CONSTRAINT chk_positive_qty CHECK (quantity > 0),
    CONSTRAINT chk_non_negative_discount CHECK (discount_applied >= 0.0000)
);

CREATE VIEW order_analytics_dashboard AS
SELECT
    o.order_id,
    c.first_name || ' ' || c.last_name AS customer_full_name,
    c.email_address,
    r.region_name,
    o.order_status,
    o.order_date,
    o.grand_total,
    (SELECT SUM(oi.quantity) FROM order_items oi WHERE oi.order_id = o.order_id) AS total_items_ordered,
    (SELECT SUM(oi.line_total) FROM order_items oi WHERE oi.order_id = o.order_id) AS items_subtotal,
    CASE
        WHEN o.grand_total > 1000.0000 THEN 'HIGH VALUE'
        WHEN o.grand_total BETWEEN 250.0000 AND 1000.0000 THEN 'MEDIUM VALUE'
        ELSE 'LOW VALUE'
    END AS value_tier,
    (o.grand_total * r.tax_rate) AS simulated_sales_tax_component
FROM orders o
JOIN customer_profiles c ON o.customer_id = c.customer_id
JOIN geographic_regions r ON o.region_id = r.region_id;

GRANT USAGE ON SCHEMA public TO migration_analyst_user;
GRANT USAGE ON SCHEMA public TO migration_reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE 
    system_audit_trail, 
    geographic_regions, 
    customer_profiles, 
    warehouse_hubs, 
    product_catalog, 
    inventory_ledger, 
    orders, 
    order_items 
TO migration_analyst_user;

GRANT SELECT ON TABLE 
    order_analytics_dashboard, 
    product_catalog, 
    warehouse_hubs, 
    geographic_regions 
TO migration_reporting_user;

INSERT INTO system_audit_trail (audit_id, severity_level, event_source, execution_duration_ms, message_payload)
VALUES (
    'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d',
    'INFO',
    'DATABASE_MIGRATION_ENGINE',
    142.85,
    'Database schema initialized and system roles associated successfully. Starting operational state verification.'
);

INSERT INTO geographic_regions (region_id, region_code, region_name, tax_rate)
VALUES 
('d9b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6e', 'EU-WEST', 'Western Europe Union', 0.2000),
('d9b2c3d4-e5f6-7a8b-9c0d-2e2f3a4b5c6f', 'US-EAST', 'United States East Coast', 0.0850),
('d9b2c3d4-e5f6-7a8b-9c0d-3e2f3a4b5c7a', 'APAC-S', 'Asia-Pacific South Regional', 0.1200);

INSERT INTO customer_profiles (customer_id, first_name, last_name, email_address, loyalty_tier, total_spent)
VALUES 
('f47ac10b-58cc-4372-a567-0e02b2c3d47f', 'Alexander', 'Hamilton', 'alexander.hamilton@treasury.gov', 'PLATINUM', 15420.5000),
('f47ac10b-58cc-4372-a567-0e02b2c3d480', 'Elizabeth', 'Schuyler', 'elizabeth.schuyler@nyhistory.org', 'GOLD', 8630.0000),
('f47ac10b-58cc-4372-a567-0e02b2c3d481', 'Aaron', 'Burr', 'aaron.burr@senate.gov', 'BRONZE', 120.0000);

INSERT INTO warehouse_hubs (warehouse_id, region_id, warehouse_name, max_capacity_tonnes, current_utilisation_ratio)
VALUES 
('11223344-5566-7788-9900-aabbccddeeff', 'd9b2c3d4-e5f6-7a8b-9c0d-2e2f3a4b5c6f', 'Newark Logistics Hub Alpha', 12500.500, 0.6840),
('11223344-5566-7788-9900-aabbccddee00', 'd9b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6e', 'Rotterdam Port Gateway Beta', 45000.000, 0.4120);

INSERT INTO product_catalog (product_id, sku_code, product_name, category, unit_price, wholesale_cost, margin_value)
VALUES 
('c1a2b3c4-d5e6-7a8b-9c0d-1e2f3a4b5c6d', 'TECH-NOTE-001', 'Quantum Computing Sandbox Note', 'Electronics', 1299.9900, 850.0000, 449.9900),
('c1a2b3c4-d5e6-7a8b-9c0d-2e2f3a4b5c6e', 'OFF-CHAIR-042', 'Ergonomic Kinetic Mesh Chair', 'Furniture', 450.0000, 210.0000, 240.0000),
('c1a2b3c4-d5e6-7a8b-9c0d-3e2f3a4b5c7f', 'HOME-MUG-099', 'Self-Heating Smart Ceramic Vessel', 'Kitchenware', 89.9500, 35.0000, 54.9500);

INSERT INTO inventory_ledger (inventory_id, warehouse_id, product_id, quantity_on_hand, quantity_reserved, reorder_threshold)
VALUES 
('33445566-7788-9900-aabb-ccddeeff1122', '11223344-5566-7788-9900-aabbccddeeff', 'c1a2b3c4-d5e6-7a8b-9c0d-1e2f3a4b5c6d', 150, 12, 25),
('33445566-7788-9900-aabb-ccddeeff1123', '11223344-5566-7788-9900-aabbccddeeff', 'c1a2b3c4-d5e6-7a8b-9c0d-2e2f3a4b5c6e', 45, 8, 10),
('33445566-7788-9900-aabb-ccddeeff1124', '11223344-5566-7788-9900-aabbccddee00', 'c1a2b3c4-d5e6-7a8b-9c0d-3e2f3a4b5c7f', 1200, 320, 150);

INSERT INTO orders (order_id, customer_id, region_id, order_status, shipping_cost, tax_amount, grand_total)
VALUES 
('77889900-aabb-ccdd-eeff-112233445566', 'f47ac10b-58cc-4372-a567-0e02b2c3d47f', 'd9b2c3d4-e5f6-7a8b-9c0d-2e2f3a4b5c6f', 'DELIVERED', 15.0000, 113.8992, 1428.8892),
('77889900-aabb-ccdd-eeff-112233445567', 'f47ac10b-58cc-4372-a567-0e02b2c3d480', 'd9b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6e', 'PROCESSING', 25.0000, 180.0000, 1105.0000);

INSERT INTO order_items (item_id, order_id, product_id, quantity, unit_price_at_sale, discount_applied, line_total)
VALUES 
('9900aabb-ccdd-eeff-1122-334455667788', '77889900-aabb-ccdd-eeff-112233445566', 'c1a2b3c4-d5e6-7a8b-9c0d-1e2f3a4b5c6d', 1, 1299.9900, 0.0000, 1299.9900),
('9900aabb-ccdd-eeff-1122-334455667789', '77889900-aabb-ccdd-eeff-112233445567', 'c1a2b3c4-d5e6-7a8b-9c0d-2e2f3a4b5c6e', 2, 450.0000, 0.0000, 900.0000);

INSERT INTO system_audit_trail (audit_id, severity_level, event_source, execution_duration_ms, message_payload)
VALUES (
    'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6e',
    'INFO',
    'DATABASE_MIGRATION_ENGINE',
    89.12,
    CONCAT(
        'Database verification complete. Found ',
        (SELECT COUNT(*) FROM geographic_regions), ' active regions, ',
        (SELECT COUNT(*) FROM customer_profiles), ' customer profiles, and ',
        (SELECT COUNT(*) FROM product_catalog), ' active stock catalog objects.'
    )
);