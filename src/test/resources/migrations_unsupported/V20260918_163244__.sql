DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS shipment_items;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS product_reviews;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS categories;
DROP TABLE IF EXISTS customer_addresses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS application_settings;
DROP TABLE IF EXISTS api_keys;
DROP TABLE IF EXISTS security_events;
DROP ROLE IF EXISTS ecommerce_api;
DROP ROLE IF EXISTS ecommerce_reporting;
DROP ROLE IF EXISTS ecommerce_readonly;
DROP ROLE IF EXISTS ecommerce_admin;

CREATE USER ecommerce_admin
WITH LOGIN
PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER ecommerce_api
WITH LOGIN
PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER ecommerce_reporting
WITH LOGIN
PASSWORD 'iAmAHighlySecure!Password!1';

CREATE USER ecommerce_readonly
WITH LOGIN
PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE customers (
    customer_id bigint PRIMARY KEY,
    external_reference varchar(80) NOT NULL UNIQUE,
    email varchar(320) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    phone_number varchar(40),
    date_of_birth date,
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    account_balance numeric(14,2) NOT NULL DEFAULT 0.00,
    profile_metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customers_status_valid
        CHECK (customer_status IN ('active', 'inactive', 'suspended', 'pending')),
    CONSTRAINT customers_balance_nonnegative
        CHECK (account_balance >= 0)
);

CREATE TABLE customer_addresses (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(20) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code varchar(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_addresses_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT customer_addresses_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_addresses_country_valid
        CHECK (length(country_code) = 2)
);

CREATE TABLE categories (
    category_id bigint PRIMARY KEY,
    parent_category_id bigint,
    category_name varchar(180) NOT NULL UNIQUE,
    category_slug varchar(220) NOT NULL UNIQUE,
    description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT categories_parent_fk
        FOREIGN KEY (parent_category_id) REFERENCES categories (category_id),
    CONSTRAINT categories_display_order_valid
        CHECK (display_order >= 0)
);

CREATE TABLE products (
    product_id bigint PRIMARY KEY,
    category_id bigint NOT NULL,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    cost_price numeric(14,2) NOT NULL,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    product_status varchar(30) NOT NULL DEFAULT 'active',
    attributes json,
    published_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_category_fk
        FOREIGN KEY (category_id) REFERENCES categories (category_id),
    CONSTRAINT products_price_valid
        CHECK (unit_price >= 0 AND cost_price >= 0),
    CONSTRAINT products_inventory_valid
        CHECK (inventory_quantity >= 0 AND reorder_threshold >= 0),
    CONSTRAINT products_status_valid
        CHECK (product_status IN ('draft', 'active', 'archived', 'discontinued')),
    CONSTRAINT products_currency_valid
        CHECK (length(currency_code) = 3)
);

CREATE TABLE product_reviews (
    review_id bigint PRIMARY KEY,
    product_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    rating smallint NOT NULL,
    review_title varchar(240),
    review_body text,
    is_verified_purchase boolean NOT NULL DEFAULT false,
    is_published boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_reviews_product_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT product_reviews_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT product_reviews_rating_valid
        CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT product_reviews_unique_customer_product
        UNIQUE (product_id, customer_id)
);

CREATE TABLE orders (
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    billing_address_id bigint,
    shipping_address_id bigint,
    order_number varchar(60) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    payment_status varchar(30) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(30) NOT NULL DEFAULT 'unfulfilled',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    notes text,
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT orders_billing_address_fk
        FOREIGN KEY (billing_address_id) REFERENCES customer_addresses (address_id),
    CONSTRAINT orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id) REFERENCES customer_addresses (address_id),
    CONSTRAINT orders_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'cancelled', 'completed', 'refunded')),
    CONSTRAINT orders_payment_status_valid
        CHECK (payment_status IN ('unpaid', 'authorized', 'paid', 'failed', 'refunded')),
    CONSTRAINT orders_fulfillment_status_valid
        CHECK (fulfillment_status IN ('unfulfilled', 'processing', 'shipped', 'delivered', 'returned')),
    CONSTRAINT orders_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        )
);

CREATE TABLE order_items (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    product_sku varchar(80) NOT NULL,
    product_name varchar(240) NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT order_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT order_items_amounts_valid
        CHECK (
            unit_price >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND line_total >= 0
        ),
    CONSTRAINT order_items_order_product_unique
        UNIQUE (order_id, product_id)
);

CREATE TABLE shipments (
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    tracking_number varchar(120) UNIQUE,
    carrier_name varchar(120),
    shipment_status varchar(30) NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    shipping_address json NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_order_fk
        FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT shipments_status_valid
        CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'delivered', 'returned')),
    CONSTRAINT shipments_delivery_sequence_valid
        CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE shipment_items (
    shipment_item_id bigint PRIMARY KEY,
    shipment_id bigint NOT NULL,
    order_item_id bigint NOT NULL,
    quantity integer NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_items_shipment_fk
        FOREIGN KEY (shipment_id) REFERENCES shipments (shipment_id),
    CONSTRAINT shipment_items_order_item_fk
        FOREIGN KEY (order_item_id) REFERENCES order_items (order_item_id),
    CONSTRAINT shipment_items_quantity_valid
        CHECK (quantity > 0),
    CONSTRAINT shipment_items_unique_item
        UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE payment_transactions (
    transaction_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    transaction_reference varchar(120) NOT NULL UNIQUE,
    provider_name varchar(80) NOT NULL,
    transaction_type varchar(30) NOT NULL,
    transaction_status varchar(30) NOT NULL,
    amount numeric(14,2) NOT NULL,
    currency_code varchar(3) NOT NULL DEFAULT 'USD',
    provider_response json,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT payment_transactions_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT payment_transactions_type_valid
        CHECK (transaction_type IN ('authorization', 'capture', 'refund', 'void')),
    CONSTRAINT payment_transactions_status_valid
        CHECK (transaction_status IN ('pending', 'approved', 'declined', 'failed')),
    CONSTRAINT payment_transactions_amount_valid
        CHECK (amount > 0),
    CONSTRAINT payment_transactions_currency_valid
        CHECK (length(currency_code) = 3)
);

CREATE TABLE api_keys (
    api_key_id bigint PRIMARY KEY,
    customer_id bigint,
    key_name varchar(120) NOT NULL,
    key_digest varchar(255) NOT NULL UNIQUE,
    key_status varchar(30) NOT NULL DEFAULT 'active',
    last_used_at timestamptz,
    expires_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT api_keys_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT api_keys_status_valid
        CHECK (key_status IN ('active', 'revoked', 'expired')),
    CONSTRAINT api_keys_expiration_valid
        CHECK (expires_at IS NULL OR expires_at > created_at)
);

CREATE TABLE application_settings (
    setting_id bigint PRIMARY KEY,
    setting_key varchar(180) NOT NULL UNIQUE,
    setting_value text NOT NULL,
    value_type varchar(30) NOT NULL,
    is_sensitive boolean NOT NULL DEFAULT false,
    description text,
    updated_by varchar(120),
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_settings_type_valid
        CHECK (value_type IN ('text', 'integer', 'numeric', 'boolean', 'json'))
);

CREATE TABLE security_events (
    security_event_id bigint PRIMARY KEY,
    actor_user varchar(120),
    event_type varchar(80) NOT NULL,
    event_source varchar(120) NOT NULL,
    subject_reference varchar(180),
    event_payload json,
    succeeded boolean NOT NULL DEFAULT true,
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_log (
    audit_id bigint PRIMARY KEY,
    table_name varchar(180) NOT NULL,
    operation_name varchar(20) NOT NULL,
    record_identifier varchar(180) NOT NULL,
    changed_by varchar(120),
    old_values json,
    new_values json,
    correlation_id varchar(120),
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_log_operation_valid
        CHECK (operation_name IN ('insert', 'update', 'delete'))
);

CREATE INDEX IF NOT EXISTS customers_status_idx
    ON customers (customer_status);

CREATE INDEX IF NOT EXISTS customers_created_at_idx
    ON customers (created_at);

CREATE INDEX IF NOT EXISTS customer_addresses_customer_idx
    ON customer_addresses (customer_id, address_type);

CREATE INDEX IF NOT EXISTS categories_parent_idx
    ON categories (parent_category_id);

CREATE INDEX IF NOT EXISTS products_category_status_idx
    ON products (category_id, product_status);

CREATE INDEX IF NOT EXISTS products_name_search_idx
    ON products (lower(product_name));

CREATE INDEX IF NOT EXISTS product_reviews_product_rating_idx
    ON product_reviews (product_id, rating);

CREATE INDEX IF NOT EXISTS orders_customer_created_idx
    ON orders (customer_id, created_at DESC);

CREATE INDEX IF NOT EXISTS orders_status_payment_idx
    ON orders (order_status, payment_status);

CREATE INDEX IF NOT EXISTS order_items_order_idx
    ON order_items (order_id);

CREATE INDEX IF NOT EXISTS shipments_order_status_idx
    ON shipments (order_id, shipment_status);

CREATE INDEX IF NOT EXISTS payment_transactions_order_idx
    ON payment_transactions (order_id, created_at DESC);

CREATE INDEX IF NOT EXISTS security_events_type_time_idx
    ON security_events (event_type, occurred_at DESC);

CREATE INDEX IF NOT EXISTS audit_log_table_record_idx
    ON audit_log (table_name, record_identifier, created_at DESC);

GRANT USAGE ON SCHEMA public TO ecommerce_admin;
GRANT USAGE ON SCHEMA public TO ecommerce_api;
GRANT USAGE ON SCHEMA public TO ecommerce_reporting;
GRANT USAGE ON SCHEMA public TO ecommerce_readonly;

GRANT ALL PRIVILEGES ON customers TO ecommerce_admin;
GRANT ALL PRIVILEGES ON customer_addresses TO ecommerce_admin;
GRANT ALL PRIVILEGES ON categories TO ecommerce_admin;
GRANT ALL PRIVILEGES ON products TO ecommerce_admin;
GRANT ALL PRIVILEGES ON product_reviews TO ecommerce_admin;
GRANT ALL PRIVILEGES ON orders TO ecommerce_admin;
GRANT ALL PRIVILEGES ON order_items TO ecommerce_admin;
GRANT ALL PRIVILEGES ON shipments TO ecommerce_admin;
GRANT ALL PRIVILEGES ON shipment_items TO ecommerce_admin;
GRANT ALL PRIVILEGES ON payment_transactions TO ecommerce_admin;
GRANT ALL PRIVILEGES ON api_keys TO ecommerce_admin;
GRANT ALL PRIVILEGES ON application_settings TO ecommerce_admin;
GRANT ALL PRIVILEGES ON security_events TO ecommerce_admin;
GRANT ALL PRIVILEGES ON audit_log TO ecommerce_admin;

GRANT SELECT, INSERT, UPDATE ON customers TO ecommerce_api;
GRANT SELECT, INSERT, UPDATE ON customer_addresses TO ecommerce_api;
GRANT SELECT ON categories TO ecommerce_api;
GRANT SELECT, INSERT, UPDATE ON products TO ecommerce_api;
GRANT SELECT, INSERT, UPDATE ON product_reviews TO ecommerce_api;
GRANT SELECT, INSERT, UPDATE ON orders TO ecommerce_api;
GRANT SELECT, INSERT, UPDATE ON order_items TO ecommerce_api;
GRANT SELECT, INSERT, UPDATE ON shipments TO ecommerce_api;
GRANT SELECT, INSERT, UPDATE ON shipment_items TO ecommerce_api;
GRANT SELECT, INSERT, UPDATE ON payment_transactions TO ecommerce_api;
GRANT SELECT, INSERT, UPDATE ON api_keys TO ecommerce_api;
GRANT SELECT ON application_settings TO ecommerce_api;
GRANT INSERT ON security_events TO ecommerce_api;
GRANT INSERT ON audit_log TO ecommerce_api;

GRANT SELECT ON customers TO ecommerce_reporting;
GRANT SELECT ON customer_addresses TO ecommerce_reporting;
GRANT SELECT ON categories TO ecommerce_reporting;
GRANT SELECT ON products TO ecommerce_reporting;
GRANT SELECT ON product_reviews TO ecommerce_reporting;
GRANT SELECT ON orders TO ecommerce_reporting;
GRANT SELECT ON order_items TO ecommerce_reporting;
GRANT SELECT ON shipments TO ecommerce_reporting;
GRANT SELECT ON shipment_items TO ecommerce_reporting;
GRANT SELECT ON payment_transactions TO ecommerce_reporting;
GRANT SELECT ON security_events TO ecommerce_reporting;
GRANT SELECT ON audit_log TO ecommerce_reporting;

GRANT SELECT ON categories TO ecommerce_readonly;
GRANT SELECT ON products TO ecommerce_readonly;
GRANT SELECT ON product_reviews TO ecommerce_readonly;
GRANT SELECT ON application_settings TO ecommerce_readonly;