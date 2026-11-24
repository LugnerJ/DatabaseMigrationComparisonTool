DROP VIEW IF EXISTS v_order_analytics;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS warehouses;

DROP USER IF EXISTS app_reader;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_admin;

CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE warehouses (
    id SERIAL PRIMARY KEY,
    code VARCHAR(20) UNIQUE NOT NULL,
    name VARCHAR(100) NOT NULL,
    address_street VARCHAR(255) NOT NULL,
    address_city VARCHAR(100) NOT NULL,
    address_state VARCHAR(50) NOT NULL,
    address_postal_code VARCHAR(20) NOT NULL,
    capacity_cubic_meters NUMERIC(12, 4) NOT NULL CHECK (capacity_cubic_meters > 0.0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    phone_number VARCHAR(50),
    date_of_birth DATE NOT NULL,
    account_balance NUMERIC(15, 4) NOT NULL DEFAULT 0.0000,
    risk_score NUMERIC(5, 4) NOT NULL DEFAULT 0.0000 CHECK (risk_score >= 0.0000 AND risk_score <= 1.0000),
    is_premium_member BOOLEAN NOT NULL DEFAULT FALSE,
    registration_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(50) UNIQUE NOT NULL,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    price NUMERIC(12, 4) NOT NULL CHECK (price >= 0.0),
    cost NUMERIC(12, 4) NOT NULL CHECK (cost >= 0.0),
    weight_kg NUMERIC(10, 4) NOT NULL CHECK (weight_kg > 0.0),
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    warehouse_id INT NOT NULL REFERENCES warehouses(id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(id) ON DELETE CASCADE,
    quantity_on_hand INT NOT NULL DEFAULT 0 CHECK (quantity_on_hand >= 0),
    reorder_threshold INT NOT NULL DEFAULT 10 CHECK (reorder_threshold >= 0),
    last_restock_date TIMESTAMP WITH TIME ZONE,
    PRIMARY KEY (warehouse_id, product_id)
);

CREATE TABLE orders (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id UUID NOT NULL REFERENCES customers(id) ON DELETE RESTRICT,
    order_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(30) NOT NULL DEFAULT 'PENDING' CHECK (status IN ('PENDING', 'PROCESSING', 'SHIPPED', 'DELIVERED', 'CANCELLED')),
    shipping_street VARCHAR(255) NOT NULL,
    shipping_city VARCHAR(100) NOT NULL,
    shipping_state VARCHAR(50) NOT NULL,
    shipping_postal_code VARCHAR(20) NOT NULL,
    subtotal_amount NUMERIC(15, 4) NOT NULL DEFAULT 0.0000 CHECK (subtotal_amount >= 0.0),
    tax_amount NUMERIC(15, 4) NOT NULL DEFAULT 0.0000 CHECK (tax_amount >= 0.0),
    discount_amount NUMERIC(15, 4) NOT NULL DEFAULT 0.0000 CHECK (discount_amount >= 0.0),
    total_amount NUMERIC(15, 4) NOT NULL DEFAULT 0.0000 CHECK (total_amount >= 0.0)
);

CREATE TABLE order_items (
    id BIGSERIAL PRIMARY KEY,
    order_id UUID NOT NULL REFERENCES orders(id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES products(id) ON DELETE RESTRICT,
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(12, 4) NOT NULL CHECK (unit_price >= 0.0),
    discount_applied NUMERIC(12, 4) NOT NULL DEFAULT 0.0000 CHECK (discount_applied >= 0.0)
);

CREATE VIEW v_order_analytics AS
WITH customer_aggregates AS (
    SELECT
        c.id AS customer_uuid,
        CONCAT(UPPER(c.last_name), ', ', c.first_name) AS formatted_name,
        c.email AS contact_email,
        COUNT(o.id) AS total_orders_placed,
        COALESCE(SUM(o.total_amount), 0.0000) AS absolute_lifetime_value,
        COALESCE(AVG(o.total_amount), 0.0000) AS average_basket_value,
        MAX(o.order_date) AS final_transaction_timestamp,
        MIN(o.order_date) AS initial_transaction_timestamp,
        CASE
            WHEN COALESCE(SUM(o.total_amount), 0.0000) >= 10000.0000 THEN 'PLATINUM_TIER'
            WHEN COALESCE(SUM(o.total_amount), 0.0000) >= 2500.0000 THEN 'GOLD_TIER'
            WHEN COALESCE(SUM(o.total_amount), 0.0000) >= 500.0000 THEN 'SILVER_TIER'
            ELSE 'BRONZE_TIER'
        END AS strategic_customer_segmentation,
        EXTRACT(DAY FROM (MAX(o.order_date) - MIN(o.order_date))) AS loyalty_lifespan_days
    FROM customers c
    LEFT JOIN orders o ON c.id = o.customer_id
    GROUP BY c.id, c.last_name, c.first_name, c.email
),
product_metrics AS (
    SELECT
        p.id AS product_identifier,
        p.sku AS stock_keeping_unit,
        p.name AS product_commercial_name,
        p.price AS current_selling_price,
        p.cost AS operational_cost,
        (p.price - p.cost) AS nominal_unit_margin,
        CASE
            WHEN p.cost > 0.0000 THEN ((p.price - p.cost) / p.cost) * 100.0000
            ELSE 0.0000
        END AS margin_markup_percentage,
        COALESCE(SUM(oi.quantity), 0) AS units_sold_lifetime,
        COALESCE(SUM(oi.quantity * oi.unit_price), 0.0000) AS generated_gross_revenue,
        COALESCE(SUM(oi.quantity * oi.discount_applied), 0.0000) AS aggregate_discounts_granted,
        COALESCE(SUM(oi.quantity * (oi.unit_price - oi.discount_applied - p.cost)), 0.0000) AS net_profit_contribution
    FROM products p
    LEFT JOIN order_items oi ON p.id = oi.product_id
    GROUP BY p.id, p.sku, p.name, p.price, p.cost
),
warehouse_utilization AS (
    SELECT
        w.id AS warehouse_identifier,
        w.code AS operational_code,
        w.name AS physical_facility_name,
        w.capacity_cubic_meters AS maximum_volume_capacity,
        COUNT(DISTINCT i.product_id) AS distinct_skus_held,
        COALESCE(SUM(i.quantity_on_hand), 0) AS cumulative_items_stored,
        COALESCE(SUM(i.quantity_on_hand * p.weight_kg), 0.0000) AS calculated_deadweight_load_kg,
        CASE
            WHEN w.capacity_cubic_meters > 0.0000 THEN 
                (COALESCE(SUM(i.quantity_on_hand * p.weight_kg * 0.0015), 0.0000) / w.capacity_cubic_meters) * 100.0000
            ELSE 0.0000
        END AS simulated_space_utilization_ratio
    FROM warehouses w
    LEFT JOIN inventory i ON w.id = i.warehouse_id
    LEFT JOIN products p ON i.product_id = p.id
    GROUP BY w.id, w.code, w.name, w.capacity_cubic_meters
)
SELECT
    ca.customer_uuid,
    ca.formatted_name,
    ca.contact_email,
    ca.total_orders_placed,
    ca.absolute_lifetime_value,
    ca.average_basket_value,
    ca.strategic_customer_segmentation,
    ca.loyalty_lifespan_days,
    pm.stock_keeping_unit,
    pm.product_commercial_name,
    pm.units_sold_lifetime,
    pm.generated_gross_revenue,
    pm.net_profit_contribution,
    wu.operational_code,
    wu.physical_facility_name,
    wu.simulated_space_utilization_ratio,
    (ca.absolute_lifetime_value * 0.075) AS calculated_customer_loyalty_points,
    CURRENT_TIMESTAMP AS analysis_computed_at
FROM customer_aggregates ca
CROSS JOIN product_metrics pm
CROSS JOIN warehouse_utilization wu;

INSERT INTO warehouses (code, name, address_street, address_city, address_state, address_postal_code, capacity_cubic_meters)
VALUES 
('WH-EAST-01', 'Primary Eastern Logistical Hub', '100 Logistics Blvd Suite A', 'Newark', 'NJ', '07101', 50000.0000),
('WH-WEST-02', 'Western Regional Distribution Center', '500 Silicon Valley Way', 'San Jose', 'CA', '95101', 75000.0000),
('WH-CENT-03', 'Central Midwest Fulfillment Plaza', '12 Industry Rd', 'Chicago', 'IL', '60601', 62000.0000);

INSERT INTO customers (id, first_name, last_name, email, phone_number, date_of_birth, account_balance, risk_score, is_premium_member)
VALUES 
('a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 'Alexander', 'Hamilton', 'alexander.hamilton@treasury.gov', '+1555178900', '1987-01-11', 2500.5000, 0.0500, TRUE),
('b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', 'Thomas', 'Jefferson', 'thomas.jefferson@monticello.org', '+1555174300', '1983-04-13', 120.7500, 0.2500, FALSE),
('c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a33', 'Benjamin', 'Franklin', 'ben.franklin@poorrichard.com', '+1555170600', '1976-01-17', 8900.0000, 0.0100, TRUE);

INSERT INTO products (sku, name, description, price, cost, weight_kg)
VALUES 
('PROD-MONITOR-4K', 'UltraSharp 32-inch 4K HDR Monitor', 'Professional grade IPS panel with extreme color accuracy.', 899.9900, 450.0000, 8.5000),
('PROD-KEYBOARD-MECH', 'Tactile Pro Mechanical Keyboard', 'Anodized aluminum body with hot-swappable tactile switches.', 149.9900, 60.0000, 1.2000),
('PROD-MOUSE-WIRELESS', 'ErgoGlide Wireless Precision Mouse', 'Ergonomic vertical wireless mouse with adjustable DPI.', 89.9900, 32.5000, 0.3500),
('PROD-STAND-LAPTOP', 'AlumaStand Adjustable Laptop Stand', 'Premium aluminum alloy stand compatible with all laptops.', 45.0000, 15.0000, 0.9000);

INSERT INTO inventory (warehouse_id, product_id, quantity_on_hand, reorder_threshold)
VALUES 
(1, 1, 150, 20),
(1, 2, 400, 50),
(2, 1, 220, 25),
(2, 3, 600, 100),
(3, 2, 180, 40),
(3, 4, 350, 30);

INSERT INTO orders (id, customer_id, order_date, status, shipping_street, shipping_city, shipping_state, shipping_postal_code, subtotal_amount, tax_amount, discount_amount, total_amount)
VALUES 
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380a44', 'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', CURRENT_TIMESTAMP - INTERVAL '10 days', 'DELIVERED', '111 Wall St', 'New York', 'NY', '10005', 1049.9800, 84.0000, 50.0000, 1083.9800),
('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a55', 'b0eebc99-9c0b-4ef8-bb6d-6bb9bd380a22', CURRENT_TIMESTAMP - INTERVAL '5 days', 'SHIPPED', '1776 Independence Mall', 'Philadelphia', 'PA', '19106', 149.9900, 12.0000, 0.0000, 161.9900),
('f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a66', 'c0eebc99-9c0b-4ef8-bb6d-6bb9bd380a33', CURRENT_TIMESTAMP - INTERVAL '1 day', 'PROCESSING', '221B Baker St', 'Boston', 'MA', '02108', 2139.9600, 171.2000, 200.0000, 2111.1600);

INSERT INTO order_items (order_id, product_id, quantity, unit_price, discount_applied)
VALUES 
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380a44', 1, 1, 899.9900, 50.0000),
('d0eebc99-9c0b-4ef8-bb6d-6bb9bd380a44', 2, 1, 149.9900, 0.0000),
('e0eebc99-9c0b-4ef8-bb6d-6bb9bd380a55', 2, 1, 149.9900, 0.0000),
('f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a66', 1, 2, 899.9900, 100.0000),
('f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a66', 2, 2, 149.9900, 0.0000),
('f0eebc99-9c0b-4ef8-bb6d-6bb9bd380a66', 3, 1, 89.9900, 0.0000);

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_writer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;