DROP TABLE IF EXISTS migration_lab.audit_log;
DROP TABLE IF EXISTS migration_lab.support_tickets;
DROP TABLE IF EXISTS migration_lab.shipments;
DROP TABLE IF EXISTS migration_lab.payments;
DROP TABLE IF EXISTS migration_lab.order_items;
DROP TABLE IF EXISTS migration_lab.orders;
DROP TABLE IF EXISTS migration_lab.products;
DROP TABLE IF EXISTS migration_lab.addresses;
DROP TABLE IF EXISTS migration_lab.customers;

DROP ROLE IF EXISTS migration_app_reader;
DROP ROLE IF EXISTS migration_app_writer;
DROP ROLE IF EXISTS migration_app_owner;

CREATE ROLE migration_app_owner LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE migration_app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SCHEMA IF NOT EXISTS migration_lab;

CREATE TABLE migration_lab.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(80) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    date_of_birth DATE,
    preferred_language VARCHAR(12) NOT NULL DEFAULT 'en',
    marketing_opt_in BOOLEAN NOT NULL DEFAULT FALSE,
    account_status VARCHAR(30) NOT NULL DEFAULT 'active',
    lifetime_value NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    loyalty_points INTEGER NOT NULL DEFAULT 0,
    metadata_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE migration_lab.addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    address_type VARCHAR(30) NOT NULL DEFAULT 'primary',
    recipient_name VARCHAR(200) NOT NULL,
    address_line_one VARCHAR(200) NOT NULL,
    address_line_two VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    state_region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_lab.customers (customer_id)
        ON DELETE CASCADE
);

CREATE TABLE migration_lab.products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(240) NOT NULL,
    product_description TEXT,
    category_name VARCHAR(120) NOT NULL,
    unit_price NUMERIC(18,2) NOT NULL,
    cost_price NUMERIC(18,2),
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    inventory_quantity INTEGER NOT NULL DEFAULT 0,
    reorder_level INTEGER NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    discontinued_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE migration_lab.orders (
    order_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    shipping_address_id BIGINT,
    billing_address_id BIGINT,
    order_number VARCHAR(60) NOT NULL UNIQUE,
    order_status VARCHAR(40) NOT NULL DEFAULT 'pending',
    payment_status VARCHAR(40) NOT NULL DEFAULT 'unpaid',
    fulfillment_status VARCHAR(40) NOT NULL DEFAULT 'unfulfilled',
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    customer_note TEXT,
    internal_note TEXT,
    placed_at TIMESTAMP WITH TIME ZONE,
    fulfilled_at TIMESTAMP WITH TIME ZONE,
    cancelled_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_lab.customers (customer_id)
        ON DELETE RESTRICT,
    CONSTRAINT orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES migration_lab.addresses (address_id)
        ON DELETE RESTRICT,
    CONSTRAINT orders_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES migration_lab.addresses (address_id)
        ON DELETE RESTRICT
);

CREATE TABLE migration_lab.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    sku_snapshot VARCHAR(80) NOT NULL,
    product_name_snapshot VARCHAR(240) NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(18,2) NOT NULL,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(18,2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id)
        REFERENCES migration_lab.orders (order_id)
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id)
        REFERENCES migration_lab.products (product_id)
        ON DELETE RESTRICT
);

CREATE TABLE migration_lab.payments (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    customer_id BIGINT NOT NULL,
    payment_reference VARCHAR(120) NOT NULL UNIQUE,
    provider_name VARCHAR(80) NOT NULL,
    provider_transaction_id VARCHAR(180),
    payment_method VARCHAR(50) NOT NULL,
    payment_status VARCHAR(40) NOT NULL DEFAULT 'created',
    amount NUMERIC(18,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    failure_code VARCHAR(80),
    failure_message TEXT,
    processed_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_order_fk
        FOREIGN KEY (order_id)
        REFERENCES migration_lab.orders (order_id)
        ON DELETE CASCADE,
    CONSTRAINT payments_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_lab.customers (customer_id)
        ON DELETE RESTRICT
);

CREATE TABLE migration_lab.shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    shipping_address_id BIGINT NOT NULL,
    tracking_number VARCHAR(160) UNIQUE,
    carrier_name VARCHAR(100),
    service_level VARCHAR(100),
    shipment_status VARCHAR(40) NOT NULL DEFAULT 'ready',
    package_count INTEGER NOT NULL DEFAULT 1,
    total_weight NUMERIC(16,3),
    weight_unit VARCHAR(12) NOT NULL DEFAULT 'kg',
    shipped_at TIMESTAMP WITH TIME ZONE,
    delivered_at TIMESTAMP WITH TIME ZONE,
    estimated_delivery_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_order_fk
        FOREIGN KEY (order_id)
        REFERENCES migration_lab.orders (order_id)
        ON DELETE CASCADE,
    CONSTRAINT shipments_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES migration_lab.addresses (address_id)
        ON DELETE RESTRICT
);

CREATE TABLE migration_lab.support_tickets (
    ticket_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL,
    order_id BIGINT,
    ticket_number VARCHAR(80) NOT NULL UNIQUE,
    subject VARCHAR(240) NOT NULL,
    description TEXT NOT NULL,
    priority VARCHAR(30) NOT NULL DEFAULT 'normal',
    ticket_status VARCHAR(30) NOT NULL DEFAULT 'open',
    assigned_team VARCHAR(100),
    assigned_agent VARCHAR(160),
    resolution_summary TEXT,
    first_response_at TIMESTAMP WITH TIME ZONE,
    resolved_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT support_tickets_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES migration_lab.customers (customer_id)
        ON DELETE CASCADE,
    CONSTRAINT support_tickets_order_fk
        FOREIGN KEY (order_id)
        REFERENCES migration_lab.orders (order_id)
        ON DELETE RESTRICT
);

CREATE TABLE migration_lab.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    entity_name VARCHAR(120) NOT NULL,
    entity_identifier VARCHAR(200) NOT NULL,
    action_name VARCHAR(80) NOT NULL,
    actor_name VARCHAR(160) NOT NULL,
    source_application VARCHAR(160),
    request_identifier VARCHAR(160),
    old_values TEXT,
    new_values TEXT,
    event_message TEXT,
    event_time TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX customers_status_idx
    ON migration_lab.customers (account_status, created_at);

CREATE INDEX addresses_customer_type_idx
    ON migration_lab.addresses (customer_id, address_type);

CREATE INDEX products_category_active_idx
    ON migration_lab.products (category_name, is_active);

CREATE INDEX orders_customer_created_idx
    ON migration_lab.orders (customer_id, created_at DESC);

CREATE INDEX orders_status_created_idx
    ON migration_lab.orders (order_status, created_at DESC);

CREATE INDEX order_items_order_idx
    ON migration_lab.order_items (order_id);

CREATE INDEX payments_order_status_idx
    ON migration_lab.payments (order_id, payment_status);

CREATE INDEX shipments_order_status_idx
    ON migration_lab.shipments (order_id, shipment_status);

CREATE INDEX support_tickets_customer_status_idx
    ON migration_lab.support_tickets (customer_id, ticket_status);

CREATE INDEX support_tickets_priority_created_idx
    ON migration_lab.support_tickets (priority, created_at);

CREATE INDEX audit_log_entity_time_idx
    ON migration_lab.audit_log (entity_name, entity_identifier, event_time DESC);

GRANT USAGE ON SCHEMA migration_lab
    TO migration_app_owner;

GRANT USAGE ON SCHEMA migration_lab
    TO migration_app_writer;

GRANT USAGE ON SCHEMA migration_lab
    TO migration_app_reader;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA migration_lab
    TO migration_app_owner;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA migration_lab
    TO migration_app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE ON migration_lab.customers
    TO migration_app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON migration_lab.addresses
    TO migration_app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON migration_lab.products
    TO migration_app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON migration_lab.orders
    TO migration_app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON migration_lab.order_items
    TO migration_app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON migration_lab.payments
    TO migration_app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON migration_lab.shipments
    TO migration_app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON migration_lab.support_tickets
    TO migration_app_writer;

GRANT INSERT ON migration_lab.audit_log
    TO migration_app_writer;

GRANT SELECT ON migration_lab.customers
    TO migration_app_reader;

GRANT SELECT ON migration_lab.addresses
    TO migration_app_reader;

GRANT SELECT ON migration_lab.products
    TO migration_app_reader;

GRANT SELECT ON migration_lab.orders
    TO migration_app_reader;

GRANT SELECT ON migration_lab.order_items
    TO migration_app_reader;

GRANT SELECT ON migration_lab.payments
    TO migration_app_reader;

GRANT SELECT ON migration_lab.shipments
    TO migration_app_reader;

GRANT SELECT ON migration_lab.support_tickets
    TO migration_app_reader;

GRANT SELECT ON migration_lab.audit_log
    TO migration_app_reader;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA migration_lab
    TO migration_app_writer;

ALTER TABLE migration_lab.customers
    OWNER TO migration_app_owner;

ALTER TABLE migration_lab.addresses
    OWNER TO migration_app_owner;

ALTER TABLE migration_lab.products
    OWNER TO migration_app_owner;

ALTER TABLE migration_lab.orders
    OWNER TO migration_app_owner;

ALTER TABLE migration_lab.order_items
    OWNER TO migration_app_owner;

ALTER TABLE migration_lab.payments
    OWNER TO migration_app_owner;

ALTER TABLE migration_lab.shipments
    OWNER TO migration_app_owner;

ALTER TABLE migration_lab.support_tickets
    OWNER TO migration_app_owner;

ALTER TABLE migration_lab.audit_log
    OWNER TO migration_app_owner;