DROP TABLE IF EXISTS invoice_items;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS shipment_events;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_tags;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS application_settings;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS support_user;

CREATE ROLE reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE application_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE support_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_settings (
    setting_id bigserial PRIMARY KEY,
    setting_key varchar(160) NOT NULL UNIQUE,
    setting_value text,
    description text,
    is_secret boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_settings_key_length CHECK (char_length(setting_key) BETWEEN 1 AND 160)
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    event_identifier uuid NOT NULL,
    actor_username varchar(128),
    event_type varchar(100) NOT NULL,
    entity_name varchar(128) NOT NULL,
    entity_identifier varchar(160),
    event_payload json,
    request_ip_address varchar(64),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_type_length CHECK (char_length(event_type) BETWEEN 1 AND 100),
    CONSTRAINT audit_events_entity_length CHECK (char_length(entity_name) BETWEEN 1 AND 128)
);

CREATE TABLE customers (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(100) NOT NULL UNIQUE,
    email varchar(320) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    phone_number varchar(40),
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    preferred_locale varchar(20) NOT NULL DEFAULT 'en-US',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamptz,
    CONSTRAINT customers_status_valid CHECK (
        customer_status IN ('active', 'inactive', 'suspended', 'prospect')
    ),
    CONSTRAINT customers_email_nonempty CHECK (
        char_length(trim(email)) > 3
    ),
    CONSTRAINT customers_name_nonempty CHECK (
        char_length(trim(first_name)) > 0
        AND char_length(trim(last_name)) > 0
    )
);

CREATE TABLE customer_addresses (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id),
    address_type varchar(30) NOT NULL,
    recipient_name varchar(200) NOT NULL,
    address_line_one varchar(200) NOT NULL,
    address_line_two varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_type_valid CHECK (
        address_type IN ('billing', 'shipping', 'other')
    ),
    CONSTRAINT customer_addresses_country_valid CHECK (
        country_code ~ '^[A-Z]{2}$'
    )
);

CREATE TABLE categories (
    category_id bigserial PRIMARY KEY,
    parent_category_id bigint REFERENCES categories(category_id),
    category_code varchar(80) NOT NULL UNIQUE,
    category_name varchar(160) NOT NULL,
    category_description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_display_order_valid CHECK (
        display_order >= 0
    ),
    CONSTRAINT categories_name_nonempty CHECK (
        char_length(trim(category_name)) > 0
    )
);

CREATE TABLE products (
    product_id bigserial PRIMARY KEY,
    category_id bigint REFERENCES categories(category_id),
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    product_status varchar(30) NOT NULL DEFAULT 'available',
    attributes json,
    search_keywords text[],
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_price_valid CHECK (
        unit_price >= 0
    ),
    CONSTRAINT products_inventory_valid CHECK (
        inventory_quantity >= 0
    ),
    CONSTRAINT products_reorder_valid CHECK (
        reorder_threshold >= 0
    ),
    CONSTRAINT products_status_valid CHECK (
        product_status IN ('available', 'discontinued', 'draft', 'archived')
    ),
    CONSTRAINT products_currency_valid CHECK (
        currency_code ~ '^[A-Z]{3}$'
    )
);

CREATE TABLE product_tags (
    product_id bigint NOT NULL REFERENCES products(product_id),
    tag_name varchar(80) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (product_id, tag_name),
    CONSTRAINT product_tags_name_nonempty CHECK (
        char_length(trim(tag_name)) > 0
    )
);

CREATE TABLE orders (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customers(customer_id),
    billing_address_id bigint REFERENCES customer_addresses(address_id),
    shipping_address_id bigint REFERENCES customer_addresses(address_id),
    order_number varchar(60) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    customer_note text,
    placed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    fulfilled_at timestamptz,
    CONSTRAINT orders_status_valid CHECK (
        order_status IN ('pending', 'confirmed', 'processing', 'fulfilled', 'cancelled', 'refunded')
    ),
    CONSTRAINT orders_amounts_valid CHECK (
        subtotal_amount >= 0
        AND tax_amount >= 0
        AND shipping_amount >= 0
        AND discount_amount >= 0
        AND total_amount >= 0
    ),
    CONSTRAINT orders_currency_valid CHECK (
        currency_code ~ '^[A-Z]{3}$'
    )
);

CREATE TABLE order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id),
    product_id bigint NOT NULL REFERENCES products(product_id),
    product_sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_quantity_valid CHECK (
        quantity > 0
    ),
    CONSTRAINT order_items_price_valid CHECK (
        unit_price >= 0
        AND discount_amount >= 0
        AND line_total >= 0
    )
);

CREATE TABLE shipments (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id),
    tracking_number varchar(160) UNIQUE,
    carrier_name varchar(100),
    shipment_status varchar(30) NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    estimated_delivery_at timestamptz,
    delivered_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_status_valid CHECK (
        shipment_status IN ('pending', 'packed', 'shipped', 'in_transit', 'delivered', 'returned', 'lost')
    )
);

CREATE TABLE shipment_events (
    shipment_event_id bigserial PRIMARY KEY,
    shipment_id bigint NOT NULL REFERENCES shipments(shipment_id),
    event_status varchar(40) NOT NULL,
    event_location varchar(200),
    event_description text,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_events_status_nonempty CHECK (
        char_length(trim(event_status)) > 0
    )
);

CREATE TABLE payment_transactions (
    payment_transaction_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id),
    transaction_reference varchar(160) NOT NULL UNIQUE,
    payment_provider varchar(80) NOT NULL,
    transaction_type varchar(30) NOT NULL,
    transaction_status varchar(30) NOT NULL,
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_response json,
    processed_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_type_valid CHECK (
        transaction_type IN ('authorization', 'capture', 'refund', 'void')
    ),
    CONSTRAINT payment_transactions_status_valid CHECK (
        transaction_status IN ('pending', 'successful', 'failed', 'cancelled')
    ),
    CONSTRAINT payment_transactions_amount_valid CHECK (
        amount >= 0
    ),
    CONSTRAINT payment_transactions_currency_valid CHECK (
        currency_code ~ '^[A-Z]{3}$'
    )
);

CREATE TABLE invoices (
    invoice_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES orders(order_id),
    invoice_number varchar(80) NOT NULL UNIQUE,
    invoice_status varchar(30) NOT NULL DEFAULT 'issued',
    issue_date date NOT NULL DEFAULT CURRENT_DATE,
    due_date date NOT NULL,
    net_amount numeric(14,2) NOT NULL,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    gross_amount numeric(14,2) NOT NULL,
    paid_amount numeric(14,2) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    notes text,
    CONSTRAINT invoices_status_valid CHECK (
        invoice_status IN ('draft', 'issued', 'partially_paid', 'paid', 'overdue', 'void')
    ),
    CONSTRAINT invoices_dates_valid CHECK (
        due_date >= issue_date
    ),
    CONSTRAINT invoices_amounts_valid CHECK (
        net_amount >= 0
        AND tax_amount >= 0
        AND gross_amount >= 0
        AND paid_amount >= 0
    ),
    CONSTRAINT invoices_currency_valid CHECK (
        currency_code ~ '^[A-Z]{3}$'
    )
);

CREATE TABLE invoice_items (
    invoice_item_id bigserial PRIMARY KEY,
    invoice_id bigint NOT NULL REFERENCES invoices(invoice_id),
    description varchar(240) NOT NULL,
    quantity numeric(12,3) NOT NULL,
    unit_amount numeric(14,2) NOT NULL,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL,
    CONSTRAINT invoice_items_quantity_valid CHECK (
        quantity > 0
    ),
    CONSTRAINT invoice_items_amounts_valid CHECK (
        unit_amount >= 0
        AND tax_amount >= 0
        AND total_amount >= 0
    )
);

CREATE INDEX customers_status_idx
    ON customers(customer_status);

CREATE INDEX customer_addresses_customer_idx
    ON customer_addresses(customer_id);

CREATE INDEX products_category_idx
    ON products(category_id);

CREATE INDEX products_status_idx
    ON products(product_status);

CREATE INDEX orders_customer_idx
    ON orders(customer_id);

CREATE INDEX orders_status_idx
    ON orders(order_status);

CREATE INDEX orders_placed_at_idx
    ON orders(placed_at);

CREATE INDEX order_items_order_idx
    ON order_items(order_id);

CREATE INDEX shipments_order_idx
    ON shipments(order_id);

CREATE INDEX shipment_events_shipment_idx
    ON shipment_events(shipment_id);

CREATE INDEX payment_transactions_order_idx
    ON payment_transactions(order_id);

CREATE INDEX invoices_order_idx
    ON invoices(order_id);

CREATE INDEX audit_events_entity_idx
    ON audit_events(entity_name, entity_identifier);

CREATE INDEX audit_events_occurred_at_idx
    ON audit_events(occurred_at);

GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO support_user;

GRANT SELECT ON application_settings TO reporting_user;
GRANT SELECT ON audit_events TO reporting_user;
GRANT SELECT ON customers TO reporting_user;
GRANT SELECT ON customer_addresses TO reporting_user;
GRANT SELECT ON categories TO reporting_user;
GRANT SELECT ON products TO reporting_user;
GRANT SELECT ON product_tags TO reporting_user;
GRANT SELECT ON orders TO reporting_user;
GRANT SELECT ON order_items TO reporting_user;
GRANT SELECT ON shipments TO reporting_user;
GRANT SELECT ON shipment_events TO reporting_user;
GRANT SELECT ON payment_transactions TO reporting_user;
GRANT SELECT ON invoices TO reporting_user;
GRANT SELECT ON invoice_items TO reporting_user;

GRANT SELECT, INSERT, UPDATE
    ON customers TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON customer_addresses TO application_user;

GRANT SELECT
    ON categories TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON products TO application_user;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON product_tags TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON orders TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON order_items TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON shipments TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON shipment_events TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON payment_transactions TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON invoices TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON invoice_items TO application_user;

GRANT SELECT, INSERT
    ON audit_events TO application_user;

GRANT SELECT, UPDATE
    ON customers TO support_user;

GRANT SELECT, UPDATE
    ON customer_addresses TO support_user;

GRANT SELECT
    ON categories TO support_user;

GRANT SELECT
    ON products TO support_user;

GRANT SELECT
    ON product_tags TO support_user;

GRANT SELECT, UPDATE
    ON orders TO support_user;

GRANT SELECT, UPDATE
    ON order_items TO support_user;

GRANT SELECT, UPDATE
    ON shipments TO support_user;

GRANT SELECT, INSERT
    ON shipment_events TO support_user;

GRANT SELECT
    ON payment_transactions TO support_user;

GRANT SELECT, UPDATE
    ON invoices TO support_user;

GRANT SELECT, UPDATE
    ON invoice_items TO support_user;

GRANT SELECT, INSERT
    ON audit_events TO support_user;

GRANT USAGE, SELECT
    ON SEQUENCE application_settings_setting_id_seq
    TO application_user;

GRANT USAGE, SELECT
    ON SEQUENCE customers_customer_id_seq
    TO application_user;

GRANT USAGE, SELECT
    ON SEQUENCE customer_addresses_address_id_seq
    TO application_user;

GRANT USAGE, SELECT
    ON SEQUENCE categories_category_id_seq
    TO application_user;

GRANT USAGE, SELECT
    ON SEQUENCE products_product_id_seq
    TO application_user;

GRANT USAGE, SELECT
    ON SEQUENCE orders_order_id_seq
    TO application_user;

GRANT USAGE, SELECT
    ON SEQUENCE order_items_order_item_id_seq
    TO application_user;

GRANT USAGE, SELECT
    ON SEQUENCE shipments_shipment_id_seq
    TO application_user;

GRANT USAGE, SELECT
    ON SEQUENCE shipment_events_shipment_event_id_seq
    TO application_user;

GRANT USAGE, SELECT
    ON SEQUENCE payment_transactions_payment_transaction_id_seq
    TO application_user;

GRANT USAGE, SELECT
    ON SEQUENCE invoices_invoice_id_seq
    TO application_user;

GRANT USAGE, SELECT
    ON SEQUENCE invoice_items_invoice_item_id_seq
    TO application_user;

GRANT USAGE, SELECT
    ON SEQUENCE audit_events_audit_event_id_seq
    TO application_user;

GRANT USAGE, SELECT
    ON SEQUENCE customers_customer_id_seq
    TO support_user;

GRANT USAGE, SELECT
    ON SEQUENCE customer_addresses_address_id_seq
    TO support_user;

GRANT USAGE, SELECT
    ON SEQUENCE shipment_events_shipment_event_id_seq
    TO support_user;

GRANT USAGE, SELECT
    ON SEQUENCE audit_events_audit_event_id_seq
    TO support_user;

GRANT SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO reporting_user;

GRANT SELECT
    ON ALL TABLES IN SCHEMA public
    TO reporting_user;