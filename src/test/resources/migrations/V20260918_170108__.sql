DROP VIEW IF EXISTS audit_events;
DROP VIEW IF EXISTS shipment_tracking;
DROP VIEW IF EXISTS payments;
DROP VIEW IF EXISTS order_items;
DROP VIEW IF EXISTS orders;
DROP VIEW IF EXISTS inventory_movements;
DROP VIEW IF EXISTS products;
DROP VIEW IF EXISTS categories;
DROP VIEW IF EXISTS addresses;
DROP VIEW IF EXISTS customers;

DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS shipment_tracking;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS inventory_movements;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS customers;

DROP SEQUENCE IF EXISTS audit_events_id_seq;
DROP SEQUENCE IF EXISTS shipment_tracking_id_seq;
DROP SEQUENCE IF EXISTS payments_id_seq;
DROP SEQUENCE IF EXISTS order_items_id_seq;
DROP SEQUENCE IF EXISTS orders_id_seq;
DROP SEQUENCE IF EXISTS inventory_movements_id_seq;
DROP SEQUENCE IF EXISTS products_id_seq;
DROP SEQUENCE IF EXISTS categories_id_seq;
DROP SEQUENCE IF EXISTS addresses_id_seq;
DROP SEQUENCE IF EXISTS customers_id_seq;

DROP USER IF EXISTS app_owner;
DROP USER IF EXISTS app_writer;
DROP USER IF EXISTS app_reader;

CREATE USER app_owner
    WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER app_writer
    WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER app_reader
    WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SEQUENCE customers_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE addresses_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE categories_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE products_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE inventory_movements_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE orders_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE order_items_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE payments_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE shipment_tracking_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE audit_events_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE TABLE customers (
    customer_id bigint NOT NULL DEFAULT nextval('customers_id_seq'),
    external_reference varchar(80) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(40),
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    lifetime_value numeric(18,2) NOT NULL DEFAULT 0.00,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT customers_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customers_external_reference_key UNIQUE (external_reference),
    CONSTRAINT customers_email_key UNIQUE (email),
    CONSTRAINT customers_status_allowed CHECK (
        customer_status IN ('active', 'inactive', 'suspended', 'archived')
    ),
    CONSTRAINT customers_lifetime_value_nonnegative CHECK (
        lifetime_value >= 0
    )
);

CREATE TABLE addresses (
    address_id bigint NOT NULL DEFAULT nextval('addresses_id_seq'),
    customer_id bigint NOT NULL,
    address_type varchar(20) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_1 varchar(240) NOT NULL,
    address_line_2 varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT addresses_pkey PRIMARY KEY (address_id),
    CONSTRAINT addresses_customer_fkey FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT addresses_type_allowed CHECK (
        address_type IN ('billing', 'shipping', 'other')
    ),
    CONSTRAINT addresses_country_code_format CHECK (
        country_code ~ '^[A-Z]{2}$'
    )
);

CREATE TABLE categories (
    category_id bigint NOT NULL DEFAULT nextval('categories_id_seq'),
    parent_category_id bigint,
    category_code varchar(60) NOT NULL,
    category_name varchar(160) NOT NULL,
    description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT categories_pkey PRIMARY KEY (category_id),
    CONSTRAINT categories_code_key UNIQUE (category_code),
    CONSTRAINT categories_parent_fkey FOREIGN KEY (parent_category_id)
        REFERENCES categories (category_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT categories_display_order_nonnegative CHECK (
        display_order >= 0
    )
);

CREATE TABLE products (
    product_id bigint NOT NULL DEFAULT nextval('products_id_seq'),
    category_id bigint NOT NULL,
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(18,2) NOT NULL,
    cost_price numeric(18,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    weight_grams numeric(12,3),
    product_status varchar(30) NOT NULL DEFAULT 'active',
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT products_pkey PRIMARY KEY (product_id),
    CONSTRAINT products_category_fkey FOREIGN KEY (category_id)
        REFERENCES categories (category_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT products_sku_key UNIQUE (sku),
    CONSTRAINT products_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_nonnegative CHECK (cost_price >= 0),
    CONSTRAINT products_tax_rate_valid CHECK (
        tax_rate >= 0 AND tax_rate <= 100
    ),
    CONSTRAINT products_weight_valid CHECK (
        weight_grams IS NULL OR weight_grams > 0
    ),
    CONSTRAINT products_status_allowed CHECK (
        product_status IN ('active', 'inactive', 'discontinued')
    )
);

CREATE TABLE inventory_movements (
    inventory_movement_id bigint NOT NULL DEFAULT nextval('inventory_movements_id_seq'),
    product_id bigint NOT NULL,
    movement_type varchar(30) NOT NULL,
    quantity integer NOT NULL,
    reference_code varchar(100),
    movement_reason text,
    occurred_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT inventory_movements_pkey PRIMARY KEY (inventory_movement_id),
    CONSTRAINT inventory_movements_product_fkey FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT inventory_movements_type_allowed CHECK (
        movement_type IN ('receipt', 'sale', 'return', 'adjustment', 'reservation')
    ),
    CONSTRAINT inventory_movements_quantity_nonzero CHECK (
        quantity <> 0
    )
);

CREATE TABLE orders (
    order_id bigint NOT NULL DEFAULT nextval('orders_id_seq'),
    customer_id bigint NOT NULL,
    billing_address_id bigint,
    shipping_address_id bigint,
    order_number varchar(50) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_total numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_total numeric(18,2) NOT NULL DEFAULT 0.00,
    shipping_total numeric(18,2) NOT NULL DEFAULT 0.00,
    grand_total numeric(18,2) NOT NULL DEFAULT 0.00,
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT orders_pkey PRIMARY KEY (order_id),
    CONSTRAINT orders_customer_fkey FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT orders_billing_address_fkey FOREIGN KEY (billing_address_id)
        REFERENCES addresses (address_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT orders_shipping_address_fkey FOREIGN KEY (shipping_address_id)
        REFERENCES addresses (address_id)
        ON UPDATE CASCADE
        ON DELETE SET NULL,
    CONSTRAINT orders_order_number_key UNIQUE (order_number),
    CONSTRAINT orders_status_allowed CHECK (
        order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled', 'refunded')
    ),
    CONSTRAINT orders_currency_format CHECK (
        currency_code ~ '^[A-Z]{3}$'
    ),
    CONSTRAINT orders_amounts_nonnegative CHECK (
        subtotal >= 0
        AND discount_total >= 0
        AND tax_total >= 0
        AND shipping_total >= 0
        AND grand_total >= 0
    )
);

CREATE TABLE order_items (
    order_item_id bigint NOT NULL DEFAULT nextval('order_items_id_seq'),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    item_description varchar(240) NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id),
    CONSTRAINT order_items_order_fkey FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fkey FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_items_quantity_positive CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_nonnegative CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_nonnegative CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_nonnegative CHECK (tax_amount >= 0),
    CONSTRAINT order_items_line_total_valid CHECK (
        line_total >= 0
    )
);

CREATE TABLE payments (
    payment_id bigint NOT NULL DEFAULT nextval('payments_id_seq'),
    order_id bigint NOT NULL,
    payment_reference varchar(120) NOT NULL,
    payment_method varchar(30) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'pending',
    amount numeric(18,2) NOT NULL,
    provider_name varchar(80),
    provider_response text,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT payments_pkey PRIMARY KEY (payment_id),
    CONSTRAINT payments_order_fkey FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT payments_reference_key UNIQUE (payment_reference),
    CONSTRAINT payments_method_allowed CHECK (
        payment_method IN ('card', 'bank_transfer', 'wallet', 'cash', 'gift_card')
    ),
    CONSTRAINT payments_status_allowed CHECK (
        payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded', 'voided')
    ),
    CONSTRAINT payments_amount_positive CHECK (
        amount > 0
    )
);

CREATE TABLE shipment_tracking (
    shipment_tracking_id bigint NOT NULL DEFAULT nextval('shipment_tracking_id_seq'),
    order_id bigint NOT NULL,
    carrier_name varchar(100) NOT NULL,
    tracking_number varchar(160) NOT NULL,
    shipment_status varchar(30) NOT NULL DEFAULT 'label_created',
    shipped_at timestamptz,
    delivered_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT shipment_tracking_pkey PRIMARY KEY (shipment_tracking_id),
    CONSTRAINT shipment_tracking_order_fkey FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    CONSTRAINT shipment_tracking_number_key UNIQUE (tracking_number),
    CONSTRAINT shipment_tracking_status_allowed CHECK (
        shipment_status IN ('label_created', 'in_transit', 'out_for_delivery', 'delivered', 'returned')
    ),
    CONSTRAINT shipment_tracking_delivery_order CHECK (
        delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at
    )
);

CREATE TABLE audit_events (
    audit_event_id bigint NOT NULL DEFAULT nextval('audit_events_id_seq'),
    entity_name varchar(120) NOT NULL,
    entity_identifier varchar(120) NOT NULL,
    event_type varchar(40) NOT NULL,
    actor_name varchar(160),
    event_payload text,
    occurred_at timestamptz NOT NULL DEFAULT clock_timestamp(),
    CONSTRAINT audit_events_pkey PRIMARY KEY (audit_event_id),
    CONSTRAINT audit_events_event_type_allowed CHECK (
        event_type IN ('insert', 'update', 'delete', 'login', 'logout', 'export', 'permission_change')
    )
);

CREATE INDEX customers_status_created_idx
    ON customers (customer_status, created_at);

CREATE INDEX addresses_customer_type_idx
    ON addresses (customer_id, address_type);

CREATE INDEX products_category_status_idx
    ON products (category_id, product_status);

CREATE INDEX inventory_movements_product_time_idx
    ON inventory_movements (product_id, occurred_at DESC);

CREATE INDEX orders_customer_created_idx
    ON orders (customer_id, created_at DESC);

CREATE INDEX orders_status_created_idx
    ON orders (order_status, created_at DESC);

CREATE INDEX order_items_order_product_idx
    ON order_items (order_id, product_id);

CREATE INDEX payments_order_status_idx
    ON payments (order_id, payment_status);

CREATE INDEX shipment_tracking_order_status_idx
    ON shipment_tracking (order_id, shipment_status);

CREATE INDEX audit_events_entity_time_idx
    ON audit_events (entity_name, entity_identifier, occurred_at DESC);

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_owner;

GRANT SELECT ON customers, addresses, categories, products, inventory_movements, orders, order_items, payments, shipment_tracking, audit_events TO app_reader;

GRANT SELECT, INSERT, UPDATE ON customers, addresses, categories, products, inventory_movements, orders, order_items, payments, shipment_tracking TO app_writer;
GRANT SELECT, INSERT ON audit_events TO app_writer;

GRANT USAGE, SELECT ON customers_id_seq, addresses_id_seq, categories_id_seq, products_id_seq, inventory_movements_id_seq, orders_id_seq, order_items_id_seq, payments_id_seq, shipment_tracking_id_seq, audit_events_id_seq TO app_writer;

GRANT ALL PRIVILEGES ON customers, addresses, categories, products, inventory_movements, orders, order_items, payments, shipment_tracking, audit_events TO app_owner;
GRANT ALL PRIVILEGES ON customers_id_seq, addresses_id_seq, categories_id_seq, products_id_seq, inventory_movements_id_seq, orders_id_seq, order_items_id_seq, payments_id_seq, shipment_tracking_id_seq, audit_events_id_seq TO app_owner;

REVOKE INSERT, UPDATE, DELETE ON audit_events FROM app_reader;
REVOKE DELETE ON customers, addresses, categories, products, inventory_movements, orders, order_items, payments, shipment_tracking FROM app_reader;
REVOKE TRUNCATE ON customers, addresses, categories, products, inventory_movements, orders, order_items, payments, shipment_tracking, audit_events FROM app_writer;
REVOKE REFERENCES, TRIGGER ON customers, addresses, categories, products, inventory_movements, orders, order_items, payments, shipment_tracking, audit_events FROM app_reader;