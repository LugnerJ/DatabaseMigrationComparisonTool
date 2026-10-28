DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS customer_orders;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE ROLE app_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE customers (
    customer_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email_address varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    preferred_language varchar(12) NOT NULL DEFAULT 'en',
    marketing_consent boolean NOT NULL DEFAULT false,
    account_status varchar(24) NOT NULL DEFAULT 'active',
    registration_source varchar(48) NOT NULL DEFAULT 'web',
    loyalty_points integer NOT NULL DEFAULT 0,
    lifetime_value numeric(14,2) NOT NULL DEFAULT 0.00,
    last_login_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_status_valid CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT customers_points_nonnegative CHECK (loyalty_points >= 0),
    CONSTRAINT customers_value_nonnegative CHECK (lifetime_value >= 0)
);

CREATE TABLE customer_addresses (
    address_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id) ON DELETE CASCADE,
    address_type varchar(24) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_1 varchar(240) NOT NULL,
    address_line_2 varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_type_valid CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_addresses_country_valid CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE products (
    product_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sku varchar(64) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(120) NOT NULL,
    brand_name varchar(120),
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(6,4) NOT NULL DEFAULT 0.0000,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    is_active boolean NOT NULL DEFAULT true,
    weight_grams numeric(12,3),
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_valid CHECK (tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT products_weight_valid CHECK (weight_grams IS NULL OR weight_grams >= 0),
    CONSTRAINT products_currency_valid CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE product_inventory (
    inventory_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    product_id bigint NOT NULL UNIQUE REFERENCES products(product_id) ON DELETE CASCADE,
    warehouse_code varchar(32) NOT NULL,
    quantity_on_hand integer NOT NULL DEFAULT 0,
    quantity_reserved integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    reorder_quantity integer NOT NULL DEFAULT 0,
    last_counted_at timestamp with time zone,
    next_restock_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_on_hand_valid CHECK (quantity_on_hand >= 0),
    CONSTRAINT inventory_reserved_valid CHECK (quantity_reserved >= 0),
    CONSTRAINT inventory_reserved_available CHECK (quantity_reserved <= quantity_on_hand),
    CONSTRAINT inventory_threshold_valid CHECK (reorder_threshold >= 0),
    CONSTRAINT inventory_reorder_quantity_valid CHECK (reorder_quantity >= 0)
);

CREATE TABLE customer_orders (
    order_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id),
    billing_address_id bigint REFERENCES customer_addresses(address_id),
    shipping_address_id bigint REFERENCES customer_addresses(address_id),
    order_number varchar(48) NOT NULL UNIQUE,
    order_status varchar(32) NOT NULL DEFAULT 'pending',
    payment_status varchar(32) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(32) NOT NULL DEFAULT 'unfulfilled',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    placed_at timestamp with time zone,
    fulfilled_at timestamp with time zone,
    cancelled_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_status_valid CHECK (order_status IN ('pending', 'confirmed', 'cancelled', 'completed')),
    CONSTRAINT orders_payment_status_valid CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'refunded')),
    CONSTRAINT orders_fulfillment_status_valid CHECK (fulfillment_status IN ('unfulfilled', 'processing', 'shipped', 'delivered')),
    CONSTRAINT orders_amounts_nonnegative CHECK (
        subtotal_amount >= 0
        AND discount_amount >= 0
        AND shipping_amount >= 0
        AND tax_amount >= 0
        AND total_amount >= 0
    ),
    CONSTRAINT orders_currency_valid CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE order_items (
    order_item_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_orders(order_id) ON DELETE CASCADE,
    product_id bigint NOT NULL REFERENCES products(product_id),
    product_sku varchar(64) NOT NULL,
    product_name varchar(240) NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    line_total numeric(14,2) NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_quantity_valid CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_valid CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_valid CHECK (tax_amount >= 0),
    CONSTRAINT order_items_total_valid CHECK (line_total >= 0),
    CONSTRAINT order_items_order_product_unique UNIQUE (order_id, product_id)
);

CREATE TABLE shipments (
    shipment_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_orders(order_id) ON DELETE CASCADE,
    tracking_number varchar(120) UNIQUE,
    carrier_name varchar(80),
    shipment_status varchar(32) NOT NULL DEFAULT 'preparing',
    shipping_method varchar(64) NOT NULL,
    shipped_at timestamp with time zone,
    estimated_delivery_at timestamp with time zone,
    delivered_at timestamp with time zone,
    delivery_notes text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_status_valid CHECK (shipment_status IN ('preparing', 'in_transit', 'delivered', 'returned', 'lost'))
);

CREATE TABLE shipment_items (
    shipment_item_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipments(shipment_id) ON DELETE CASCADE,
    order_item_id bigint NOT NULL REFERENCES order_items(order_item_id),
    quantity integer NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_items_quantity_valid CHECK (quantity > 0),
    CONSTRAINT shipment_items_unique_item UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE payment_transactions (
    payment_transaction_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_orders(order_id),
    transaction_reference varchar(160) NOT NULL UNIQUE,
    provider_name varchar(80) NOT NULL,
    transaction_type varchar(32) NOT NULL,
    transaction_status varchar(32) NOT NULL,
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_response text,
    processed_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_type_valid CHECK (transaction_type IN ('authorization', 'capture', 'refund', 'void')),
    CONSTRAINT payments_status_valid CHECK (transaction_status IN ('pending', 'successful', 'failed', 'reversed')),
    CONSTRAINT payments_amount_valid CHECK (amount >= 0),
    CONSTRAINT payments_currency_valid CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE audit_events (
    audit_event_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    actor_role varchar(128) NOT NULL,
    entity_name varchar(128) NOT NULL,
    entity_identifier varchar(160) NOT NULL,
    event_action varchar(64) NOT NULL,
    event_summary text NOT NULL,
    source_ip_address varchar(64),
    correlation_reference varchar(160),
    event_metadata text,
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_action_valid CHECK (length(trim(event_action)) > 0),
    CONSTRAINT audit_entity_valid CHECK (length(trim(entity_name)) > 0)
);

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE customers TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customer_addresses TO app_owner;
GRANT ALL PRIVILEGES ON TABLE products TO app_owner;
GRANT ALL PRIVILEGES ON TABLE product_inventory TO app_owner;
GRANT ALL PRIVILEGES ON TABLE customer_orders TO app_owner;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_owner;
GRANT ALL PRIVILEGES ON TABLE shipments TO app_owner;
GRANT ALL PRIVILEGES ON TABLE shipment_items TO app_owner;
GRANT ALL PRIVILEGES ON TABLE payment_transactions TO app_owner;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE customers TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product_inventory TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipment_items TO app_writer;
GRANT SELECT, INSERT ON TABLE payment_transactions TO app_writer;
GRANT SELECT, INSERT ON TABLE audit_events TO app_writer;

GRANT SELECT ON TABLE customers TO app_readonly;
GRANT SELECT ON TABLE customer_addresses TO app_readonly;
GRANT SELECT ON TABLE products TO app_readonly;
GRANT SELECT ON TABLE product_inventory TO app_readonly;
GRANT SELECT ON TABLE customer_orders TO app_readonly;
GRANT SELECT ON TABLE order_items TO app_readonly;
GRANT SELECT ON TABLE shipments TO app_readonly;
GRANT SELECT ON TABLE shipment_items TO app_readonly;
GRANT SELECT ON TABLE payment_transactions TO app_readonly;
GRANT SELECT ON TABLE audit_events TO app_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_owner;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;