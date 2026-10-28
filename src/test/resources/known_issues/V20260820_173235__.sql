DROP TABLE IF EXISTS platform.audit_event;
DROP TABLE IF EXISTS platform.payment;
DROP TABLE IF EXISTS platform.order_item;
DROP TABLE IF EXISTS platform.sales_order;
DROP TABLE IF EXISTS platform.product;
DROP TABLE IF EXISTS platform.category;
DROP TABLE IF EXISTS platform.customer_address;
DROP TABLE IF EXISTS platform.customer;
DROP TABLE IF EXISTS platform.address;
DROP TABLE IF EXISTS platform.account;
DROP TABLE IF EXISTS platform.currency;
DROP TABLE IF EXISTS platform.country;

DROP INDEX IF EXISTS platform.customer_email_unique;
DROP INDEX IF EXISTS platform.country_region_idx;
DROP INDEX IF EXISTS platform.address_country_city_idx;
DROP INDEX IF EXISTS platform.customer_status_created_idx;
DROP INDEX IF EXISTS platform.customer_address_primary_idx;
DROP INDEX IF EXISTS platform.category_parent_order_idx;
DROP INDEX IF EXISTS platform.product_category_active_idx;
DROP INDEX IF EXISTS platform.product_name_search_idx;
DROP INDEX IF EXISTS platform.account_customer_balance_idx;
DROP INDEX IF EXISTS platform.sales_order_customer_date_idx;
DROP INDEX IF EXISTS platform.sales_order_status_date_idx;
DROP INDEX IF EXISTS platform.order_item_product_idx;
DROP INDEX IF EXISTS platform.payment_order_status_idx;
DROP INDEX IF EXISTS platform.audit_event_entity_date_idx;

DROP ROLE IF EXISTS platform_app;
DROP ROLE IF EXISTS platform_reader;
DROP ROLE IF EXISTS platform_writer;
DROP ROLE IF EXISTS platform_owner;

CREATE SCHEMA IF NOT EXISTS platform;

CREATE ROLE platform_owner NOLOGIN;
CREATE ROLE platform_writer NOLOGIN;
CREATE ROLE platform_reader NOLOGIN;
CREATE ROLE platform_app LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE platform.country (
    country_id bigint PRIMARY KEY,
    iso_code varchar(2) NOT NULL,
    country_name varchar(120) NOT NULL,
    region_name varchar(120),
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT country_iso_code_unique UNIQUE (iso_code),
    CONSTRAINT country_name_unique UNIQUE (country_name),
    CONSTRAINT country_iso_code_length CHECK (char_length(iso_code) = 2)
);

CREATE TABLE platform.currency (
    currency_code varchar(3) PRIMARY KEY,
    currency_name varchar(80) NOT NULL,
    decimal_places smallint NOT NULL DEFAULT 2,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT currency_name_unique UNIQUE (currency_name),
    CONSTRAINT currency_decimal_places_valid CHECK (decimal_places BETWEEN 0 AND 6)
);

CREATE TABLE platform.address (
    address_id bigint PRIMARY KEY,
    country_id bigint NOT NULL,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    state_region varchar(120),
    postal_code varchar(30),
    latitude numeric(9,6),
    longitude numeric(9,6),
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT address_country_fk FOREIGN KEY (country_id)
        REFERENCES platform.country (country_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT address_coordinates_valid CHECK (
        (latitude IS NULL AND longitude IS NULL)
        OR
        (latitude BETWEEN -90 AND 90 AND longitude BETWEEN -180 AND 180)
    )
);

CREATE TABLE platform.customer (
    customer_id bigint PRIMARY KEY,
    customer_number varchar(40) NOT NULL,
    email varchar(320) NOT NULL,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    phone_number varchar(40),
    default_address_id bigint,
    status varchar(20) NOT NULL DEFAULT 'active',
    registered_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT customer_number_unique UNIQUE (customer_number),
    CONSTRAINT customer_default_address_fk FOREIGN KEY (default_address_id)
        REFERENCES platform.address (address_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT customer_status_valid CHECK (
        status IN ('active', 'inactive', 'suspended', 'prospect')
    )
);

CREATE TABLE platform.customer_address (
    customer_id bigint NOT NULL,
    address_id bigint NOT NULL,
    address_type varchar(20) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    assigned_at timestamptz NOT NULL DEFAULT now(),
    PRIMARY KEY (customer_id, address_id),
    CONSTRAINT customer_address_customer_fk FOREIGN KEY (customer_id)
        REFERENCES platform.customer (customer_id)
        ON UPDATE RESTRICT
        ON DELETE CASCADE,
    CONSTRAINT customer_address_address_fk FOREIGN KEY (address_id)
        REFERENCES platform.address (address_id)
        ON UPDATE RESTRICT
        ON DELETE CASCADE,
    CONSTRAINT customer_address_type_valid CHECK (
        address_type IN ('billing', 'shipping', 'other')
    )
);

CREATE TABLE platform.category (
    category_id bigint PRIMARY KEY,
    parent_category_id bigint,
    category_code varchar(50) NOT NULL,
    category_name varchar(150) NOT NULL,
    description text,
    active boolean NOT NULL DEFAULT true,
    display_order integer NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT category_code_unique UNIQUE (category_code),
    CONSTRAINT category_parent_fk FOREIGN KEY (parent_category_id)
        REFERENCES platform.category (category_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT category_display_order_valid CHECK (display_order >= 0)
);

CREATE TABLE platform.product (
    product_id bigint PRIMARY KEY,
    category_id bigint NOT NULL,
    currency_code varchar(3) NOT NULL,
    sku varchar(80) NOT NULL,
    product_name varchar(200) NOT NULL,
    product_description text,
    unit_price numeric(18,2) NOT NULL,
    unit_cost numeric(18,2),
    stock_quantity integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT product_sku_unique UNIQUE (sku),
    CONSTRAINT product_category_fk FOREIGN KEY (category_id)
        REFERENCES platform.category (category_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT product_currency_fk FOREIGN KEY (currency_code)
        REFERENCES platform.currency (currency_code)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT product_price_valid CHECK (unit_price >= 0),
    CONSTRAINT product_cost_valid CHECK (unit_cost IS NULL OR unit_cost >= 0),
    CONSTRAINT product_stock_valid CHECK (stock_quantity >= 0),
    CONSTRAINT product_reorder_level_valid CHECK (reorder_level >= 0)
);

CREATE TABLE platform.account (
    account_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    account_number varchar(50) NOT NULL,
    account_type varchar(30) NOT NULL,
    credit_limit numeric(18,2) NOT NULL DEFAULT 0,
    current_balance numeric(18,2) NOT NULL DEFAULT 0,
    opened_at timestamptz NOT NULL DEFAULT now(),
    closed_at timestamptz,
    CONSTRAINT account_number_unique UNIQUE (account_number),
    CONSTRAINT account_customer_unique UNIQUE (customer_id),
    CONSTRAINT account_customer_fk FOREIGN KEY (customer_id)
        REFERENCES platform.customer (customer_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT account_type_valid CHECK (
        account_type IN ('standard', 'business', 'premium')
    ),
    CONSTRAINT account_credit_limit_valid CHECK (credit_limit >= 0),
    CONSTRAINT account_closed_date_valid CHECK (
        closed_at IS NULL OR closed_at >= opened_at
    )
);

CREATE TABLE platform.sales_order (
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    account_id bigint,
    billing_address_id bigint NOT NULL,
    shipping_address_id bigint NOT NULL,
    order_number varchar(50) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    currency_code varchar(3) NOT NULL,
    subtotal numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    total_amount numeric(18,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT sales_order_number_unique UNIQUE (order_number),
    CONSTRAINT sales_order_customer_fk FOREIGN KEY (customer_id)
        REFERENCES platform.customer (customer_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT sales_order_account_fk FOREIGN KEY (account_id)
        REFERENCES platform.account (account_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT sales_order_billing_address_fk FOREIGN KEY (billing_address_id)
        REFERENCES platform.address (address_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT sales_order_shipping_address_fk FOREIGN KEY (shipping_address_id)
        REFERENCES platform.address (address_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT sales_order_currency_fk FOREIGN KEY (currency_code)
        REFERENCES platform.currency (currency_code)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT sales_order_status_valid CHECK (
        order_status IN (
            'pending',
            'confirmed',
            'processing',
            'shipped',
            'completed',
            'cancelled'
        )
    ),
    CONSTRAINT sales_order_amounts_valid CHECK (
        subtotal >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND discount_amount >= 0
        AND total_amount >= 0
        AND total_amount = subtotal + tax_amount + shipping_amount - discount_amount
    )
);

CREATE TABLE platform.order_item (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    line_number integer NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0,
    line_total numeric(18,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT order_item_order_line_unique UNIQUE (order_id, line_number),
    CONSTRAINT order_item_order_fk FOREIGN KEY (order_id)
        REFERENCES platform.sales_order (order_id)
        ON UPDATE RESTRICT
        ON DELETE CASCADE,
    CONSTRAINT order_item_product_fk FOREIGN KEY (product_id)
        REFERENCES platform.product (product_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT order_item_line_number_valid CHECK (line_number > 0),
    CONSTRAINT order_item_quantity_valid CHECK (quantity > 0),
    CONSTRAINT order_item_unit_price_valid CHECK (unit_price >= 0),
    CONSTRAINT order_item_discount_valid CHECK (discount_amount >= 0),
    CONSTRAINT order_item_tax_valid CHECK (tax_amount >= 0),
    CONSTRAINT order_item_total_valid CHECK (
        line_total = (quantity * unit_price) + tax_amount - discount_amount
    )
);

CREATE TABLE platform.payment (
    payment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    account_id bigint,
    payment_reference varchar(100) NOT NULL,
    payment_method varchar(30) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'authorized',
    currency_code varchar(3) NOT NULL,
    amount numeric(18,2) NOT NULL,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT payment_reference_unique UNIQUE (payment_reference),
    CONSTRAINT payment_order_fk FOREIGN KEY (order_id)
        REFERENCES platform.sales_order (order_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT payment_account_fk FOREIGN KEY (account_id)
        REFERENCES platform.account (account_id)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT payment_currency_fk FOREIGN KEY (currency_code)
        REFERENCES platform.currency (currency_code)
        ON UPDATE RESTRICT
        ON DELETE RESTRICT,
    CONSTRAINT payment_method_valid CHECK (
        payment_method IN ('card', 'bank_transfer', 'cash', 'credit')
    ),
    CONSTRAINT payment_status_valid CHECK (
        payment_status IN ('authorized', 'captured', 'failed', 'refunded', 'voided')
    ),
    CONSTRAINT payment_amount_valid CHECK (amount > 0)
);

CREATE TABLE platform.audit_event (
    audit_event_id bigint PRIMARY KEY,
    entity_name varchar(100) NOT NULL,
    entity_id bigint NOT NULL,
    event_type varchar(50) NOT NULL,
    actor_name varchar(150) NOT NULL,
    event_payload text,
    occurred_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT audit_event_type_valid CHECK (char_length(event_type) > 0),
    CONSTRAINT audit_event_entity_valid CHECK (char_length(entity_name) > 0)
);

CREATE UNIQUE INDEX customer_email_unique
    ON platform.customer (lower(email));

CREATE INDEX country_region_idx
    ON platform.country (region_name);

CREATE INDEX address_country_city_idx
    ON platform.address (country_id, city);

CREATE INDEX customer_status_created_idx
    ON platform.customer (status, registered_at);

CREATE INDEX customer_address_primary_idx
    ON platform.customer_address (customer_id, is_primary);

CREATE INDEX category_parent_order_idx
    ON platform.category (parent_category_id, display_order);

CREATE INDEX product_category_active_idx
    ON platform.product (category_id, active);

CREATE INDEX product_name_search_idx
    ON platform.product (lower(product_name));

CREATE INDEX account_customer_balance_idx
    ON platform.account (customer_id, current_balance);

CREATE INDEX sales_order_customer_date_idx
    ON platform.sales_order (customer_id, created_at DESC);

CREATE INDEX sales_order_status_date_idx
    ON platform.sales_order (order_status, created_at DESC);

CREATE INDEX order_item_product_idx
    ON platform.order_item (product_id);

CREATE INDEX payment_order_status_idx
    ON platform.payment (order_id, payment_status);

CREATE INDEX audit_event_entity_date_idx
    ON platform.audit_event (entity_name, entity_id, occurred_at DESC);

GRANT USAGE ON SCHEMA platform TO platform_reader;
GRANT USAGE ON SCHEMA platform TO platform_writer;
GRANT USAGE ON SCHEMA platform TO platform_app;

GRANT SELECT ON ALL TABLES IN SCHEMA platform TO platform_reader;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA platform TO platform_writer;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA platform TO platform_app;

GRANT SELECT ON platform.country TO platform_reader;
GRANT SELECT ON platform.currency TO platform_reader;
GRANT SELECT ON platform.category TO platform_reader;
GRANT SELECT ON platform.product TO platform_reader;
GRANT SELECT ON platform.sales_order TO platform_reader;
GRANT SELECT ON platform.order_item TO platform_reader;
GRANT SELECT ON platform.payment TO platform_reader;

REVOKE DELETE ON ALL TABLES IN SCHEMA platform FROM platform_reader;
REVOKE DELETE ON ALL TABLES IN SCHEMA platform FROM platform_writer;
REVOKE TRUNCATE ON ALL TABLES IN SCHEMA platform FROM platform_reader;
REVOKE TRUNCATE ON ALL TABLES IN SCHEMA platform FROM platform_writer;

GRANT platform_reader TO platform_app;
GRANT platform_writer TO platform_app;
GRANT platform_writer TO platform_owner;

GRANT ALL PRIVILEGES ON SCHEMA platform TO platform_owner;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA platform TO platform_owner;