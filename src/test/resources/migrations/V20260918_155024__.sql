DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS shipment_tracking;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS sales_orders;
DROP TABLE IF EXISTS product_categories;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;
DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS fulfillment_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS application_owner;

CREATE ROLE application_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE fulfillment_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE customers (
    customer_id BIGSERIAL PRIMARY KEY,
    external_reference VARCHAR(80) NOT NULL UNIQUE,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(320) NOT NULL UNIQUE,
    phone_number VARCHAR(40),
    birth_date DATE,
    preferred_locale VARCHAR(20) NOT NULL DEFAULT 'en-US',
    marketing_consent BOOLEAN NOT NULL DEFAULT FALSE,
    loyalty_points INTEGER NOT NULL DEFAULT 0 CHECK (loyalty_points >= 0),
    account_status VARCHAR(20) NOT NULL DEFAULT 'active'
        CHECK (account_status IN ('active', 'suspended', 'closed')),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_email_not_blank CHECK (length(trim(email)) > 3),
    CONSTRAINT customers_name_not_blank CHECK (length(trim(first_name)) > 0 AND length(trim(last_name)) > 0)
);

CREATE TABLE customer_addresses (
    address_id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    address_type VARCHAR(20) NOT NULL
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    recipient_name VARCHAR(200) NOT NULL,
    address_line_one VARCHAR(200) NOT NULL,
    address_line_two VARCHAR(200),
    city VARCHAR(120) NOT NULL,
    region VARCHAR(120),
    postal_code VARCHAR(30) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_country_code_valid CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT customer_addresses_recipient_not_blank CHECK (length(trim(recipient_name)) > 0)
);

CREATE TABLE categories (
    category_id BIGSERIAL PRIMARY KEY,
    parent_category_id BIGINT REFERENCES categories(category_id),
    category_name VARCHAR(150) NOT NULL UNIQUE,
    category_description TEXT,
    display_order INTEGER NOT NULL DEFAULT 0 CHECK (display_order >= 0),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_name_not_blank CHECK (length(trim(category_name)) > 0)
);

CREATE TABLE products (
    product_id BIGSERIAL PRIMARY KEY,
    sku VARCHAR(80) NOT NULL UNIQUE,
    product_name VARCHAR(200) NOT NULL,
    product_description TEXT,
    category_id BIGINT REFERENCES categories(category_id),
    unit_price NUMERIC(14,2) NOT NULL CHECK (unit_price >= 0),
    cost_price NUMERIC(14,2) NOT NULL CHECK (cost_price >= 0),
    tax_rate NUMERIC(6,3) NOT NULL DEFAULT 0 CHECK (tax_rate >= 0 AND tax_rate <= 100),
    inventory_quantity INTEGER NOT NULL DEFAULT 0 CHECK (inventory_quantity >= 0),
    reorder_threshold INTEGER NOT NULL DEFAULT 0 CHECK (reorder_threshold >= 0),
    weight_grams INTEGER CHECK (weight_grams IS NULL OR weight_grams > 0),
    product_status VARCHAR(20) NOT NULL DEFAULT 'active'
        CHECK (product_status IN ('active', 'inactive', 'discontinued')),
    attributes JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_name_not_blank CHECK (length(trim(product_name)) > 0),
    CONSTRAINT products_cost_not_above_price CHECK (cost_price <= unit_price)
);

CREATE TABLE product_categories (
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    category_id BIGINT NOT NULL REFERENCES categories(category_id),
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, category_id)
);

CREATE TABLE sales_orders (
    order_id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(40) NOT NULL UNIQUE,
    customer_id BIGINT NOT NULL REFERENCES customers(customer_id),
    billing_address_id BIGINT REFERENCES customer_addresses(address_id),
    shipping_address_id BIGINT REFERENCES customer_addresses(address_id),
    order_status VARCHAR(25) NOT NULL DEFAULT 'pending'
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (subtotal >= 0),
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (discount_amount >= 0),
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (tax_amount >= 0),
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (shipping_amount >= 0),
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (total_amount >= 0),
    customer_notes TEXT,
    internal_notes TEXT,
    ordered_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    confirmed_at TIMESTAMPTZ,
    completed_at TIMESTAMPTZ,
    CONSTRAINT sales_orders_currency_valid CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT sales_orders_total_consistent CHECK (
        total_amount = subtotal - discount_amount + tax_amount + shipping_amount
    ),
    CONSTRAINT sales_orders_discount_not_above_subtotal CHECK (discount_amount <= subtotal)
);

CREATE TABLE order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES sales_orders(order_id),
    product_id BIGINT NOT NULL REFERENCES products(product_id),
    item_sequence INTEGER NOT NULL CHECK (item_sequence > 0),
    sku_snapshot VARCHAR(80) NOT NULL,
    product_name_snapshot VARCHAR(200) NOT NULL,
    quantity INTEGER NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(14,2) NOT NULL CHECK (unit_price >= 0),
    tax_rate NUMERIC(6,3) NOT NULL DEFAULT 0 CHECK (tax_rate >= 0 AND tax_rate <= 100),
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (discount_amount >= 0),
    line_subtotal NUMERIC(14,2) NOT NULL CHECK (line_subtotal >= 0),
    line_tax NUMERIC(14,2) NOT NULL CHECK (line_tax >= 0),
    line_total NUMERIC(14,2) NOT NULL CHECK (line_total >= 0),
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_unique_sequence UNIQUE (order_id, item_sequence),
    CONSTRAINT order_items_line_total_consistent CHECK (
        line_total = line_subtotal - discount_amount + line_tax
    ),
    CONSTRAINT order_items_discount_not_above_subtotal CHECK (discount_amount <= line_subtotal)
);

CREATE TABLE payments (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES sales_orders(order_id),
    payment_reference VARCHAR(120) NOT NULL UNIQUE,
    payment_method VARCHAR(25) NOT NULL
        CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'cash', 'other')),
    payment_status VARCHAR(20) NOT NULL DEFAULT 'authorized'
        CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    amount NUMERIC(14,2) NOT NULL CHECK (amount > 0),
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    provider_name VARCHAR(100),
    provider_response JSON,
    authorized_at TIMESTAMPTZ,
    captured_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_currency_valid CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES sales_orders(order_id),
    shipping_address_id BIGINT REFERENCES customer_addresses(address_id),
    carrier_name VARCHAR(100),
    service_level VARCHAR(80),
    tracking_number VARCHAR(150) UNIQUE,
    shipment_status VARCHAR(25) NOT NULL DEFAULT 'pending'
        CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'in_transit', 'delivered', 'returned')),
    package_count INTEGER NOT NULL DEFAULT 1 CHECK (package_count > 0),
    shipping_cost NUMERIC(14,2) NOT NULL DEFAULT 0 CHECK (shipping_cost >= 0),
    shipped_at TIMESTAMPTZ,
    estimated_delivery_date DATE,
    delivered_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_delivery_order CHECK (
        delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at
    )
);

CREATE TABLE shipment_tracking (
    tracking_event_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL REFERENCES shipments(shipment_id),
    event_code VARCHAR(40) NOT NULL,
    event_description TEXT,
    facility_name VARCHAR(200),
    event_city VARCHAR(120),
    event_region VARCHAR(120),
    event_country_code CHAR(2),
    occurred_at TIMESTAMPTZ NOT NULL,
    recorded_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_tracking_country_valid CHECK (
        event_country_code IS NULL OR event_country_code ~ '^[A-Z]{2}$'
    )
);

CREATE TABLE audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    entity_name VARCHAR(100) NOT NULL,
    entity_identifier VARCHAR(120) NOT NULL,
    action_name VARCHAR(40) NOT NULL
        CHECK (action_name IN ('insert', 'update', 'delete', 'login', 'export')),
    actor_name VARCHAR(150) NOT NULL,
    request_identifier VARCHAR(120),
    event_payload JSON,
    event_occurred_at TIMESTAMPTZ NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_entity_name_not_blank CHECK (length(trim(entity_name)) > 0),
    CONSTRAINT audit_events_actor_name_not_blank CHECK (length(trim(actor_name)) > 0)
);

CREATE INDEX customers_status_created_idx
    ON customers (account_status, created_at);

CREATE INDEX customer_addresses_customer_type_idx
    ON customer_addresses (customer_id, address_type);

CREATE INDEX categories_parent_active_idx
    ON categories (parent_category_id, is_active);

CREATE INDEX products_category_status_idx
    ON products (category_id, product_status);

CREATE INDEX products_inventory_reorder_idx
    ON products (inventory_quantity, reorder_threshold);

CREATE INDEX sales_orders_customer_status_idx
    ON sales_orders (customer_id, order_status, ordered_at);

CREATE INDEX sales_orders_ordered_at_idx
    ON sales_orders (ordered_at);

CREATE INDEX order_items_product_idx
    ON order_items (product_id);

CREATE INDEX payments_order_status_idx
    ON payments (order_id, payment_status);

CREATE INDEX shipments_order_status_idx
    ON shipments (order_id, shipment_status);

CREATE INDEX shipment_tracking_shipment_occurred_idx
    ON shipment_tracking (shipment_id, occurred_at);

CREATE INDEX audit_events_entity_time_idx
    ON audit_events (entity_name, entity_identifier, event_occurred_at);

REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE customer_addresses FROM PUBLIC;
REVOKE ALL ON TABLE categories FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE product_categories FROM PUBLIC;
REVOKE ALL ON TABLE sales_orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE payments FROM PUBLIC;
REVOKE ALL ON TABLE shipments FROM PUBLIC;
REVOKE ALL ON TABLE shipment_tracking FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

GRANT ALL PRIVILEGES ON TABLE customers TO application_owner;
GRANT ALL PRIVILEGES ON TABLE customer_addresses TO application_owner;
GRANT ALL PRIVILEGES ON TABLE categories TO application_owner;
GRANT ALL PRIVILEGES ON TABLE products TO application_owner;
GRANT ALL PRIVILEGES ON TABLE product_categories TO application_owner;
GRANT ALL PRIVILEGES ON TABLE sales_orders TO application_owner;
GRANT ALL PRIVILEGES ON TABLE order_items TO application_owner;
GRANT ALL PRIVILEGES ON TABLE payments TO application_owner;
GRANT ALL PRIVILEGES ON TABLE shipments TO application_owner;
GRANT ALL PRIVILEGES ON TABLE shipment_tracking TO application_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO application_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_addresses TO application_user;
GRANT SELECT ON TABLE categories TO application_user;
GRANT SELECT ON TABLE products TO application_user;
GRANT SELECT ON TABLE product_categories TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE sales_orders TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO application_user;
GRANT SELECT, INSERT ON TABLE payments TO application_user;
GRANT SELECT ON TABLE shipments TO application_user;

GRANT SELECT ON TABLE products TO fulfillment_user;
GRANT SELECT ON TABLE product_categories TO fulfillment_user;
GRANT SELECT ON TABLE sales_orders TO fulfillment_user;
GRANT SELECT ON TABLE order_items TO fulfillment_user;
GRANT SELECT, INSERT, UPDATE ON TABLE shipments TO fulfillment_user;
GRANT SELECT, INSERT ON TABLE shipment_tracking TO fulfillment_user;
GRANT SELECT ON TABLE customer_addresses TO fulfillment_user;

GRANT SELECT ON TABLE customers TO reporting_user;
GRANT SELECT ON TABLE customer_addresses TO reporting_user;
GRANT SELECT ON TABLE categories TO reporting_user;
GRANT SELECT ON TABLE products TO reporting_user;
GRANT SELECT ON TABLE product_categories TO reporting_user;
GRANT SELECT ON TABLE sales_orders TO reporting_user;
GRANT SELECT ON TABLE order_items TO reporting_user;
GRANT SELECT ON TABLE payments TO reporting_user;
GRANT SELECT ON TABLE shipments TO reporting_user;
GRANT SELECT ON TABLE shipment_tracking TO reporting_user;
GRANT SELECT ON TABLE audit_events TO reporting_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_owner;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO fulfillment_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO reporting_user;

GRANT application_user TO fulfillment_user;
GRANT application_user TO reporting_user;

REVOKE INSERT, UPDATE, DELETE ON TABLE audit_events FROM application_user;
REVOKE INSERT, UPDATE, DELETE ON TABLE audit_events FROM fulfillment_user;
REVOKE INSERT, UPDATE, DELETE ON TABLE audit_events FROM reporting_user;