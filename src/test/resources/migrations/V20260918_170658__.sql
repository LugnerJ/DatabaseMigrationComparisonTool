DROP VIEW IF EXISTS customer_order_summary;
DROP VIEW IF EXISTS product_inventory_summary;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS support_tickets;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customer_profiles;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS app_settings;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner NOLOGIN;
CREATE USER app_writer PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_settings (
    setting_id bigserial PRIMARY KEY,
    setting_key varchar(150) NOT NULL UNIQUE,
    setting_value text NOT NULL,
    is_sensitive boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customers (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(100) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    status varchar(30) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamp with time zone,
    CONSTRAINT customers_status_allowed
        CHECK (status IN ('active', 'inactive', 'suspended', 'deleted')),
    CONSTRAINT customers_email_nonempty
        CHECK (length(btrim(email)) > 5)
);

CREATE TABLE customer_profiles (
    profile_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL UNIQUE REFERENCES customers(customer_id),
    address_line_one varchar(200),
    address_line_two varchar(200),
    city varchar(120),
    region varchar(120),
    postal_code varchar(30),
    country_code char(2) NOT NULL DEFAULT 'US',
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    preferences jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_profiles_country_code
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT customer_profiles_currency_code
        CHECK (preferred_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE products (
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(200) NOT NULL,
    description text,
    category varchar(100) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(6,4) NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_unit_price_positive
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 1)
);

CREATE TABLE inventory (
    inventory_id bigserial PRIMARY KEY,
    product_id bigint NOT NULL UNIQUE REFERENCES products(product_id),
    warehouse_code varchar(40) NOT NULL,
    quantity_on_hand integer NOT NULL DEFAULT 0,
    quantity_reserved integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    last_restocked_at timestamp with time zone,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_quantity_on_hand_valid
        CHECK (quantity_on_hand >= 0),
    CONSTRAINT inventory_quantity_reserved_valid
        CHECK (quantity_reserved >= 0),
    CONSTRAINT inventory_reorder_level_valid
        CHECK (reorder_level >= 0),
    CONSTRAINT inventory_reserved_not_exceeding_stock
        CHECK (quantity_reserved <= quantity_on_hand)
);

CREATE TABLE orders (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id),
    order_number varchar(40) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    tax_total numeric(14,2) NOT NULL DEFAULT 0,
    shipping_total numeric(14,2) NOT NULL DEFAULT 0,
    discount_total numeric(14,2) NOT NULL DEFAULT 0,
    grand_total numeric(14,2) NOT NULL DEFAULT 0,
    billing_details jsonb NOT NULL DEFAULT '{}'::jsonb,
    shipping_details jsonb NOT NULL DEFAULT '{}'::jsonb,
    placed_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamp with time zone,
    cancelled_at timestamp with time zone,
    CONSTRAINT orders_status_allowed
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT orders_currency_code_valid
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT orders_subtotal_valid
        CHECK (subtotal >= 0),
    CONSTRAINT orders_tax_total_valid
        CHECK (tax_total >= 0),
    CONSTRAINT orders_shipping_total_valid
        CHECK (shipping_total >= 0),
    CONSTRAINT orders_discount_total_valid
        CHECK (discount_total >= 0),
    CONSTRAINT orders_grand_total_valid
        CHECK (grand_total >= 0)
);

CREATE TABLE order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id),
    product_id bigint NOT NULL REFERENCES products(product_id),
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    line_discount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    item_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_line_discount_valid
        CHECK (line_discount >= 0),
    CONSTRAINT order_items_line_total_valid
        CHECK (line_total >= 0),
    CONSTRAINT order_items_order_product_unique
        UNIQUE (order_id, product_id)
);

CREATE TABLE payments (
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id),
    payment_reference varchar(120) NOT NULL UNIQUE,
    payment_provider varchar(60) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'pending',
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_response jsonb NOT NULL DEFAULT '{}'::jsonb,
    processed_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_status_allowed
        CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payments_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payments_currency_code_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE shipments (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id),
    tracking_number varchar(160) UNIQUE,
    carrier_name varchar(100),
    shipment_status varchar(30) NOT NULL DEFAULT 'preparing',
    destination_details jsonb NOT NULL DEFAULT '{}'::jsonb,
    shipped_at timestamp with time zone,
    delivered_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_status_allowed
        CHECK (shipment_status IN ('preparing', 'in_transit', 'delivered', 'returned', 'lost'))
);

CREATE TABLE support_tickets (
    ticket_id bigserial PRIMARY KEY,
    customer_id bigint REFERENCES customers(customer_id),
    order_id bigint REFERENCES orders(order_id),
    ticket_number varchar(50) NOT NULL UNIQUE,
    subject varchar(200) NOT NULL,
    ticket_status varchar(30) NOT NULL DEFAULT 'open',
    priority varchar(20) NOT NULL DEFAULT 'normal',
    description text NOT NULL,
    assigned_team varchar(100),
    resolution text,
    opened_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    resolved_at timestamp with time zone,
    CONSTRAINT support_tickets_status_allowed
        CHECK (ticket_status IN ('open', 'pending', 'resolved', 'closed')),
    CONSTRAINT support_tickets_priority_allowed
        CHECK (priority IN ('low', 'normal', 'high', 'urgent')),
    CONSTRAINT support_tickets_customer_or_order
        CHECK (customer_id IS NOT NULL OR order_id IS NOT NULL)
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    event_time timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name varchar(150) NOT NULL,
    event_type varchar(100) NOT NULL,
    entity_name varchar(100) NOT NULL,
    entity_identifier varchar(150),
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    source_ip varchar(64),
    correlation_identifier varchar(120)
);

CREATE INDEX customers_status_idx
    ON customers (status);

CREATE INDEX customers_registered_at_idx
    ON customers (registered_at);

CREATE INDEX products_category_active_idx
    ON products (category, is_active);

CREATE INDEX inventory_warehouse_code_idx
    ON inventory (warehouse_code);

CREATE INDEX orders_customer_status_idx
    ON orders (customer_id, order_status);

CREATE INDEX orders_placed_at_idx
    ON orders (placed_at);

CREATE INDEX order_items_product_id_idx
    ON order_items (product_id);

CREATE INDEX payments_order_status_idx
    ON payments (order_id, payment_status);

CREATE INDEX shipments_order_status_idx
    ON shipments (order_id, shipment_status);

CREATE INDEX support_tickets_status_priority_idx
    ON support_tickets (ticket_status, priority);

CREATE INDEX audit_events_entity_time_idx
    ON audit_events (entity_name, event_time);

CREATE VIEW customer_order_summary AS
SELECT
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email,
    count(o.order_id) AS order_count,
    coalesce(sum(o.grand_total), 0::numeric) AS lifetime_value,
    max(o.placed_at) AS most_recent_order_at
FROM customers AS c
LEFT JOIN orders AS o
    ON o.customer_id = c.customer_id
   AND o.order_status <> 'cancelled'
GROUP BY
    c.customer_id,
    c.external_reference,
    c.first_name,
    c.last_name,
    c.email;

CREATE VIEW product_inventory_summary AS
SELECT
    p.product_id,
    p.sku,
    p.product_name,
    p.category,
    p.unit_price,
    p.is_active,
    coalesce(i.warehouse_code, 'UNASSIGNED') AS warehouse_code,
    coalesce(i.quantity_on_hand, 0) AS quantity_on_hand,
    coalesce(i.quantity_reserved, 0) AS quantity_reserved,
    coalesce(i.quantity_on_hand, 0) - coalesce(i.quantity_reserved, 0) AS quantity_available
FROM products AS p
LEFT JOIN inventory AS i
    ON i.product_id = p.product_id;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

GRANT ALL PRIVILEGES ON TABLE app_settings TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customers TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customer_profiles TO app_owner;
GRANT ALL PRIVILEGES ON TABLE products TO app_owner;
GRANT ALL PRIVILEGES ON TABLE inventory TO app_owner;
GRANT ALL PRIVILEGES ON TABLE orders TO app_owner;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_owner;
GRANT ALL PRIVILEGES ON TABLE payments TO app_owner;
GRANT ALL PRIVILEGES ON TABLE shipments TO app_owner;
GRANT ALL PRIVILEGES ON TABLE support_tickets TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_profiles TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE inventory TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE payments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE support_tickets TO app_writer;
GRANT INSERT ON TABLE audit_events TO app_writer;
GRANT SELECT ON TABLE app_settings TO app_writer;

GRANT SELECT ON TABLE customers TO app_reader;
GRANT SELECT ON TABLE customer_profiles TO app_reader;
GRANT SELECT ON TABLE products TO app_reader;
GRANT SELECT ON TABLE inventory TO app_reader;
GRANT SELECT ON TABLE orders TO app_reader;
GRANT SELECT ON TABLE order_items TO app_reader;
GRANT SELECT ON TABLE payments TO app_reader;
GRANT SELECT ON TABLE shipments TO app_reader;
GRANT SELECT ON TABLE support_tickets TO app_reader;
GRANT SELECT ON TABLE audit_events TO app_reader;
GRANT SELECT ON TABLE customer_order_summary TO app_reader;
GRANT SELECT ON TABLE product_inventory_summary TO app_reader;

GRANT USAGE, SELECT ON SEQUENCE app_settings_setting_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customers_customer_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE customer_profiles_profile_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE inventory_inventory_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE payments_payment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE shipments_shipment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE support_tickets_ticket_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO app_writer;

GRANT SELECT ON SEQUENCE customers_customer_id_seq TO app_reader;
GRANT SELECT ON SEQUENCE products_product_id_seq TO app_reader;
GRANT SELECT ON SEQUENCE orders_order_id_seq TO app_reader;

REVOKE ALL PRIVILEGES ON TABLE app_settings FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer_profiles FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE products FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE inventory FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE orders FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE order_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE payments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipments FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE support_tickets FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_events FROM PUBLIC;

ALTER TABLE app_settings OWNER TO app_owner;
ALTER TABLE customers OWNER TO app_owner;
ALTER TABLE customer_profiles OWNER TO app_owner;
ALTER TABLE products OWNER TO app_owner;
ALTER TABLE inventory OWNER TO app_owner;
ALTER TABLE orders OWNER TO app_owner;
ALTER TABLE order_items OWNER TO app_owner;
ALTER TABLE payments OWNER TO app_owner;
ALTER TABLE shipments OWNER TO app_owner;
ALTER TABLE support_tickets OWNER TO app_owner;
ALTER TABLE audit_events OWNER TO app_owner;