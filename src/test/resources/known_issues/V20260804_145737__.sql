DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product_tag;
DROP TABLE IF EXISTS warehouse_inventory;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS tag;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS customer;

DROP ROLE IF EXISTS ecommerce_readonly;
DROP ROLE IF EXISTS ecommerce_writer;
DROP ROLE IF EXISTS ecommerce_admin;

CREATE ROLE ecommerce_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE ecommerce_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE ecommerce_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE customer (
    customer_id bigint PRIMARY KEY,
    external_reference text NOT NULL UNIQUE,
    first_name text NOT NULL,
    last_name text NOT NULL,
    email text NOT NULL UNIQUE,
    phone_number text,
    preferred_currency character(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    account_status text NOT NULL DEFAULT 'active',
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_status_check
        CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT customer_currency_check
        CHECK (preferred_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE customer_address (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    address_type text NOT NULL,
    recipient_name text NOT NULL,
    address_line_one text NOT NULL,
    address_line_two text,
    city text NOT NULL,
    region text NOT NULL,
    postal_code text NOT NULL,
    country_code character(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_type_check
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_address_country_check
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE warehouse (
    warehouse_id bigint PRIMARY KEY,
    warehouse_code text NOT NULL UNIQUE,
    warehouse_name text NOT NULL,
    address_line_one text NOT NULL,
    address_line_two text,
    city text NOT NULL,
    region text NOT NULL,
    postal_code text NOT NULL,
    country_code character(2) NOT NULL,
    timezone_name text NOT NULL DEFAULT 'UTC',
    is_operational boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_country_check
        CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE tag (
    tag_id bigint PRIMARY KEY,
    tag_name text NOT NULL UNIQUE,
    normalized_name text NOT NULL UNIQUE,
    description text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tag_name_length_check
        CHECK (length(trim(tag_name)) BETWEEN 1 AND 120)
);

CREATE TABLE product (
    product_id bigint PRIMARY KEY,
    sku text NOT NULL UNIQUE,
    product_name text NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    cost_price numeric(14,2),
    tax_category text NOT NULL DEFAULT 'standard',
    product_status text NOT NULL DEFAULT 'draft',
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    available_from timestamptz,
    discontinued_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_price_check
        CHECK (
            unit_price >= 0
            AND (cost_price IS NULL OR cost_price >= 0)
        ),
    CONSTRAINT product_status_check
        CHECK (product_status IN ('draft', 'active', 'archived')),
    CONSTRAINT product_date_check
        CHECK (
            discontinued_at IS NULL
            OR available_from IS NULL
            OR discontinued_at >= available_from
        )
);

CREATE TABLE warehouse_inventory (
    warehouse_id bigint NOT NULL REFERENCES warehouse(warehouse_id),
    product_id bigint NOT NULL,
    quantity_on_hand integer NOT NULL DEFAULT 0,
    quantity_reserved integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    last_counted_at timestamptz,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (warehouse_id, product_id),
    CONSTRAINT inventory_quantity_check
        CHECK (
            quantity_on_hand >= 0
            AND quantity_reserved >= 0
        ),
    CONSTRAINT inventory_reservation_check
        CHECK (quantity_reserved <= quantity_on_hand),
    CONSTRAINT inventory_threshold_check
        CHECK (reorder_threshold >= 0)
);

CREATE TABLE product_tag (
    product_id bigint NOT NULL REFERENCES product(product_id),
    tag_id bigint NOT NULL REFERENCES tag(tag_id),
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, tag_id)
);

CREATE TABLE customer_order (
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer(customer_id),
    billing_address_id bigint REFERENCES customer_address(address_id),
    shipping_address_id bigint REFERENCES customer_address(address_id),
    order_number text NOT NULL UNIQUE,
    order_status text NOT NULL DEFAULT 'pending',
    currency_code character(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_status_check
        CHECK (
            order_status IN (
                'pending',
                'paid',
                'processing',
                'shipped',
                'completed',
                'cancelled'
            )
        ),
    CONSTRAINT order_currency_check
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT order_amounts_check
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        )
);

CREATE TABLE order_item (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order(order_id),
    product_id bigint NOT NULL REFERENCES product(product_id),
    sku_snapshot text NOT NULL,
    product_name_snapshot text NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    line_discount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_quantity_check
        CHECK (quantity > 0),
    CONSTRAINT order_item_amount_check
        CHECK (
            unit_price >= 0
            AND line_discount >= 0
            AND tax_amount >= 0
            AND line_total >= 0
        )
);

CREATE TABLE payment_transaction (
    payment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order(order_id),
    provider_name text NOT NULL,
    provider_transaction_id text NOT NULL UNIQUE,
    payment_method text NOT NULL,
    payment_status text NOT NULL DEFAULT 'authorized',
    amount numeric(14,2) NOT NULL,
    currency_code character(3) NOT NULL,
    provider_response jsonb NOT NULL DEFAULT '{}'::jsonb,
    authorized_at timestamptz,
    captured_at timestamptz,
    refunded_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_status_check
        CHECK (
            payment_status IN (
                'authorized',
                'captured',
                'failed',
                'partially_refunded',
                'refunded'
            )
        ),
    CONSTRAINT payment_method_check
        CHECK (
            payment_method IN (
                'card',
                'bank_transfer',
                'wallet',
                'cash'
            )
        ),
    CONSTRAINT payment_amount_check
        CHECK (amount > 0),
    CONSTRAINT payment_currency_check
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE shipment (
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order(order_id),
    warehouse_id bigint NOT NULL REFERENCES warehouse(warehouse_id),
    tracking_number text UNIQUE,
    carrier_name text,
    shipment_status text NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    estimated_delivery_date date,
    destination_country character(2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_status_check
        CHECK (
            shipment_status IN (
                'pending',
                'packed',
                'shipped',
                'in_transit',
                'delivered',
                'lost'
            )
        ),
    CONSTRAINT shipment_country_check
        CHECK (destination_country ~ '^[A-Z]{2}$'),
    CONSTRAINT shipment_date_check
        CHECK (
            delivered_at IS NULL
            OR shipped_at IS NULL
            OR delivered_at >= shipped_at
        )
);

CREATE TABLE shipment_item (
    shipment_id bigint NOT NULL REFERENCES shipment(shipment_id),
    order_item_id bigint NOT NULL REFERENCES order_item(order_item_id),
    quantity integer NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (shipment_id, order_item_id),
    CONSTRAINT shipment_item_quantity_check
        CHECK (quantity > 0)
);

CREATE TABLE audit_event (
    audit_event_id bigint PRIMARY KEY,
    entity_type text NOT NULL,
    entity_id bigint NOT NULL,
    event_name text NOT NULL,
    actor_identifier text NOT NULL,
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_entity_type_check
        CHECK (length(trim(entity_type)) > 0),
    CONSTRAINT audit_event_name_check
        CHECK (length(trim(event_name)) > 0)
);

CREATE INDEX customer_last_name_idx
    ON customer (last_name, first_name);

CREATE INDEX customer_address_customer_type_idx
    ON customer_address (customer_id, address_type, is_default);

CREATE INDEX warehouse_operational_idx
    ON warehouse (is_operational, country_code);

CREATE INDEX inventory_product_idx
    ON warehouse_inventory (product_id, quantity_on_hand);

CREATE INDEX product_status_price_idx
    ON product (product_status, unit_price);

CREATE INDEX product_attributes_gin_idx
    ON product USING gin (attributes);

CREATE INDEX product_tag_tag_idx
    ON product_tag (tag_id, product_id);

CREATE INDEX order_customer_status_idx
    ON customer_order (customer_id, order_status, created_at DESC);

CREATE INDEX order_created_status_idx
    ON customer_order (created_at DESC, order_status);

CREATE INDEX order_item_product_idx
    ON order_item (product_id, order_id);

CREATE INDEX payment_order_status_idx
    ON payment_transaction (order_id, payment_status, created_at DESC);

CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status);

CREATE INDEX shipment_tracking_idx
    ON shipment (tracking_number)
    WHERE tracking_number IS NOT NULL;

CREATE INDEX audit_entity_time_idx
    ON audit_event (entity_type, entity_id, occurred_at DESC);

CREATE INDEX audit_payload_gin_idx
    ON audit_event USING gin (event_payload);

GRANT USAGE ON SCHEMA public
    TO ecommerce_readonly;

GRANT USAGE ON SCHEMA public
    TO ecommerce_writer;

GRANT USAGE ON SCHEMA public
    TO ecommerce_admin;

GRANT SELECT
    ON customer,
       customer_address,
       warehouse,
       warehouse_inventory,
       tag,
       product,
       product_tag,
       customer_order,
       order_item,
       payment_transaction,
       shipment,
       shipment_item,
       audit_event
    TO ecommerce_readonly;

GRANT SELECT, INSERT, UPDATE
    ON customer,
       customer_address,
       warehouse,
       warehouse_inventory,
       tag,
       product,
       product_tag,
       customer_order,
       order_item,
       payment_transaction,
       shipment,
       shipment_item,
       audit_event
    TO ecommerce_writer;

GRANT SELECT, INSERT, UPDATE, DELETE, TRUNCATE, REFERENCES, TRIGGER
    ON customer,
       customer_address,
       warehouse,
       warehouse_inventory,
       tag,
       product,
       product_tag,
       customer_order,
       order_item,
       payment_transaction,
       shipment,
       shipment_item,
       audit_event
    TO ecommerce_admin;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO ecommerce_writer;

GRANT USAGE, SELECT, UPDATE
    ON ALL SEQUENCES IN SCHEMA public
    TO ecommerce_admin;