DROP VIEW IF EXISTS v_customer_order_summary;
DROP VIEW IF EXISTS v_inventory_position;
DROP VIEW IF EXISTS v_monthly_revenue;

DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS shipment_events;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS suppliers;
DROP TABLE IF EXISTS audit_entries;

DROP ROLE IF EXISTS migration_readonly;
DROP ROLE IF EXISTS migration_operator;
DROP ROLE IF EXISTS migration_reporting;

CREATE ROLE migration_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE migration_operator
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE migration_reporting
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE audit_entries
(
    audit_entry_id BIGSERIAL PRIMARY KEY,
    event_time TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name TEXT NOT NULL,
    event_type VARCHAR(80) NOT NULL,
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier TEXT,
    event_payload TEXT,
    source_address TEXT,
    successful BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE suppliers
(
    supplier_id BIGSERIAL PRIMARY KEY,
    supplier_code VARCHAR(40) NOT NULL UNIQUE,
    supplier_name VARCHAR(200) NOT NULL,
    contact_email VARCHAR(320),
    contact_phone VARCHAR(40),
    country_code CHAR(2) NOT NULL,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE warehouses
(
    warehouse_id BIGSERIAL PRIMARY KEY,
    warehouse_code VARCHAR(40) NOT NULL UNIQUE,
    warehouse_name VARCHAR(200) NOT NULL,
    address_line_one VARCHAR(240) NOT NULL,
    address_line_two VARCHAR(240),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    capacity_units INTEGER NOT NULL DEFAULT 0,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers
(
    customer_id BIGSERIAL PRIMARY KEY,
    customer_number VARCHAR(40) NOT NULL UNIQUE,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    email_address VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    billing_address TEXT,
    shipping_address TEXT,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    marketing_allowed BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE categories
(
    category_id BIGSERIAL PRIMARY KEY,
    category_code VARCHAR(40) NOT NULL UNIQUE,
    category_name VARCHAR(160) NOT NULL,
    description TEXT,
    parent_category_id BIGINT REFERENCES categories(category_id),
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_categories
(
    product_category_id BIGSERIAL PRIMARY KEY,
    category_id BIGINT NOT NULL REFERENCES categories(category_id),
    category_label VARCHAR(160) NOT NULL,
    description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products
(
    product_id BIGSERIAL PRIMARY KEY,
    product_sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    category_id BIGINT NOT NULL REFERENCES product_categories(product_category_id),
    supplier_id BIGINT NOT NULL REFERENCES suppliers(supplier_id),
    unit_price NUMERIC(18,4) NOT NULL DEFAULT 0,
    cost_price NUMERIC(18,4) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    weight_grams NUMERIC(14,3) NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 0,
    active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE orders
(
    order_id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(50) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    order_status VARCHAR(40) NOT NULL DEFAULT 'pending',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
    total_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
    placed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_items
(
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    quantity INTEGER NOT NULL DEFAULT 1,
    unit_price NUMERIC(18,4) NOT NULL,
    tax_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(18,4) NOT NULL DEFAULT 0,
    line_total NUMERIC(18,4) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipments
(
    shipment_id BIGSERIAL PRIMARY KEY,
    shipment_number VARCHAR(60) NOT NULL UNIQUE,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    warehouse_id BIGINT NOT NULL REFERENCES warehouses(warehouse_id),
    carrier_name VARCHAR(120),
    service_name VARCHAR(120),
    tracking_number VARCHAR(160),
    shipment_status VARCHAR(40) NOT NULL DEFAULT 'created',
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE shipment_events
(
    shipment_event_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL REFERENCES shipments(shipment_id),
    event_code VARCHAR(60) NOT NULL,
    event_description TEXT NOT NULL,
    event_location VARCHAR(240),
    occurred_at TIMESTAMPTZ NOT NULL,
    recorded_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payment_transactions
(
    payment_transaction_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES orders(order_id),
    transaction_reference VARCHAR(120) NOT NULL UNIQUE,
    payment_provider VARCHAR(100) NOT NULL,
    payment_method VARCHAR(60) NOT NULL,
    transaction_status VARCHAR(40) NOT NULL DEFAULT 'initiated',
    amount NUMERIC(18,4) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    provider_response TEXT,
    processed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_audit_entries_event_time
    ON audit_entries(event_time);

CREATE INDEX idx_audit_entries_entity
    ON audit_entries(entity_name, entity_identifier);

CREATE INDEX idx_suppliers_active
    ON suppliers(active, supplier_name);

CREATE INDEX idx_warehouses_country
    ON warehouses(country_code, active);

CREATE INDEX idx_customers_last_name
    ON customers(last_name, first_name);

CREATE INDEX idx_categories_parent
    ON categories(parent_category_id);

CREATE INDEX idx_product_categories_category
    ON product_categories(category_id, active);

CREATE INDEX idx_products_supplier
    ON products(supplier_id, active);

CREATE INDEX idx_products_category
    ON products(category_id, active);

CREATE INDEX idx_products_name_search
    ON products(product_name);

CREATE INDEX idx_orders_customer_date
    ON orders(customer_id, created_at DESC);

CREATE INDEX idx_orders_status_date
    ON orders(order_status, created_at DESC);

CREATE INDEX idx_order_items_order
    ON order_items(order_id);

CREATE INDEX idx_order_items_product
    ON order_items(product_id);

CREATE INDEX idx_shipments_order
    ON shipments(order_id);

CREATE INDEX idx_shipments_status
    ON shipments(shipment_status, created_at DESC);

CREATE INDEX idx_shipment_events_shipment_time
    ON shipment_events(shipment_id, occurred_at DESC);

CREATE INDEX idx_payment_transactions_order
    ON payment_transactions(order_id, created_at DESC);

CREATE VIEW v_customer_order_summary AS
SELECT
    c.customer_id,
    c.customer_number,
    c.first_name,
    c.last_name,
    c.email_address,
    COUNT(o.order_id) AS order_count,
    COALESCE(SUM(o.total_amount), 0)::NUMERIC(18,4) AS lifetime_order_value,
    MAX(o.created_at) AS most_recent_order_at
FROM customers AS c
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.customer_number,
    c.first_name,
    c.last_name,
    c.email_address;

CREATE VIEW v_inventory_position AS
SELECT
    p.product_id,
    p.product_sku,
    p.product_name,
    s.supplier_name,
    pc.category_label,
    p.reorder_level,
    p.active,
    COALESCE(SUM(oi.quantity), 0)::BIGINT AS units_ordered,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0)::NUMERIC(18,4) AS ordered_value
FROM products AS p
JOIN suppliers AS s
    ON s.supplier_id = p.supplier_id
JOIN product_categories AS pc
    ON pc.product_category_id = p.category_id
LEFT JOIN order_items AS oi
    ON oi.product_id = p.product_id
GROUP BY
    p.product_id,
    p.product_sku,
    p.product_name,
    s.supplier_name,
    pc.category_label,
    p.reorder_level,
    p.active;

CREATE VIEW v_monthly_revenue AS
SELECT
    date_trunc('month', o.created_at)::DATE AS revenue_month,
    o.currency_code,
    COUNT(DISTINCT o.order_id) AS order_count,
    COUNT(oi.order_item_id) AS item_count,
    COALESCE(SUM(oi.line_total), 0)::NUMERIC(18,4) AS gross_revenue,
    COALESCE(SUM(oi.discount_amount), 0)::NUMERIC(18,4) AS discounts,
    COALESCE(SUM(oi.tax_amount), 0)::NUMERIC(18,4) AS tax_collected
FROM orders AS o
JOIN order_items AS oi
    ON oi.order_id = o.order_id
WHERE o.order_status NOT IN ('cancelled', 'failed')
GROUP BY
    date_trunc('month', o.created_at)::DATE,
    o.currency_code;

REVOKE ALL ON TABLE audit_entries FROM PUBLIC;
REVOKE ALL ON TABLE suppliers FROM PUBLIC;
REVOKE ALL ON TABLE warehouses FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE categories FROM PUBLIC;
REVOKE ALL ON TABLE product_categories FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE shipments FROM PUBLIC;
REVOKE ALL ON TABLE shipment_events FROM PUBLIC;
REVOKE ALL ON TABLE payment_transactions FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_operator;
GRANT USAGE ON SCHEMA public TO migration_reporting;

GRANT SELECT ON TABLE
    suppliers,
    warehouses,
    customers,
    categories,
    product_categories,
    products,
    orders,
    order_items,
    shipments,
    shipment_events,
    payment_transactions
TO migration_readonly;

GRANT SELECT ON TABLE
    v_customer_order_summary,
    v_inventory_position,
    v_monthly_revenue
TO migration_readonly;

GRANT SELECT, INSERT, UPDATE ON TABLE
    suppliers,
    warehouses,
    customers,
    categories,
    product_categories,
    products,
    orders,
    order_items,
    shipments,
    shipment_events,
    payment_transactions,
    audit_entries
TO migration_operator;

GRANT SELECT ON TABLE
    customers,
    orders,
    order_items,
    payment_transactions,
    v_customer_order_summary,
    v_inventory_position,
    v_monthly_revenue
TO migration_reporting;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_operator;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_reporting;

GRANT SELECT ON TABLE audit_entries TO migration_reporting;
GRANT INSERT ON TABLE audit_entries TO migration_operator;