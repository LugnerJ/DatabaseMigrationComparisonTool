CREATE OR REPLACE FUNCTION public.clean_role(role_name text) RETURNS void AS $$
BEGIN
    IF EXISTS (SELECT 1 FROM pg_roles WHERE rolname = role_name) THEN
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA public FROM ' || quote_ident(role_name);
        EXECUTE 'REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public FROM ' || quote_ident(role_name);
        EXECUTE 'REVOKE ALL PRIVILEGES ON SCHEMA public FROM ' || quote_ident(role_name);
        EXECUTE 'DROP ROLE ' || quote_ident(role_name);
    END IF;
END;
$$ LANGUAGE plpgsql;

SELECT public.clean_role('app_developer');
SELECT public.clean_role('app_read_only');
SELECT public.clean_role('app_reporter');

DROP FUNCTION IF EXISTS public.clean_role(text);

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS warehouse_locations;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS customers;

CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone VARCHAR(50),
    date_of_birth DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    metadata JSONB
);

CREATE TABLE addresses (
    address_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id UUID REFERENCES customers(customer_id),
    address_type VARCHAR(20) DEFAULT 'shipping',
    street_address VARCHAR(255) NOT NULL,
    extended_address VARCHAR(255),
    city VARCHAR(100) NOT NULL,
    state_province VARCHAR(100),
    postal_code VARCHAR(20) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_default BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    sku VARCHAR(100) UNIQUE NOT NULL,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price NUMERIC(12, 2) NOT NULL,
    cost_price NUMERIC(12, 2),
    tax_rate NUMERIC(4, 2) DEFAULT 0.00,
    weight_kg NUMERIC(8, 3),
    dimensions_cm VARCHAR(50),
    is_virtual BOOLEAN DEFAULT FALSE,
    status VARCHAR(50) DEFAULT 'draft',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders (
    order_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    customer_id UUID REFERENCES customers(customer_id),
    shipping_address_id UUID REFERENCES addresses(address_id),
    billing_address_id UUID REFERENCES addresses(address_id),
    order_number VARCHAR(100) UNIQUE NOT NULL,
    order_status VARCHAR(50) DEFAULT 'pending',
    payment_status VARCHAR(50) DEFAULT 'unpaid',
    shipping_method VARCHAR(100),
    subtotal NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    tax_total NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    discount_total NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    grand_total NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
    currency VARCHAR(3) DEFAULT 'USD',
    notes TEXT,
    placed_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID REFERENCES orders(order_id),
    product_id UUID REFERENCES products(product_id),
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    unit_cost NUMERIC(12, 2),
    tax_amount NUMERIC(12, 2) DEFAULT 0.00,
    discount_amount NUMERIC(12, 2) DEFAULT 0.00,
    total_amount NUMERIC(12, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipments (
    shipment_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    order_id UUID REFERENCES orders(order_id),
    carrier_name VARCHAR(100) NOT NULL,
    tracking_number VARCHAR(255),
    shipment_status VARCHAR(50) DEFAULT 'label_created',
    shipped_at TIMESTAMP WITH TIME ZONE,
    estimated_delivery TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE,
    shipping_label_url TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouse_locations (
    location_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    warehouse_name VARCHAR(100) NOT NULL,
    zone VARCHAR(50) NOT NULL,
    aisle VARCHAR(50) NOT NULL,
    shelf VARCHAR(50) NOT NULL,
    bin VARCHAR(50) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    product_id UUID REFERENCES products(product_id),
    location_id UUID REFERENCES warehouse_locations(location_id),
    quantity_on_hand INTEGER NOT NULL DEFAULT 0,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    quantity_available INTEGER NOT NULL DEFAULT 0,
    reorder_point INTEGER DEFAULT 10,
    last_counted_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    table_name VARCHAR(100) NOT NULL,
    record_id UUID NOT NULL,
    action_type VARCHAR(20) NOT NULL,
    old_values JSONB,
    new_values JSONB,
    performed_by VARCHAR(100),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_customers_email ON customers (email);
CREATE INDEX idx_products_sku ON products (sku);
CREATE INDEX idx_orders_customer_id ON orders (customer_id);
CREATE INDEX idx_orders_order_number ON orders (order_number);
CREATE INDEX idx_order_items_order_id ON order_items (order_id);
CREATE INDEX idx_inventory_product_id ON inventory (product_id);
CREATE INDEX idx_inventory_location_id ON inventory (location_id);
CREATE INDEX idx_audit_logs_record ON audit_logs (table_name, record_id);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE addresses TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE orders TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipments TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouse_locations TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE audit_logs TO app_developer;

GRANT SELECT ON TABLE customers TO app_read_only;
GRANT SELECT ON TABLE addresses TO app_read_only;
GRANT SELECT ON TABLE products TO app_read_only;
GRANT SELECT ON TABLE orders TO app_read_only;
GRANT SELECT ON TABLE order_items TO app_read_only;
GRANT SELECT ON TABLE shipments TO app_read_only;
GRANT SELECT ON TABLE warehouse_locations TO app_read_only;
GRANT SELECT ON TABLE inventory TO app_read_only;
GRANT SELECT ON TABLE audit_logs TO app_read_only;

GRANT SELECT ON TABLE customers TO app_reporter;
GRANT SELECT ON TABLE addresses TO app_reporter;
GRANT SELECT ON TABLE products TO app_reporter;
GRANT SELECT ON TABLE orders TO app_reporter;
GRANT SELECT ON TABLE order_items TO app_reporter;
GRANT SELECT ON TABLE shipments TO app_reporter;
GRANT SELECT ON TABLE warehouse_locations TO app_reporter;
GRANT SELECT ON TABLE inventory TO app_reporter;

WITH new_customer AS (
    INSERT INTO customers (first_name, last_name, email, phone, date_of_birth, metadata)
    VALUES (
        'Jane',
        'Smith',
        'jane.smith@example.com',
        '+15559876543',
        '1990-11-23'::DATE,
        '{"preferences": {"newsletter": false, "theme": "light"}, "tier": "platinum"}'::jsonb
    )
    RETURNING customer_id
),
new_address AS (
    INSERT INTO addresses (customer_id, address_type, street_address, extended_address, city, state_province, postal_code, country_code, is_default)
    SELECT customer_id, 'shipping', '456 Oak Avenue', NULL, 'San Francisco', 'CA', '94102', 'US', true
    FROM new_customer
    RETURNING address_id, customer_id
),
new_product AS (
    INSERT INTO products (sku, name, description, price, cost_price, tax_rate, weight_kg, dimensions_cm, is_virtual, status)
    VALUES ('PROD-C-777', 'Ergonomic Office Chair', 'High-back mesh chair with lumbar support', 349.99, 150.00, 0.0825, 15.400, '65x65x120', false, 'published')
    RETURNING product_id, price, cost_price, tax_rate
),
new_warehouse AS (
    INSERT INTO warehouse_locations (warehouse_name, zone, aisle, shelf, bin, is_active)
    VALUES ('West Coast Hub', 'Zone WH2', 'Aisle 05', 'Shelf 1', 'Bin A-1', true)
    RETURNING location_id
),
new_inventory AS (
    INSERT INTO inventory (product_id, location_id, quantity_on_hand, quantity_reserved, quantity_available, reorder_point)
    SELECT p.product_id, w.location_id, 150, 10, 140, 20
    FROM new_product p, new_warehouse w
    RETURNING inventory_id
),
new_order AS (
    INSERT INTO orders (customer_id, shipping_address_id, billing_address_id, order_number, order_status, payment_status, shipping_method, subtotal, tax_total, discount_total, grand_total, currency, placed_at)
    SELECT
        a.customer_id,
        a.address_id,
        a.address_id,
        'ORD-' || TO_CHAR(CURRENT_TIMESTAMP, 'YYYYMMDD') || '-0001',
        'processing',
        'paid',
        'Ground Shipping',
        349.99,
        (349.99 * 0.0825),
        0.00,
        (349.99 + (349.99 * 0.0825)),
        'USD',
        CURRENT_TIMESTAMP
    FROM new_address a
    RETURNING order_id, customer_id
),
new_order_item AS (
    INSERT INTO order_items (order_id, product_id, quantity, unit_price, unit_cost, tax_amount, discount_amount, total_amount)
    SELECT
        o.order_id,
        p.product_id,
        1,
        p.price,
        p.cost_price,
        (p.price * p.tax_rate),
        0.00,
        (p.price + (p.price * p.tax_rate))
    FROM new_order o, new_product p
    RETURNING order_item_id
)
INSERT INTO shipments (order_id, carrier_name, tracking_number, shipment_status, shipped_at, estimated_delivery)
SELECT
    o.order_id,
    'FedEx',
    'FX-98273491823-US',
    'shipped',
    CURRENT_TIMESTAMP,
    CURRENT_TIMESTAMP + INTERVAL '3 days'
FROM new_order o;