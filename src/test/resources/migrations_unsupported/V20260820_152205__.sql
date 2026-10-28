DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS sales_orders;
DROP TABLE IF EXISTS inventory_movements;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS app_settings;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION;

CREATE ROLE application_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE reporting_user
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE app_settings (
    setting_id bigint NOT NULL,
    setting_key varchar(150) NOT NULL,
    setting_value text NOT NULL,
    setting_category varchar(80) NOT NULL,
    is_sensitive boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_settings_pkey PRIMARY KEY (setting_id),
    CONSTRAINT app_settings_key_unique UNIQUE (setting_key),
    CONSTRAINT app_settings_category_length CHECK (length(setting_category) >= 2)
);

CREATE TABLE customers (
    customer_id bigserial NOT NULL,
    external_reference uuid NOT NULL,
    email varchar(320) NOT NULL,
    display_name varchar(200) NOT NULL,
    phone_number varchar(40),
    status varchar(30) NOT NULL DEFAULT 'active',
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    CONSTRAINT customers_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customers_external_reference_unique UNIQUE (external_reference),
    CONSTRAINT customers_email_unique UNIQUE (email),
    CONSTRAINT customers_status_valid CHECK (status IN ('active', 'inactive', 'blocked')),
    CONSTRAINT customers_currency_valid CHECK (preferred_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT customers_email_valid CHECK (position('@' IN email) > 1)
);

CREATE TABLE warehouses (
    warehouse_id bigserial NOT NULL,
    warehouse_code varchar(40) NOT NULL,
    warehouse_name varchar(180) NOT NULL,
    address_line text NOT NULL,
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30),
    country_code char(2) NOT NULL,
    capacity_units integer NOT NULL DEFAULT 0,
    is_operational boolean NOT NULL DEFAULT true,
    opened_at date,
    CONSTRAINT warehouses_pkey PRIMARY KEY (warehouse_id),
    CONSTRAINT warehouses_code_unique UNIQUE (warehouse_code),
    CONSTRAINT warehouses_capacity_valid CHECK (capacity_units >= 0),
    CONSTRAINT warehouses_country_valid CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE products (
    product_id bigserial NOT NULL,
    sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    description text,
    product_category varchar(100) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    cost_price numeric(14,2) NOT NULL,
    quantity_on_hand integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    attributes json NOT NULL DEFAULT '{}'::json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_pkey PRIMARY KEY (product_id),
    CONSTRAINT products_sku_unique UNIQUE (sku),
    CONSTRAINT products_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT products_cost_price_valid CHECK (cost_price >= 0),
    CONSTRAINT products_quantity_valid CHECK (quantity_on_hand >= 0),
    CONSTRAINT products_reorder_valid CHECK (reorder_threshold >= 0)
);

CREATE TABLE sales_orders (
    order_id bigserial NOT NULL,
    order_number varchar(40) NOT NULL,
    customer_id bigint NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    billing_address text NOT NULL,
    shipping_address text NOT NULL,
    placed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamptz,
    CONSTRAINT sales_orders_pkey PRIMARY KEY (order_id),
    CONSTRAINT sales_orders_number_unique UNIQUE (order_number),
    CONSTRAINT sales_orders_customer_fkey FOREIGN KEY (customer_id) REFERENCES customers(customer_id),
    CONSTRAINT sales_orders_status_valid CHECK (order_status IN ('pending', 'paid', 'processing', 'fulfilled', 'cancelled')),
    CONSTRAINT sales_orders_currency_valid CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT sales_orders_amounts_valid CHECK (
        subtotal >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND discount_amount >= 0
        AND total_amount >= 0
        AND total_amount = subtotal + tax_amount + shipping_amount - discount_amount
    )
);

CREATE TABLE order_items (
    order_item_id bigserial NOT NULL,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    line_discount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    notes text,
    CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id),
    CONSTRAINT order_items_order_product_unique UNIQUE (order_id, product_id),
    CONSTRAINT order_items_order_fkey FOREIGN KEY (order_id) REFERENCES sales_orders(order_id),
    CONSTRAINT order_items_product_fkey FOREIGN KEY (product_id) REFERENCES products(product_id),
    CONSTRAINT order_items_quantity_valid CHECK (quantity > 0),
    CONSTRAINT order_items_price_valid CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_valid CHECK (line_discount >= 0),
    CONSTRAINT order_items_total_valid CHECK (line_total = quantity * unit_price - line_discount)
);

CREATE TABLE inventory_movements (
    movement_id bigserial NOT NULL,
    product_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    movement_type varchar(30) NOT NULL,
    quantity integer NOT NULL,
    reference_code varchar(100),
    movement_reason text,
    performed_by varchar(150) NOT NULL,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_movements_pkey PRIMARY KEY (movement_id),
    CONSTRAINT inventory_movements_product_fkey FOREIGN KEY (product_id) REFERENCES products(product_id),
    CONSTRAINT inventory_movements_warehouse_fkey FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id),
    CONSTRAINT inventory_movements_type_valid CHECK (movement_type IN ('receipt', 'sale', 'return', 'adjustment', 'transfer')),
    CONSTRAINT inventory_movements_quantity_valid CHECK (quantity <> 0)
);

CREATE TABLE shipments (
    shipment_id bigserial NOT NULL,
    order_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    tracking_number varchar(120),
    carrier_name varchar(100),
    shipment_status varchar(30) NOT NULL DEFAULT 'preparing',
    shipped_at timestamptz,
    delivered_at timestamptz,
    delivery_notes text,
    CONSTRAINT shipments_pkey PRIMARY KEY (shipment_id),
    CONSTRAINT shipments_order_unique UNIQUE (order_id),
    CONSTRAINT shipments_order_fkey FOREIGN KEY (order_id) REFERENCES sales_orders(order_id),
    CONSTRAINT shipments_warehouse_fkey FOREIGN KEY (warehouse_id) REFERENCES warehouses(warehouse_id),
    CONSTRAINT shipments_status_valid CHECK (shipment_status IN ('preparing', 'shipped', 'in_transit', 'delivered', 'returned')),
    CONSTRAINT shipments_delivery_dates_valid CHECK (
        delivered_at IS NULL
        OR shipped_at IS NULL
        OR delivered_at >= shipped_at
    )
);

CREATE TABLE shipment_items (
    shipment_item_id bigserial NOT NULL,
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    quantity integer NOT NULL,
    packed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_items_pkey PRIMARY KEY (shipment_item_id),
    CONSTRAINT shipment_items_unique UNIQUE (shipment_id, order_item_id),
    CONSTRAINT shipment_items_shipment_fkey FOREIGN KEY (shipment_id) REFERENCES shipments(shipment_id),
    CONSTRAINT shipment_items_order_item_fkey FOREIGN KEY (order_item_id) REFERENCES order_items(order_item_id),
    CONSTRAINT shipment_items_quantity_valid CHECK (quantity > 0)
);

CREATE TABLE audit_events (
    audit_event_id bigserial NOT NULL,
    event_type varchar(80) NOT NULL,
    entity_name varchar(100) NOT NULL,
    entity_identifier varchar(150) NOT NULL,
    actor_name varchar(150) NOT NULL,
    event_payload json NOT NULL DEFAULT '{}'::json,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    source_address varchar(120),
    CONSTRAINT audit_events_pkey PRIMARY KEY (audit_event_id),
    CONSTRAINT audit_events_event_type_valid CHECK (length(event_type) >= 3),
    CONSTRAINT audit_events_entity_name_valid CHECK (length(entity_name) >= 1)
);

CREATE INDEX customers_status_registered_idx
    ON customers (status, registered_at DESC);

CREATE INDEX products_category_active_idx
    ON products (product_category, is_active);

CREATE INDEX products_name_search_idx
    ON products (lower(product_name));

CREATE INDEX sales_orders_customer_date_idx
    ON sales_orders (customer_id, placed_at DESC);

CREATE INDEX sales_orders_status_date_idx
    ON sales_orders (order_status, placed_at DESC);

CREATE INDEX order_items_product_idx
    ON order_items (product_id);

CREATE INDEX inventory_movements_product_time_idx
    ON inventory_movements (product_id, occurred_at DESC);

CREATE INDEX inventory_movements_warehouse_time_idx
    ON inventory_movements (warehouse_id, occurred_at DESC);

CREATE INDEX shipments_status_idx
    ON shipments (shipment_status, shipped_at);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_name, entity_identifier, event_timestamp DESC);

ALTER TABLE app_settings OWNER TO migration_owner;
ALTER TABLE customers OWNER TO migration_owner;
ALTER TABLE warehouses OWNER TO migration_owner;
ALTER TABLE products OWNER TO migration_owner;
ALTER TABLE sales_orders OWNER TO migration_owner;
ALTER TABLE order_items OWNER TO migration_owner;
ALTER TABLE inventory_movements OWNER TO migration_owner;
ALTER TABLE shipments OWNER TO migration_owner;
ALTER TABLE shipment_items OWNER TO migration_owner;
ALTER TABLE audit_events OWNER TO migration_owner;

REVOKE ALL ON TABLE app_settings FROM PUBLIC;
REVOKE ALL ON TABLE customers FROM PUBLIC;
REVOKE ALL ON TABLE warehouses FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE sales_orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE inventory_movements FROM PUBLIC;
REVOKE ALL ON TABLE shipments FROM PUBLIC;
REVOKE ALL ON TABLE shipment_items FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE customers TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE sales_orders TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE order_items TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE products TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE inventory_movements TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE shipment_items TO application_user;
GRANT SELECT, INSERT ON TABLE audit_events TO application_user;
GRANT SELECT ON TABLE app_settings TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE warehouses TO application_user;

GRANT SELECT ON TABLE customers TO reporting_user;
GRANT SELECT ON TABLE warehouses TO reporting_user;
GRANT SELECT ON TABLE products TO reporting_user;
GRANT SELECT ON TABLE sales_orders TO reporting_user;
GRANT SELECT ON TABLE order_items TO reporting_user;
GRANT SELECT ON TABLE inventory_movements TO reporting_user;
GRANT SELECT ON TABLE shipments TO reporting_user;
GRANT SELECT ON TABLE shipment_items TO reporting_user;
GRANT SELECT ON TABLE audit_events TO reporting_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO reporting_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_owner;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_owner;