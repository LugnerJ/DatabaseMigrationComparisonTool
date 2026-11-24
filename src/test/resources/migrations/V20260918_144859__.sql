DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_item;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product_category;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS warehouse;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_reader LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE warehouse (
    warehouse_id bigserial PRIMARY KEY,
    warehouse_code varchar(32) NOT NULL,
    warehouse_name varchar(160) NOT NULL,
    street_address varchar(240) NOT NULL,
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(24) NOT NULL,
    country_code char(2) NOT NULL,
    capacity_units integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_code_unique UNIQUE (warehouse_code),
    CONSTRAINT warehouse_capacity_nonnegative CHECK (capacity_units >= 0),
    CONSTRAINT warehouse_country_code_format CHECK (country_code ~ '^[A-Z]{2}$')
);

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(80) NOT NULL,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone_number varchar(48),
    preferred_currency char(3) NOT NULL DEFAULT 'USD',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    account_status varchar(24) NOT NULL DEFAULT 'active',
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at timestamptz,
    CONSTRAINT customer_external_reference_unique UNIQUE (external_reference),
    CONSTRAINT customer_status_valid CHECK (account_status IN ('active', 'suspended', 'closed')),
    CONSTRAINT customer_currency_format CHECK (preferred_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT customer_name_nonempty CHECK (
        length(btrim(first_name)) > 0
        AND length(btrim(last_name)) > 0
    )
);

CREATE TABLE customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_label varchar(80) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(32) NOT NULL,
    country_code char(2) NOT NULL,
    is_default_shipping boolean NOT NULL DEFAULT false,
    is_default_billing boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id)
        ON DELETE CASCADE,
    CONSTRAINT customer_address_country_code_format
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT customer_address_label_unique
        UNIQUE (customer_id, address_label)
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    sku varchar(64) NOT NULL,
    product_name varchar(240) NOT NULL,
    description text,
    unit_price numeric(14,2) NOT NULL,
    cost_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    weight_grams integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    attributes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_sku_unique UNIQUE (sku),
    CONSTRAINT product_prices_nonnegative CHECK (
        unit_price >= 0
        AND cost_price >= 0
    ),
    CONSTRAINT product_weight_nonnegative CHECK (weight_grams >= 0),
    CONSTRAINT product_reorder_level_nonnegative CHECK (reorder_level >= 0),
    CONSTRAINT product_currency_code_format CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE product_category (
    product_id bigint NOT NULL,
    category_name varchar(120) NOT NULL,
    category_rank integer NOT NULL DEFAULT 0,
    assigned_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, category_name),
    CONSTRAINT product_category_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product (product_id)
        ON DELETE CASCADE,
    CONSTRAINT product_category_rank_nonnegative CHECK (category_rank >= 0)
);

CREATE TABLE customer_order (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    billing_address_id bigint,
    shipping_address_id bigint,
    order_number varchar(48) NOT NULL,
    order_status varchar(24) NOT NULL DEFAULT 'pending',
    payment_status varchar(24) NOT NULL DEFAULT 'unpaid',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    notes text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_order_customer_fk
        FOREIGN KEY (customer_id)
        REFERENCES customer (customer_id),
    CONSTRAINT customer_order_billing_address_fk
        FOREIGN KEY (billing_address_id)
        REFERENCES customer_address (address_id),
    CONSTRAINT customer_order_shipping_address_fk
        FOREIGN KEY (shipping_address_id)
        REFERENCES customer_address (address_id),
    CONSTRAINT customer_order_number_unique UNIQUE (order_number),
    CONSTRAINT customer_order_status_valid CHECK (
        order_status IN (
            'pending',
            'confirmed',
            'processing',
            'shipped',
            'delivered',
            'cancelled'
        )
    ),
    CONSTRAINT customer_order_payment_status_valid CHECK (
        payment_status IN (
            'unpaid',
            'authorized',
            'paid',
            'refunded',
            'failed'
        )
    ),
    CONSTRAINT customer_order_amounts_nonnegative CHECK (
        subtotal >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND discount_amount >= 0
        AND total_amount >= 0
    ),
    CONSTRAINT customer_order_currency_format CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE order_item (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_order (order_id)
        ON DELETE CASCADE,
    CONSTRAINT order_item_product_fk
        FOREIGN KEY (product_id)
        REFERENCES product (product_id),
    CONSTRAINT order_item_quantity_positive CHECK (quantity > 0),
    CONSTRAINT order_item_amounts_nonnegative CHECK (
        unit_price >= 0
        AND tax_amount >= 0
        AND discount_amount >= 0
        AND line_total >= 0
    ),
    CONSTRAINT order_item_product_once UNIQUE (order_id, product_id)
);

CREATE TABLE shipment (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    tracking_number varchar(120),
    carrier_name varchar(120),
    shipment_status varchar(24) NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    estimated_delivery_date date,
    shipping_cost numeric(14,2) NOT NULL DEFAULT 0,
    recipient_signature text,
    CONSTRAINT shipment_order_fk
        FOREIGN KEY (order_id)
        REFERENCES customer_order (order_id),
    CONSTRAINT shipment_warehouse_fk
        FOREIGN KEY (warehouse_id)
        REFERENCES warehouse (warehouse_id),
    CONSTRAINT shipment_status_valid CHECK (
        shipment_status IN (
            'pending',
            'packed',
            'shipped',
            'delivered',
            'returned'
        )
    ),
    CONSTRAINT shipment_shipping_cost_nonnegative CHECK (shipping_cost >= 0),
    CONSTRAINT shipment_tracking_unique UNIQUE (tracking_number)
);

CREATE TABLE shipment_item (
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    quantity integer NOT NULL,
    packed_at timestamptz,
    PRIMARY KEY (shipment_id, order_item_id),
    CONSTRAINT shipment_item_shipment_fk
        FOREIGN KEY (shipment_id)
        REFERENCES shipment (shipment_id)
        ON DELETE CASCADE,
    CONSTRAINT shipment_item_order_item_fk
        FOREIGN KEY (order_item_id)
        REFERENCES order_item (order_item_id),
    CONSTRAINT shipment_item_quantity_positive CHECK (quantity > 0)
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    event_time timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    actor_name varchar(160) NOT NULL,
    entity_type varchar(80) NOT NULL,
    entity_id bigint,
    action_name varchar(80) NOT NULL,
    request_identifier varchar(120),
    source_ip_address varchar(64),
    event_payload text,
    success boolean NOT NULL DEFAULT true,
    failure_reason text,
    CONSTRAINT audit_event_action_nonempty
        CHECK (length(btrim(action_name)) > 0),
    CONSTRAINT audit_event_success_reason
        CHECK (
            success
            OR (
                failure_reason IS NOT NULL
                AND length(btrim(failure_reason)) > 0
            )
        )
);

CREATE UNIQUE INDEX customer_email_lower_unique_idx
    ON customer (lower(email));

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id);

CREATE INDEX product_active_name_idx
    ON product (active, product_name);

CREATE INDEX product_attributes_idx
    ON product (attributes);

CREATE INDEX customer_order_customer_created_idx
    ON customer_order (customer_id, created_at DESC);

CREATE INDEX customer_order_status_created_idx
    ON customer_order (order_status, created_at DESC);

CREATE INDEX order_item_product_idx
    ON order_item (product_id);

CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status);

CREATE INDEX shipment_warehouse_status_idx
    ON shipment (warehouse_id, shipment_status);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_type, entity_id, event_time DESC);

CREATE INDEX audit_event_actor_time_idx
    ON audit_event (actor_name, event_time DESC);

REVOKE ALL ON TABLE
    warehouse,
    customer,
    customer_address,
    product,
    product_category,
    customer_order,
    order_item,
    shipment,
    shipment_item,
    audit_event
FROM PUBLIC;

REVOKE ALL ON SEQUENCE
    warehouse_warehouse_id_seq,
    customer_customer_id_seq,
    customer_address_address_id_seq,
    product_product_id_seq,
    customer_order_order_id_seq,
    order_item_order_item_id_seq,
    shipment_shipment_id_seq,
    audit_event_audit_event_id_seq
FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT ON TABLE
    warehouse,
    customer,
    customer_address,
    product,
    product_category,
    customer_order,
    order_item,
    shipment,
    shipment_item,
    audit_event
TO app_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE
    customer,
    customer_address,
    customer_order,
    order_item,
    shipment,
    shipment_item
TO app_writer;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE
    product,
    product_category,
    warehouse
TO app_writer;

GRANT SELECT, INSERT ON TABLE
    audit_event
TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE
    customer_customer_id_seq,
    customer_address_address_id_seq,
    customer_order_order_id_seq,
    order_item_order_item_id_seq,
    shipment_shipment_id_seq,
    product_product_id_seq,
    warehouse_warehouse_id_seq,
    audit_event_audit_event_id_seq
TO app_writer;

GRANT ALL PRIVILEGES ON TABLE
    warehouse,
    customer,
    customer_address,
    product,
    product_category,
    customer_order,
    order_item,
    shipment,
    shipment_item,
    audit_event
TO app_admin;

GRANT ALL PRIVILEGES ON SEQUENCE
    warehouse_warehouse_id_seq,
    customer_customer_id_seq,
    customer_address_address_id_seq,
    product_product_id_seq,
    customer_order_order_id_seq,
    order_item_order_item_id_seq,
    shipment_shipment_id_seq,
    audit_event_audit_event_id_seq
TO app_admin;

GRANT app_reader TO app_writer;
GRANT app_writer TO app_admin;

ALTER TABLE customer_order OWNER TO app_admin;
ALTER TABLE order_item OWNER TO app_admin;
ALTER TABLE shipment OWNER TO app_admin;
ALTER TABLE shipment_item OWNER TO app_admin;
ALTER TABLE audit_event OWNER TO app_admin;
ALTER TABLE product OWNER TO app_admin;
ALTER TABLE product_category OWNER TO app_admin;
ALTER TABLE customer OWNER TO app_admin;
ALTER TABLE customer_address OWNER TO app_admin;
ALTER TABLE warehouse OWNER TO app_admin;