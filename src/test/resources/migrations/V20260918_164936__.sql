DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS shipment;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS warehouse;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer_account;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS fulfillment_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;

CREATE TABLE customer_account (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(120) NOT NULL UNIQUE,
    email_address varchar(320) NOT NULL UNIQUE,
    normalized_email varchar(320) NOT NULL UNIQUE,
    given_name varchar(120) NOT NULL,
    family_name varchar(120) NOT NULL,
    phone_number varchar(40),
    preferred_locale varchar(20) NOT NULL DEFAULT 'en-US',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    loyalty_points integer NOT NULL DEFAULT 0,
    lifetime_value numeric(18,2) NOT NULL DEFAULT 0.00,
    profile_data jsonb NOT NULL DEFAULT '{}'::jsonb,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login_at timestamptz,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_account_status_valid
        CHECK (account_status IN ('active', 'suspended', 'closed', 'pending')),
    CONSTRAINT customer_account_loyalty_points_valid
        CHECK (loyalty_points >= 0),
    CONSTRAINT customer_account_lifetime_value_valid
        CHECK (lifetime_value >= 0)
);

CREATE TABLE customer_address (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_label varchar(80) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city_name varchar(120) NOT NULL,
    region_name varchar(120),
    postal_code varchar(40) NOT NULL,
    country_code char(2) NOT NULL,
    is_default_shipping boolean NOT NULL DEFAULT false,
    is_default_billing boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer_account(customer_id) ON DELETE CASCADE,
    CONSTRAINT customer_address_country_code_valid
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT customer_address_label_unique
        UNIQUE (customer_id, address_label)
);

CREATE TABLE warehouse (
    warehouse_id bigint PRIMARY KEY,
    warehouse_code varchar(40) NOT NULL UNIQUE,
    warehouse_name varchar(160) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city_name varchar(120) NOT NULL,
    region_name varchar(120),
    postal_code varchar(40) NOT NULL,
    country_code char(2) NOT NULL,
    contact_email varchar(320),
    capacity_units bigint NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    configuration jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouse_country_code_valid
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT warehouse_capacity_valid
        CHECK (capacity_units >= 0)
);

CREATE TABLE product (
    product_id bigint PRIMARY KEY,
    stock_keeping_unit varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(120) NOT NULL,
    unit_price numeric(18,2) NOT NULL,
    cost_price numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    weight_grams numeric(12,3),
    active boolean NOT NULL DEFAULT true,
    discontinued_at timestamptz,
    attributes jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_unit_price_valid
        CHECK (unit_price >= 0),
    CONSTRAINT product_cost_price_valid
        CHECK (cost_price >= 0),
    CONSTRAINT product_weight_valid
        CHECK (weight_grams IS NULL OR weight_grams > 0),
    CONSTRAINT product_currency_code_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE customer_order (
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    shipping_address_id bigint NOT NULL,
    billing_address_id bigint NOT NULL,
    order_number varchar(60) NOT NULL UNIQUE,
    order_status varchar(40) NOT NULL DEFAULT 'created',
    payment_status varchar(40) NOT NULL DEFAULT 'pending',
    fulfillment_status varchar(40) NOT NULL DEFAULT 'unfulfilled',
    subtotal_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    customer_note text,
    internal_note text,
    placed_at timestamptz,
    cancelled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_order_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer_account(customer_id),
    CONSTRAINT customer_order_shipping_address_fk
        FOREIGN KEY (shipping_address_id) REFERENCES customer_address(address_id),
    CONSTRAINT customer_order_billing_address_fk
        FOREIGN KEY (billing_address_id) REFERENCES customer_address(address_id),
    CONSTRAINT customer_order_status_valid
        CHECK (order_status IN ('created', 'confirmed', 'processing', 'completed', 'cancelled')),
    CONSTRAINT customer_order_payment_status_valid
        CHECK (payment_status IN ('pending', 'authorized', 'captured', 'refunded', 'failed')),
    CONSTRAINT customer_order_fulfillment_status_valid
        CHECK (fulfillment_status IN ('unfulfilled', 'partially_fulfilled', 'fulfilled', 'returned')),
    CONSTRAINT customer_order_amounts_valid
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND shipping_amount >= 0
            AND tax_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT customer_order_currency_code_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE order_item (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    warehouse_id bigint,
    line_number integer NOT NULL,
    quantity integer NOT NULL,
    fulfilled_quantity integer NOT NULL DEFAULT 0,
    returned_quantity integer NOT NULL DEFAULT 0,
    unit_price numeric(18,2) NOT NULL,
    discount_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(18,2) NOT NULL DEFAULT 0.00,
    line_total numeric(18,2) NOT NULL,
    item_snapshot jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_order(order_id) ON DELETE CASCADE,
    CONSTRAINT order_item_product_fk
        FOREIGN KEY (product_id) REFERENCES product(product_id),
    CONSTRAINT order_item_warehouse_fk
        FOREIGN KEY (warehouse_id) REFERENCES warehouse(warehouse_id),
    CONSTRAINT order_item_line_number_unique
        UNIQUE (order_id, line_number),
    CONSTRAINT order_item_quantities_valid
        CHECK (
            quantity > 0
            AND fulfilled_quantity >= 0
            AND returned_quantity >= 0
            AND fulfilled_quantity <= quantity
            AND returned_quantity <= fulfilled_quantity
        ),
    CONSTRAINT order_item_amounts_valid
        CHECK (
            unit_price >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND line_total >= 0
        )
);

CREATE TABLE shipment (
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    tracking_number varchar(160) UNIQUE,
    carrier_name varchar(120),
    service_level varchar(120),
    shipment_status varchar(40) NOT NULL DEFAULT 'pending',
    package_count integer NOT NULL DEFAULT 1,
    shipped_at timestamptz,
    delivered_at timestamptz,
    estimated_delivery_at timestamptz,
    shipment_metadata jsonb NOT NULL DEFAULT '{}'::jsonb,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_order(order_id) ON DELETE CASCADE,
    CONSTRAINT shipment_warehouse_fk
        FOREIGN KEY (warehouse_id) REFERENCES warehouse(warehouse_id),
    CONSTRAINT shipment_status_valid
        CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'in_transit', 'delivered', 'lost', 'cancelled')),
    CONSTRAINT shipment_package_count_valid
        CHECK (package_count > 0)
);

CREATE TABLE payment_transaction (
    payment_transaction_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    transaction_reference varchar(180) NOT NULL UNIQUE,
    provider_name varchar(100) NOT NULL,
    transaction_type varchar(40) NOT NULL,
    transaction_status varchar(40) NOT NULL,
    amount numeric(18,2) NOT NULL,
    currency_code char(3) NOT NULL,
    provider_response jsonb NOT NULL DEFAULT '{}'::jsonb,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transaction_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_order(order_id) ON DELETE CASCADE,
    CONSTRAINT payment_transaction_type_valid
        CHECK (transaction_type IN ('authorization', 'capture', 'refund', 'void')),
    CONSTRAINT payment_transaction_status_valid
        CHECK (transaction_status IN ('pending', 'approved', 'declined', 'settled', 'failed')),
    CONSTRAINT payment_transaction_amount_valid
        CHECK (amount >= 0),
    CONSTRAINT payment_transaction_currency_code_valid
        CHECK (currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE audit_event (
    audit_event_id bigint PRIMARY KEY,
    entity_type varchar(100) NOT NULL,
    entity_id bigint NOT NULL,
    event_name varchar(160) NOT NULL,
    actor_identifier varchar(240),
    request_identifier varchar(240),
    source_system varchar(120) NOT NULL,
    event_payload jsonb NOT NULL DEFAULT '{}'::jsonb,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_entity_type_valid
        CHECK (length(trim(entity_type)) > 0),
    CONSTRAINT audit_event_event_name_valid
        CHECK (length(trim(event_name)) > 0),
    CONSTRAINT audit_event_source_system_valid
        CHECK (length(trim(source_system)) > 0)
);

CREATE INDEX customer_account_status_idx
    ON customer_account (account_status, updated_at);

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, is_default_shipping, is_default_billing);

CREATE INDEX product_category_active_idx
    ON product (category_name, active, product_name);

CREATE INDEX customer_order_customer_created_idx
    ON customer_order (customer_id, created_at DESC);

CREATE INDEX customer_order_status_created_idx
    ON customer_order (order_status, created_at DESC);

CREATE INDEX order_item_product_idx
    ON order_item (product_id, order_id);

CREATE INDEX shipment_order_status_idx
    ON shipment (order_id, shipment_status);

CREATE INDEX payment_transaction_order_processed_idx
    ON payment_transaction (order_id, processed_at DESC);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_type, entity_id, occurred_at DESC);

CREATE ROLE migration_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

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

REVOKE ALL ON TABLE customer_account FROM PUBLIC;
REVOKE ALL ON TABLE customer_address FROM PUBLIC;
REVOKE ALL ON TABLE warehouse FROM PUBLIC;
REVOKE ALL ON TABLE product FROM PUBLIC;
REVOKE ALL ON TABLE customer_order FROM PUBLIC;
REVOKE ALL ON TABLE order_item FROM PUBLIC;
REVOKE ALL ON TABLE shipment FROM PUBLIC;
REVOKE ALL ON TABLE payment_transaction FROM PUBLIC;
REVOKE ALL ON TABLE audit_event FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO fulfillment_user;
GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO migration_owner;

GRANT SELECT, INSERT, UPDATE ON customer_account TO application_user;
GRANT SELECT, INSERT, UPDATE ON customer_address TO application_user;
GRANT SELECT ON warehouse TO application_user;
GRANT SELECT ON product TO application_user;
GRANT SELECT, INSERT, UPDATE ON customer_order TO application_user;
GRANT SELECT, INSERT, UPDATE ON order_item TO application_user;
GRANT SELECT ON shipment TO application_user;
GRANT SELECT, INSERT ON payment_transaction TO application_user;
GRANT INSERT ON audit_event TO application_user;

GRANT SELECT ON customer_order TO fulfillment_user;
GRANT SELECT, UPDATE ON order_item TO fulfillment_user;
GRANT SELECT, INSERT, UPDATE ON shipment TO fulfillment_user;
GRANT SELECT ON customer_account TO fulfillment_user;
GRANT SELECT ON customer_address TO fulfillment_user;
GRANT SELECT ON product TO fulfillment_user;
GRANT INSERT ON audit_event TO fulfillment_user;

GRANT SELECT ON customer_account TO reporting_user;
GRANT SELECT ON customer_address TO reporting_user;
GRANT SELECT ON warehouse TO reporting_user;
GRANT SELECT ON product TO reporting_user;
GRANT SELECT ON customer_order TO reporting_user;
GRANT SELECT ON order_item TO reporting_user;
GRANT SELECT ON shipment TO reporting_user;
GRANT SELECT ON payment_transaction TO reporting_user;
GRANT SELECT ON audit_event TO reporting_user;

GRANT ALL PRIVILEGES ON customer_account TO migration_owner;
GRANT ALL PRIVILEGES ON customer_address TO migration_owner;
GRANT ALL PRIVILEGES ON warehouse TO migration_owner;
GRANT ALL PRIVILEGES ON product TO migration_owner;
GRANT ALL PRIVILEGES ON customer_order TO migration_owner;
GRANT ALL PRIVILEGES ON order_item TO migration_owner;
GRANT ALL PRIVILEGES ON shipment TO migration_owner;
GRANT ALL PRIVILEGES ON payment_transaction TO migration_owner;
GRANT ALL PRIVILEGES ON audit_event TO migration_owner;