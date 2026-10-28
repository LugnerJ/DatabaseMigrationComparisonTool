DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS inventory_movements;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;
DROP SEQUENCE IF EXISTS audit_events_id_seq;
DROP SEQUENCE IF EXISTS payment_transactions_id_seq;
DROP SEQUENCE IF EXISTS shipment_items_id_seq;
DROP SEQUENCE IF EXISTS shipments_id_seq;
DROP SEQUENCE IF EXISTS order_items_id_seq;
DROP SEQUENCE IF EXISTS orders_id_seq;
DROP SEQUENCE IF EXISTS products_id_seq;
DROP SEQUENCE IF EXISTS inventory_movements_id_seq;
DROP SEQUENCE IF EXISTS warehouses_id_seq;
DROP SEQUENCE IF EXISTS customers_id_seq;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_reader NOLOGIN;
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SEQUENCE customers_id_seq
    AS bigint
    START WITH 1000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 50;

CREATE SEQUENCE warehouses_id_seq
    AS bigint
    START WITH 100
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 20;

CREATE SEQUENCE products_id_seq
    AS bigint
    START WITH 10000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE orders_id_seq
    AS bigint
    START WITH 100000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE order_items_id_seq
    AS bigint
    START WITH 500000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE shipments_id_seq
    AS bigint
    START WITH 200000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE shipment_items_id_seq
    AS bigint
    START WITH 800000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE inventory_movements_id_seq
    AS bigint
    START WITH 900000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE payment_transactions_id_seq
    AS bigint
    START WITH 700000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 100;

CREATE SEQUENCE audit_events_id_seq
    AS bigint
    START WITH 1000000
    INCREMENT BY 1
    MINVALUE 1
    NO MAXVALUE
    CACHE 200;

CREATE TABLE customers (
    customer_id bigint NOT NULL DEFAULT nextval('customers_id_seq'),
    external_reference varchar(80) NOT NULL,
    email varchar(320) NOT NULL,
    display_name varchar(200) NOT NULL,
    phone_number varchar(40),
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    marketing_consent boolean NOT NULL DEFAULT false,
    profile_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customers_external_reference_key UNIQUE (external_reference),
    CONSTRAINT customers_email_key UNIQUE (email),
    CONSTRAINT customers_status_check CHECK (customer_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT customers_currency_check CHECK (preferred_currency ~ '^[A-Z]{3}$')
);

CREATE TABLE warehouses (
    warehouse_id bigint NOT NULL DEFAULT nextval('warehouses_id_seq'),
    warehouse_code varchar(30) NOT NULL,
    warehouse_name varchar(160) NOT NULL,
    country_code char(2) NOT NULL,
    timezone_name varchar(80) NOT NULL DEFAULT 'UTC',
    capacity_units bigint NOT NULL DEFAULT 0,
    warehouse_status varchar(30) NOT NULL DEFAULT 'operational',
    metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouses_pkey PRIMARY KEY (warehouse_id),
    CONSTRAINT warehouses_code_key UNIQUE (warehouse_code),
    CONSTRAINT warehouses_capacity_check CHECK (capacity_units >= 0),
    CONSTRAINT warehouses_status_check CHECK (warehouse_status IN ('operational', 'maintenance', 'closed'))
);

CREATE TABLE products (
    product_id bigint NOT NULL DEFAULT nextval('products_id_seq'),
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    cost_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    product_status varchar(30) NOT NULL DEFAULT 'active',
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_pkey PRIMARY KEY (product_id),
    CONSTRAINT products_sku_key UNIQUE (sku),
    CONSTRAINT products_price_check CHECK (unit_price >= 0 AND cost_price >= 0),
    CONSTRAINT products_currency_check CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT products_status_check CHECK (product_status IN ('active', 'discontinued', 'draft'))
);

CREATE TABLE orders (
    order_id bigint NOT NULL DEFAULT nextval('orders_id_seq'),
    customer_id bigint NOT NULL,
    order_number varchar(50) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    billing_currency char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(16,2) NOT NULL DEFAULT 0,
    tax_amount numeric(16,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(16,2) NOT NULL DEFAULT 0,
    discount_amount numeric(16,2) NOT NULL DEFAULT 0,
    total_amount numeric(16,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_pkey PRIMARY KEY (order_id),
    CONSTRAINT orders_number_key UNIQUE (order_number),
    CONSTRAINT orders_customer_fkey FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE RESTRICT,
    CONSTRAINT orders_status_check CHECK (order_status IN ('pending', 'confirmed', 'processing', 'fulfilled', 'cancelled')),
    CONSTRAINT orders_amounts_check CHECK (subtotal_amount >= 0 AND tax_amount >= 0 AND shipping_amount >= 0 AND discount_amount >= 0 AND total_amount >= 0),
    CONSTRAINT orders_total_check CHECK (total_amount = subtotal_amount + tax_amount + shipping_amount - discount_amount)
);

CREATE TABLE order_items (
    order_item_id bigint NOT NULL DEFAULT nextval('order_items_id_seq'),
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(16,2) NOT NULL,
    item_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id),
    CONSTRAINT order_items_order_product_key UNIQUE (order_id, product_id),
    CONSTRAINT order_items_order_fkey FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE CASCADE,
    CONSTRAINT order_items_product_fkey FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE RESTRICT,
    CONSTRAINT order_items_quantity_check CHECK (quantity > 0),
    CONSTRAINT order_items_amount_check CHECK (unit_price >= 0 AND discount_amount >= 0 AND line_total >= 0)
);

CREATE TABLE shipments (
    shipment_id bigint NOT NULL DEFAULT nextval('shipments_id_seq'),
    order_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    tracking_number varchar(120),
    carrier_name varchar(100),
    shipment_status varchar(30) NOT NULL DEFAULT 'queued',
    shipped_at timestamptz,
    delivered_at timestamptz,
    destination_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_pkey PRIMARY KEY (shipment_id),
    CONSTRAINT shipments_tracking_key UNIQUE (tracking_number),
    CONSTRAINT shipments_order_fkey FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE RESTRICT,
    CONSTRAINT shipments_warehouse_fkey FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id) ON DELETE RESTRICT,
    CONSTRAINT shipments_status_check CHECK (shipment_status IN ('queued', 'packed', 'shipped', 'delivered', 'returned'))
);

CREATE TABLE shipment_items (
    shipment_item_id bigint NOT NULL DEFAULT nextval('shipment_items_id_seq'),
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    quantity integer NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_items_pkey PRIMARY KEY (shipment_item_id),
    CONSTRAINT shipment_items_shipment_item_key UNIQUE (shipment_id, order_item_id),
    CONSTRAINT shipment_items_shipment_fkey FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id) ON DELETE CASCADE,
    CONSTRAINT shipment_items_order_item_fkey FOREIGN KEY (order_item_id) REFERENCES order_items(order_item_id) ON DELETE RESTRICT,
    CONSTRAINT shipment_items_quantity_check CHECK (quantity > 0)
);

CREATE TABLE inventory_movements (
    movement_id bigint NOT NULL DEFAULT nextval('inventory_movements_id_seq'),
    warehouse_id bigint NOT NULL,
    product_id bigint NOT NULL,
    movement_type varchar(30) NOT NULL,
    quantity integer NOT NULL,
    reference_code varchar(100),
    movement_reason text,
    movement_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_movements_pkey PRIMARY KEY (movement_id),
    CONSTRAINT inventory_movements_warehouse_fkey FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id) ON DELETE RESTRICT,
    CONSTRAINT inventory_movements_product_fkey FOREIGN KEY (product_id) REFERENCES products(product_id) ON DELETE RESTRICT,
    CONSTRAINT inventory_movements_type_check CHECK (movement_type IN ('receipt', 'allocation', 'release', 'adjustment', 'transfer')),
    CONSTRAINT inventory_movements_quantity_check CHECK (quantity <> 0)
);

CREATE TABLE payment_transactions (
    transaction_id bigint NOT NULL DEFAULT nextval('payment_transactions_id_seq'),
    order_id bigint NOT NULL,
    transaction_reference varchar(120) NOT NULL,
    transaction_type varchar(30) NOT NULL,
    transaction_status varchar(30) NOT NULL DEFAULT 'initiated',
    amount numeric(16,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_name varchar(80),
    provider_response jsonb NOT NULL DEFAULT '{}'::jsonb,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_pkey PRIMARY KEY (transaction_id),
    CONSTRAINT payment_transactions_reference_key UNIQUE (transaction_reference),
    CONSTRAINT payment_transactions_order_fkey FOREIGN KEY (order_id) REFERENCES orders(order_id) ON DELETE RESTRICT,
    CONSTRAINT payment_transactions_type_check CHECK (transaction_type IN ('authorization', 'capture', 'refund', 'void')),
    CONSTRAINT payment_transactions_status_check CHECK (transaction_status IN ('initiated', 'pending', 'succeeded', 'failed')),
    CONSTRAINT payment_transactions_amount_check CHECK (amount >= 0),
    CONSTRAINT payment_transactions_currency_check CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE audit_events (
    audit_event_id bigint NOT NULL DEFAULT nextval('audit_events_id_seq'),
    event_uuid uuid NOT NULL,
    actor_identifier varchar(160),
    event_action varchar(100) NOT NULL,
    entity_type varchar(100) NOT NULL,
    entity_identifier varchar(160),
    before_state jsonb,
    after_state jsonb,
    request_identifier varchar(160),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_pkey PRIMARY KEY (audit_event_id),
    CONSTRAINT audit_events_uuid_key UNIQUE (event_uuid)
);

CREATE INDEX customers_status_created_idx ON customers (customer_status, created_at DESC);
CREATE INDEX products_status_name_idx ON products (product_status, product_name);
CREATE INDEX orders_customer_created_idx ON orders (customer_id, created_at DESC);
CREATE INDEX orders_status_updated_idx ON orders (order_status, updated_at DESC);
CREATE INDEX order_items_product_idx ON order_items (product_id);
CREATE INDEX shipments_order_status_idx ON shipments (order_id, shipment_status);
CREATE INDEX shipments_warehouse_created_idx ON shipments (warehouse_id, created_at DESC);
CREATE INDEX inventory_movements_product_time_idx ON inventory_movements (product_id, occurred_at DESC);
CREATE INDEX inventory_movements_warehouse_time_idx ON inventory_movements (warehouse_id, occurred_at DESC);
CREATE INDEX payment_transactions_order_status_idx ON payment_transactions (order_id, transaction_status);
CREATE INDEX audit_events_entity_time_idx ON audit_events (entity_type, entity_identifier, occurred_at DESC);
CREATE INDEX audit_events_action_time_idx ON audit_events (event_action, occurred_at DESC);

REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE warehouses FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE shipments FROM PUBLIC;
REVOKE ALL ON TABLE shipment_items FROM PUBLIC;
REVOKE ALL ON TABLE inventory_movements FROM PUBLIC;
REVOKE ALL ON TABLE payment_transactions FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

REVOKE ALL ON SEQUENCE customers_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE warehouses_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE products_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE orders_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE order_items_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE shipments_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE shipment_items_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE inventory_movements_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE payment_transactions_id_seq FROM PUBLIC;
REVOKE ALL ON SEQUENCE audit_events_id_seq FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_service;

GRANT SELECT ON customers, warehouses, products, orders, order_items, shipments, shipment_items, inventory_movements, payment_transactions, audit_events TO app_reader;

GRANT SELECT, INSERT, UPDATE ON customers, warehouses, products, orders, order_items, shipments, shipment_items, inventory_movements, payment_transactions TO app_writer;

GRANT SELECT, INSERT ON audit_events TO app_writer;

GRANT SELECT, INSERT, UPDATE ON customers, orders, order_items, shipments, shipment_items, payment_transactions TO app_service;

GRANT SELECT ON products, warehouses, inventory_movements TO app_service;

GRANT INSERT ON audit_events TO app_service;

GRANT USAGE, SELECT ON SEQUENCE customers_id_seq, warehouses_id_seq, products_id_seq, orders_id_seq, order_items_id_seq, shipments_id_seq, shipment_items_id_seq, inventory_movements_id_seq, payment_transactions_id_seq, audit_events_id_seq TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE customers_id_seq, orders_id_seq, order_items_id_seq, shipments_id_seq, shipment_items_id_seq, payment_transactions_id_seq, audit_events_id_seq TO app_service;

GRANT app_reader TO app_writer;
GRANT app_reader TO app_service;
GRANT app_writer TO app_service;