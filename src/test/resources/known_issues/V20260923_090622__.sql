CREATE FUNCTION public.clean_migration_roles() RETURNS void AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'migration_readonly') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_readonly';
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM migration_readonly';
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM migration_readonly';
        EXECUTE 'DROP USER migration_readonly';
    END IF;

    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'migration_app') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_app';
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM migration_app';
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM migration_app';
        EXECUTE 'DROP USER migration_app';
    END IF;

    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = 'migration_admin') THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM migration_admin';
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM migration_admin';
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM migration_admin';
        EXECUTE 'DROP USER migration_admin';
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT public.clean_migration_roles();
DROP FUNCTION public.clean_migration_roles();

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS shipment_tracking;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory_ledger;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS supplier_contacts;
DROP TABLE IF EXISTS suppliers;

CREATE TABLE suppliers (
    supplier_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(100),
    contact_title VARCHAR(100),
    address VARCHAR(255),
    city VARCHAR(100),
    region VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    phone VARCHAR(50),
    fax VARCHAR(50),
    homepage TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE supplier_contacts (
    contact_id SERIAL PRIMARY KEY,
    supplier_id INTEGER NOT NULL REFERENCES suppliers(supplier_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    phone VARCHAR(50),
    role_description VARCHAR(255),
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_supplier_email UNIQUE (email)
);

CREATE TABLE warehouses (
    warehouse_id SERIAL PRIMARY KEY,
    warehouse_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(50) NOT NULL,
    address VARCHAR(255) NOT NULL,
    capacity_cubic_meters NUMERIC(12,2) NOT NULL,
    current_utilization_ratio NUMERIC(5,2) DEFAULT 0.00,
    is_climate_controlled BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_warehouse_loc UNIQUE (location_code)
);

CREATE TABLE products (
    product_id SERIAL PRIMARY KEY,
    supplier_id INTEGER REFERENCES suppliers(supplier_id),
    product_name VARCHAR(255) NOT NULL,
    sku VARCHAR(100) NOT NULL,
    category VARCHAR(100),
    quantity_per_unit VARCHAR(100),
    unit_price NUMERIC(12,2) NOT NULL,
    retail_price NUMERIC(12,2) NOT NULL,
    discount_price NUMERIC(12,2) DEFAULT 0.00,
    units_in_stock INTEGER NOT NULL DEFAULT 0,
    units_on_order INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 0,
    discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    attributes JSONB,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_product_sku UNIQUE (sku),
    CONSTRAINT chk_product_prices CHECK (unit_price > 0 AND retail_price >= unit_price AND discount_price >= 0),
    CONSTRAINT chk_stock_levels CHECK (units_in_stock >= 0 AND units_on_order >= 0 AND reorder_level >= 0)
);

CREATE TABLE customers (
    customer_id SERIAL PRIMARY KEY,
    customer_code VARCHAR(50) NOT NULL,
    company_name VARCHAR(255) NOT NULL,
    contact_name VARCHAR(100),
    contact_email VARCHAR(255),
    address VARCHAR(255),
    city VARCHAR(100),
    region VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    phone VARCHAR(50),
    loyalty_points INTEGER DEFAULT 0,
    account_balance NUMERIC(12,2) DEFAULT 0.00,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_customer_code UNIQUE (customer_code),
    CONSTRAINT uq_customer_email UNIQUE (contact_email)
);

CREATE TABLE orders (
    order_id SERIAL PRIMARY KEY,
    customer_id INTEGER REFERENCES customers(customer_id),
    order_date TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    required_date TIMESTAMP WITHOUT TIME ZONE,
    shipped_date TIMESTAMP WITHOUT TIME ZONE,
    ship_via VARCHAR(100),
    freight_charge NUMERIC(12,2) DEFAULT 0.00,
    ship_name VARCHAR(255),
    ship_address VARCHAR(255),
    ship_city VARCHAR(100),
    ship_region VARCHAR(100),
    ship_postal_code VARCHAR(20),
    ship_country VARCHAR(100),
    order_status VARCHAR(50) DEFAULT 'Pending',
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT chk_order_dates CHECK (required_date >= order_date)
);

CREATE TABLE order_items (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    unit_price NUMERIC(12,2) NOT NULL,
    quantity INTEGER NOT NULL,
    discount_pct NUMERIC(5,2) DEFAULT 0.00,
    tax_rate NUMERIC(5,2) DEFAULT 0.00,
    CONSTRAINT chk_order_item_qty CHECK (quantity > 0),
    CONSTRAINT chk_order_item_discount CHECK (discount_pct >= 0.00 AND discount_pct <= 100.00)
);

CREATE TABLE inventory_ledger (
    ledger_id SERIAL PRIMARY KEY,
    product_id INTEGER NOT NULL REFERENCES products(product_id),
    warehouse_id INTEGER NOT NULL REFERENCES warehouses(warehouse_id),
    transaction_type VARCHAR(50) NOT NULL,
    quantity_changed INTEGER NOT NULL,
    transaction_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE TABLE shipment_tracking (
    tracking_id SERIAL PRIMARY KEY,
    order_id INTEGER NOT NULL REFERENCES orders(order_id),
    tracking_number VARCHAR(100) NOT NULL,
    carrier_name VARCHAR(100) NOT NULL,
    current_status VARCHAR(100) NOT NULL,
    estimated_delivery TIMESTAMP WITHOUT TIME ZONE,
    actual_delivery TIMESTAMP WITHOUT TIME ZONE,
    last_updated TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT uq_tracking_num UNIQUE (tracking_number)
);

INSERT INTO suppliers (company_name, contact_name, contact_title, address, city, country, phone, is_active)
VALUES
('Global Logistics Corp', 'Alice Smith', 'Director of Operations', '123 Shipping Lane', 'New York', 'United States', '555-0192', TRUE),
('Tech Parts Inc', 'Bob Johnson', 'Lead Sales Representative', 'Industrial Strasse 15', 'Munich', 'Germany', '49-89-123456', TRUE),
('Eco Packaging Ltd', 'Chloe Dubois', 'Sustainability Officer', '55 Rue de l Ecologie', 'Paris', 'France', '33-1-98765432', TRUE);

INSERT INTO supplier_contacts (supplier_id, first_name, last_name, email, phone, role_description)
SELECT
    supplier_id,
    'John',
    'Doe',
    LOWER(REPLACE(company_name, ' ', '.')) || '.contact@supplierdomain.com',
    phone,
    'Primary account manager for enterprise queries and global stock allocations'
FROM suppliers;

INSERT INTO warehouses (warehouse_name, location_code, address, capacity_cubic_meters, is_climate_controlled)
VALUES
('Central Hub Chicago', 'WH-CHI-01', '100 Industrial Parkway, Chicago, IL', 50000.00, TRUE),
('Europe Depot Frankfurt', 'WH-FRA-01', 'Industriestrasse 42, Frankfurt', 35000.00, FALSE);

INSERT INTO products (supplier_id, product_name, sku, category, quantity_per_unit, unit_price, retail_price, discount_price, units_in_stock, units_on_order, reorder_level)
SELECT
    s.supplier_id,
    'High-Performance ' || s.company_name || ' Component Pack',
    'SKU-' || UPPER(SUBSTRING(s.company_name FROM 1 FOR 3)) || '-PROD-01',
    'Industrial Hardware',
    'Box of 24 units',
    150.00,
    (150.00 * 1.45) + (150.00 * 0.05),
    ((150.00 * 1.45) + (150.00 * 0.05)) * 0.90,
    250,
    50,
    30
FROM suppliers s
WHERE s.company_name = 'Tech Parts Inc';

INSERT INTO products (supplier_id, product_name, sku, category, quantity_per_unit, unit_price, retail_price, discount_price, units_in_stock, units_on_order, reorder_level)
SELECT
    s.supplier_id,
    'Eco-Friendly Protective Wrap',
    'SKU-' || UPPER(SUBSTRING(s.company_name FROM 1 FOR 3)) || '-WRAP-02',
    'Packaging Material',
    'Roll of 50 meters',
    45.00,
    (45.00 * 1.35) + 2.50,
    ((45.00 * 1.35) + 2.50) * 0.95,
    1000,
    200,
    150
FROM suppliers s
WHERE s.company_name = 'Eco Packaging Ltd';

INSERT INTO customers (customer_code, company_name, contact_name, contact_email, address, city, country, loyalty_points, account_balance)
VALUES
('CUST-ALFKI', 'Alfreds Futterkiste', 'Maria Anders', 'maria.anders@alfreds.com', 'Obere Str. 57', 'Berlin', 'Germany',
 CAST((100 * 2.5) + (50 * 1.2) AS INTEGER),
 CAST((500.00 * 0.15) + 120.00 - (50.00 * 0.05) AS NUMERIC(12,2))),
('CUST-ANATR', 'Ana Trujillo Emparedados', 'Ana Trujillo', 'ana.trujillo@anatr.com', 'Avda. de la Constitucion 2222', 'Mexico D.F.', 'Mexico',
 CAST((150 * 1.1) + 25 AS INTEGER),
 0.00);

WITH order_creation AS (
    INSERT INTO orders (customer_id, required_date, shipped_date, ship_via, freight_charge, ship_name, ship_address, ship_city, ship_country, order_status)
    SELECT
        c.customer_id,
        CURRENT_TIMESTAMP + INTERVAL '10 days',
        CURRENT_TIMESTAMP + INTERVAL '3 days',
        'DHL Express International',
        (25.00 * 1.85) + (12.50 * 0.50),
        c.company_name,
        c.address,
        c.city,
        c.country,
        'Shipped'
    FROM customers c
    WHERE c.customer_code = 'CUST-ALFKI'
    RETURNING order_id, customer_id
)
INSERT INTO order_items (order_id, product_id, unit_price, quantity, discount_pct, tax_rate)
SELECT
    oc.order_id,
    p.product_id,
    p.retail_price,
    15,
    CASE
        WHEN p.retail_price > 100.00 THEN (5.00 + (p.retail_price * 0.01))
        ELSE 0.00
    END,
    19.00
FROM order_creation oc
CROSS JOIN products p;

INSERT INTO inventory_ledger (product_id, warehouse_id, transaction_type, quantity_changed, notes)
SELECT
    p.product_id,
    w.warehouse_id,
    'INITIAL_STOCKING',
    p.units_in_stock,
    'Initial physical count completed and verified. Calculated total valuation: ' || CAST((p.units_in_stock * p.unit_price) AS VARCHAR(100)) || ' USD.'
FROM products p
CROSS JOIN warehouses w
WHERE w.location_code = 'WH-CHI-01';

INSERT INTO shipment_tracking (order_id, tracking_number, carrier_name, current_status, estimated_delivery, actual_delivery)
SELECT
    o.order_id,
    'TRK-' || UPPER(SUBSTRING(o.ship_country FROM 1 FOR 3)) || '-' || TO_CHAR(o.order_date, 'YYYYMMDD') || '-' || o.order_id,
    o.ship_via,
    'IN_TRANSIT',
    o.order_date + INTERVAL '5 days',
    NULL
FROM orders o;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly;

GRANT USAGE ON SCHEMA public TO migration_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;