DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory_movements;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_reader;

CREATE USER reporting_user
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE USER application_user
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE USER migration_reader
    WITH LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(80) NOT NULL UNIQUE,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    email_address VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    date_of_birth DATE,
    customer_status VARCHAR(30) NOT NULL DEFAULT 'active',
    marketing_consent BOOLEAN NOT NULL DEFAULT FALSE,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    lifetime_value NUMERIC(18, 2) NOT NULL DEFAULT 0,
    metadata JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    address_type VARCHAR(30) NOT NULL,
    recipient_name VARCHAR(240) NOT NULL,
    address_line_one VARCHAR(240) NOT NULL,
    address_line_two VARCHAR(240),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (customer_id, address_type, address_line_one, postal_code)
);

CREATE TABLE suppliers (
    supplier_id BIGSERIAL PRIMARY KEY,
    supplier_code VARCHAR(60) NOT NULL UNIQUE,
    legal_name VARCHAR(240) NOT NULL,
    contact_name VARCHAR(240),
    contact_email VARCHAR(320),
    contact_phone VARCHAR(40),
    payment_terms_days INTEGER NOT NULL DEFAULT 30,
    supplier_status VARCHAR(30) NOT NULL DEFAULT 'active',
    tax_identifier VARCHAR(100),
    banking_details JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT REFERENCES categories(category_id),
    category_code VARCHAR(80) NOT NULL UNIQUE,
    category_name VARCHAR(180) NOT NULL,
    category_description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    seo_title VARCHAR(240),
    seo_description TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    supplier_id BIGINT NOT NULL REFERENCES suppliers(supplier_id),
    category_id BIGINT REFERENCES categories(category_id),
    stock_keeping_unit VARCHAR(100) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    unit_price NUMERIC(18, 4) NOT NULL,
    cost_price NUMERIC(18, 4) NOT NULL,
    tax_rate NUMERIC(7, 4) NOT NULL DEFAULT 0,
    weight_grams NUMERIC(14, 3),
    quantity_on_hand NUMERIC(18, 3) NOT NULL DEFAULT 0,
    reorder_threshold NUMERIC(18, 3) NOT NULL DEFAULT 0,
    product_status VARCHAR(30) NOT NULL DEFAULT 'active',
    attributes JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory (
    inventory_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL UNIQUE REFERENCES products(product_id),
    warehouse_code VARCHAR(60) NOT NULL,
    available_quantity NUMERIC(18, 3) NOT NULL DEFAULT 0,
    reserved_quantity NUMERIC(18, 3) NOT NULL DEFAULT 0,
    damaged_quantity NUMERIC(18, 3) NOT NULL DEFAULT 0,
    incoming_quantity NUMERIC(18, 3) NOT NULL DEFAULT 0,
    last_counted_at TIMESTAMPTZ,
    last_restocked_at TIMESTAMPTZ,
    inventory_status VARCHAR(30) NOT NULL DEFAULT 'available',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE inventory_movements (
    movement_id BIGSERIAL PRIMARY KEY,
    inventory_id BIGINT NOT NULL REFERENCES inventory(inventory_id),
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    movement_type VARCHAR(40) NOT NULL,
    quantity NUMERIC(18, 3) NOT NULL,
    reference_type VARCHAR(60),
    reference_identifier VARCHAR(120),
    movement_reason TEXT,
    performed_by VARCHAR(160) NOT NULL,
    performed_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    movement_metadata JSON
);

CREATE TABLE orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    shipping_address_id BIGINT REFERENCES customer_addresses(address_id),
    billing_address_id BIGINT REFERENCES customer_addresses(address_id),
    order_number VARCHAR(80) NOT NULL UNIQUE,
    order_status VARCHAR(40) NOT NULL DEFAULT 'pending',
    payment_status VARCHAR(40) NOT NULL DEFAULT 'unpaid',
    fulfillment_status VARCHAR(40) NOT NULL DEFAULT 'unfulfilled',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    customer_notes TEXT,
    internal_notes TEXT,
    placed_at TIMESTAMPTZ,
    fulfilled_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    item_description VARCHAR(300) NOT NULL,
    quantity NUMERIC(18, 3) NOT NULL,
    unit_price NUMERIC(18, 4) NOT NULL,
    discount_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18, 2) NOT NULL DEFAULT 0,
    line_total NUMERIC(18, 2) NOT NULL,
    fulfillment_status VARCHAR(40) NOT NULL DEFAULT 'pending',
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    shipping_address_id BIGINT REFERENCES customer_addresses(address_id),
    carrier_name VARCHAR(120),
    service_level VARCHAR(120),
    tracking_number VARCHAR(180) UNIQUE,
    shipment_status VARCHAR(40) NOT NULL DEFAULT 'pending',
    package_count INTEGER NOT NULL DEFAULT 1,
    total_weight_grams NUMERIC(14, 3),
    shipped_at TIMESTAMPTZ,
    estimated_delivery_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    shipment_metadata JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipment_items (
    shipment_item_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL REFERENCES shipments(shipment_id),
    order_item_id BIGINT NOT NULL REFERENCES order_items(order_item_id),
    quantity NUMERIC(18, 3) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    actor_identifier VARCHAR(180) NOT NULL,
    event_action VARCHAR(100) NOT NULL,
    entity_type VARCHAR(100) NOT NULL,
    entity_identifier VARCHAR(180),
    event_summary TEXT NOT NULL,
    previous_values JSON,
    new_values JSON,
    request_identifier VARCHAR(180),
    source_address VARCHAR(120),
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX customers_status_idx ON customers(customer_status);
CREATE INDEX customers_created_at_idx ON customers(created_at);
CREATE INDEX customer_addresses_customer_idx ON customer_addresses(customer_id);
CREATE INDEX suppliers_status_idx ON suppliers(supplier_status);
CREATE INDEX products_category_idx ON products(category_id);
CREATE INDEX products_supplier_idx ON products(supplier_id);
CREATE INDEX products_status_idx ON products(product_status);
CREATE INDEX inventory_movements_product_idx ON inventory_movements(product_id);
CREATE INDEX inventory_movements_performed_at_idx ON inventory_movements(performed_at);
CREATE INDEX orders_customer_idx ON orders(customer_id);
CREATE INDEX orders_status_idx ON orders(order_status);
CREATE INDEX orders_created_at_idx ON orders(created_at);
CREATE INDEX order_items_order_idx ON order_items(order_id);
CREATE INDEX order_items_product_idx ON order_items(product_id);
CREATE INDEX shipments_order_idx ON shipments(order_id);
CREATE INDEX shipments_status_idx ON shipments(shipment_status);
CREATE INDEX audit_events_entity_idx ON audit_events(entity_type, entity_identifier);
CREATE INDEX audit_events_occurred_at_idx ON audit_events(occurred_at);

REVOKE ALL PRIVILEGES ON TABLE customers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer_addresses FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE suppliers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE categories FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE products FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE inventory FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE inventory_movements FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE orders FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE order_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipment_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_events FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO migration_reader;

GRANT SELECT, INSERT, UPDATE ON customers TO application_user;
GRANT SELECT, INSERT, UPDATE ON customer_addresses TO application_user;
GRANT SELECT, INSERT, UPDATE ON suppliers TO application_user;
GRANT SELECT, INSERT, UPDATE ON categories TO application_user;
GRANT SELECT, INSERT, UPDATE ON products TO application_user;
GRANT SELECT, INSERT, UPDATE ON inventory TO application_user;
GRANT SELECT, INSERT ON inventory_movements TO application_user;
GRANT SELECT, INSERT, UPDATE ON orders TO application_user;
GRANT SELECT, INSERT, UPDATE ON order_items TO application_user;
GRANT SELECT, INSERT, UPDATE ON shipments TO application_user;
GRANT SELECT, INSERT ON shipment_items TO application_user;
GRANT SELECT, INSERT ON audit_events TO application_user;

GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON customer_addresses TO reporting_user;
GRANT SELECT ON suppliers TO reporting_user;
GRANT SELECT ON categories TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON inventory TO reporting_user;
GRANT SELECT ON inventory_movements TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON shipments TO reporting_user;
GRANT SELECT ON shipment_items TO reporting_user;
GRANT SELECT ON audit_events TO reporting_user;

GRANT SELECT ON customers TO migration_reader;
GRANT SELECT ON products TO migration_reader;
GRANT SELECT ON orders TO migration_reader;
GRANT SELECT ON order_items TO migration_reader;
GRANT SELECT ON shipments TO migration_reader;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_reader;

ALTER TABLE customers ENABLE ROW LEVEL SECURITY;
ALTER TABLE customer_addresses ENABLE ROW LEVEL SECURITY;
ALTER TABLE suppliers ENABLE ROW LEVEL SECURITY;
ALTER TABLE categories ENABLE ROW LEVEL SECURITY;
ALTER TABLE products ENABLE ROW LEVEL SECURITY;
ALTER TABLE inventory ENABLE ROW LEVEL SECURITY;
ALTER TABLE inventory_movements ENABLE ROW LEVEL SECURITY;
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;
ALTER TABLE order_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE shipments ENABLE ROW LEVEL SECURITY;
ALTER TABLE shipment_items ENABLE ROW LEVEL SECURITY;
ALTER TABLE audit_events ENABLE ROW LEVEL SECURITY;

CREATE POLICY customers_application_access
    ON customers
    FOR ALL
    TO application_user
    USING (TRUE)
    WITH CHECK (TRUE);

CREATE POLICY products_application_access
    ON products
    FOR ALL
    TO application_user
    USING (TRUE)
    WITH CHECK (TRUE);

CREATE POLICY orders_application_access
    ON orders
    FOR ALL
    TO application_user
    USING (TRUE)
    WITH CHECK (TRUE);

CREATE POLICY order_items_application_access
    ON order_items
    FOR ALL
    TO application_user
    USING (TRUE)
    WITH CHECK (TRUE);

CREATE POLICY shipments_application_access
    ON shipments
    FOR ALL
    TO application_user
    USING (TRUE)
    WITH CHECK (TRUE);

CREATE POLICY audit_events_application_access
    ON audit_events
    FOR ALL
    TO application_user
    USING (TRUE)
    WITH CHECK (TRUE);