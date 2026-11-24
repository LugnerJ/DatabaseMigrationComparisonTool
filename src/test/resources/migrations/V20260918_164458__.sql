DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS shipment_events;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS customer_orders;
DROP TABLE IF EXISTS product_reviews;
DROP TABLE IF EXISTS inventory_movements;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS warehouses;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS application_settings;

DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE TABLE application_settings (
    setting_key text PRIMARY KEY,
    setting_value text NOT NULL,
    description text,
    is_secret boolean NOT NULL DEFAULT false,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_settings_key_not_blank
        CHECK (length(btrim(setting_key)) > 0),
    CONSTRAINT application_settings_value_not_blank
        CHECK (length(btrim(setting_value)) > 0)
);

CREATE TABLE customers (
    customer_id bigint PRIMARY KEY,
    external_reference text NOT NULL UNIQUE,
    email_address text NOT NULL UNIQUE,
    display_name text NOT NULL,
    phone_number text,
    status text NOT NULL DEFAULT 'active',
    preferred_currency character(3) NOT NULL DEFAULT 'USD',
    marketing_consent boolean NOT NULL DEFAULT false,
    registered_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_seen_at timestamp with time zone,
    CONSTRAINT customers_external_reference_not_blank
        CHECK (length(btrim(external_reference)) >= 3),
    CONSTRAINT customers_email_format
        CHECK (position('@' in email_address) > 1),
    CONSTRAINT customers_display_name_not_blank
        CHECK (length(btrim(display_name)) >= 2),
    CONSTRAINT customers_status_allowed
        CHECK (status IN ('active', 'inactive', 'suspended', 'pending')),
    CONSTRAINT customers_currency_format
        CHECK (preferred_currency ~ '^[A-Z]{3}$'),
    CONSTRAINT customers_last_seen_after_registration
        CHECK (last_seen_at IS NULL OR last_seen_at >= registered_at)
);

CREATE TABLE warehouses (
    warehouse_id bigint PRIMARY KEY,
    warehouse_code text NOT NULL UNIQUE,
    warehouse_name text NOT NULL,
    country_code character(2) NOT NULL,
    city_name text NOT NULL,
    address_line text NOT NULL,
    postal_code text,
    capacity_units numeric(18,3) NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    opened_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT warehouses_code_not_blank
        CHECK (length(btrim(warehouse_code)) >= 2),
    CONSTRAINT warehouses_name_not_blank
        CHECK (length(btrim(warehouse_name)) >= 2),
    CONSTRAINT warehouses_country_code_format
        CHECK (country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT warehouses_capacity_nonnegative
        CHECK (capacity_units >= 0),
    CONSTRAINT warehouses_address_not_blank
        CHECK (length(btrim(address_line)) >= 5)
);

CREATE TABLE products (
    product_id bigint PRIMARY KEY,
    sku text NOT NULL UNIQUE,
    product_name text NOT NULL,
    product_description text,
    category_name text NOT NULL,
    unit_price numeric(19,4) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    weight_kg numeric(12,4),
    is_discontinued boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_sku_not_blank
        CHECK (length(btrim(sku)) >= 3),
    CONSTRAINT products_name_not_blank
        CHECK (length(btrim(product_name)) >= 2),
    CONSTRAINT products_category_not_blank
        CHECK (length(btrim(category_name)) >= 2),
    CONSTRAINT products_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_weight_positive
        CHECK (weight_kg IS NULL OR weight_kg > 0)
);

CREATE TABLE inventory_movements (
    movement_id bigint PRIMARY KEY,
    product_id bigint NOT NULL,
    warehouse_id bigint NOT NULL,
    movement_type text NOT NULL,
    quantity numeric(18,3) NOT NULL,
    reference_code text,
    movement_reason text NOT NULL,
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    recorded_by text NOT NULL,
    CONSTRAINT inventory_movements_product_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT inventory_movements_warehouse_fk
        FOREIGN KEY (warehouse_id) REFERENCES warehouses (warehouse_id),
    CONSTRAINT inventory_movements_type_allowed
        CHECK (movement_type IN ('receipt', 'shipment', 'adjustment', 'return', 'transfer')),
    CONSTRAINT inventory_movements_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT inventory_movements_reason_not_blank
        CHECK (length(btrim(movement_reason)) >= 3),
    CONSTRAINT inventory_movements_recorded_by_not_blank
        CHECK (length(btrim(recorded_by)) >= 2)
);

CREATE TABLE product_reviews (
    review_id bigint PRIMARY KEY,
    product_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    rating smallint NOT NULL,
    review_title text,
    review_body text,
    review_status text NOT NULL DEFAULT 'pending',
    submitted_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    published_at timestamp with time zone,
    CONSTRAINT product_reviews_product_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT product_reviews_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT product_reviews_unique_customer_product
        UNIQUE (product_id, customer_id),
    CONSTRAINT product_reviews_rating_valid
        CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT product_reviews_status_allowed
        CHECK (review_status IN ('pending', 'approved', 'rejected', 'archived')),
    CONSTRAINT product_reviews_title_not_empty
        CHECK (review_title IS NULL OR length(btrim(review_title)) >= 3),
    CONSTRAINT product_reviews_publication_time_valid
        CHECK (published_at IS NULL OR published_at >= submitted_at)
);

CREATE TABLE customer_orders (
    order_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    order_number text NOT NULL UNIQUE,
    order_status text NOT NULL DEFAULT 'draft',
    currency_code character(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(19,4) NOT NULL DEFAULT 0,
    discount_amount numeric(19,4) NOT NULL DEFAULT 0,
    tax_amount numeric(19,4) NOT NULL DEFAULT 0,
    shipping_amount numeric(19,4) NOT NULL DEFAULT 0,
    total_amount numeric(19,4) NOT NULL DEFAULT 0,
    placed_at timestamp with time zone,
    fulfilled_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_orders_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    CONSTRAINT customer_orders_number_not_blank
        CHECK (length(btrim(order_number)) >= 5),
    CONSTRAINT customer_orders_status_allowed
        CHECK (order_status IN ('draft', 'placed', 'paid', 'processing', 'shipped', 'cancelled', 'completed')),
    CONSTRAINT customer_orders_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT customer_orders_subtotal_nonnegative
        CHECK (subtotal_amount >= 0),
    CONSTRAINT customer_orders_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT customer_orders_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT customer_orders_shipping_nonnegative
        CHECK (shipping_amount >= 0),
    CONSTRAINT customer_orders_total_nonnegative
        CHECK (total_amount >= 0),
    CONSTRAINT customer_orders_total_matches_components
        CHECK (total_amount = subtotal_amount - discount_amount + tax_amount + shipping_amount),
    CONSTRAINT customer_orders_placement_time_valid
        CHECK (placed_at IS NULL OR placed_at >= created_at),
    CONSTRAINT customer_orders_fulfillment_time_valid
        CHECK (fulfilled_at IS NULL OR placed_at IS NOT NULL AND fulfilled_at >= placed_at)
);

CREATE TABLE order_items (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity numeric(18,3) NOT NULL,
    unit_price numeric(19,4) NOT NULL,
    discount_amount numeric(19,4) NOT NULL DEFAULT 0,
    tax_amount numeric(19,4) NOT NULL DEFAULT 0,
    line_total numeric(19,4) NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_orders (order_id),
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT order_items_unique_product_per_order
        UNIQUE (order_id, product_id),
    CONSTRAINT order_items_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_items_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT order_items_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT order_items_line_total_nonnegative
        CHECK (line_total >= 0),
    CONSTRAINT order_items_line_total_matches_components
        CHECK (line_total = quantity * unit_price - discount_amount + tax_amount)
);

CREATE TABLE payment_transactions (
    payment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    transaction_reference text NOT NULL UNIQUE,
    payment_provider text NOT NULL,
    payment_method text NOT NULL,
    transaction_status text NOT NULL DEFAULT 'initiated',
    amount numeric(19,4) NOT NULL,
    currency_code character(3) NOT NULL,
    provider_response text,
    processed_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transactions_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_orders (order_id),
    CONSTRAINT payment_transactions_reference_not_blank
        CHECK (length(btrim(transaction_reference)) >= 6),
    CONSTRAINT payment_transactions_provider_not_blank
        CHECK (length(btrim(payment_provider)) >= 2),
    CONSTRAINT payment_transactions_method_allowed
        CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'cash', 'voucher')),
    CONSTRAINT payment_transactions_status_allowed
        CHECK (transaction_status IN ('initiated', 'authorized', 'captured', 'failed', 'refunded', 'voided')),
    CONSTRAINT payment_transactions_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payment_transactions_currency_format
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT payment_transactions_processed_time_valid
        CHECK (processed_at IS NULL OR processed_at >= created_at)
);

CREATE TABLE shipment_events (
    shipment_event_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    warehouse_id bigint,
    event_code text NOT NULL,
    event_description text NOT NULL,
    tracking_number text,
    event_location text,
    occurred_at timestamp with time zone NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipment_events_order_fk
        FOREIGN KEY (order_id) REFERENCES customer_orders (order_id),
    CONSTRAINT shipment_events_warehouse_fk
        FOREIGN KEY (warehouse_id) REFERENCES warehouses (warehouse_id),
    CONSTRAINT shipment_events_code_allowed
        CHECK (event_code IN ('created', 'packed', 'dispatched', 'in_transit', 'delivered', 'returned', 'exception')),
    CONSTRAINT shipment_events_description_not_blank
        CHECK (length(btrim(event_description)) >= 3),
    CONSTRAINT shipment_events_time_valid
        CHECK (occurred_at <= CURRENT_TIMESTAMP)
);

CREATE TABLE audit_log (
    audit_id bigint PRIMARY KEY,
    entity_name text NOT NULL,
    entity_identifier text NOT NULL,
    action_name text NOT NULL,
    actor_name text NOT NULL,
    previous_values text,
    new_values text,
    request_identifier text,
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_log_entity_name_not_blank
        CHECK (length(btrim(entity_name)) >= 2),
    CONSTRAINT audit_log_entity_identifier_not_blank
        CHECK (length(btrim(entity_identifier)) >= 1),
    CONSTRAINT audit_log_action_name_not_blank
        CHECK (length(btrim(action_name)) >= 2),
    CONSTRAINT audit_log_actor_name_not_blank
        CHECK (length(btrim(actor_name)) >= 2)
);

CREATE INDEX customers_status_registered_at_idx
    ON customers (status, registered_at);

CREATE INDEX products_category_active_idx
    ON products (category_name, is_discontinued);

CREATE INDEX inventory_movements_product_warehouse_time_idx
    ON inventory_movements (product_id, warehouse_id, occurred_at);

CREATE INDEX product_reviews_product_status_idx
    ON product_reviews (product_id, review_status, submitted_at);

CREATE INDEX customer_orders_customer_status_idx
    ON customer_orders (customer_id, order_status, created_at);

CREATE INDEX order_items_product_order_idx
    ON order_items (product_id, order_id);

CREATE INDEX payment_transactions_order_status_idx
    ON payment_transactions (order_id, transaction_status, created_at);

CREATE INDEX shipment_events_order_occurred_idx
    ON shipment_events (order_id, occurred_at);

CREATE INDEX audit_log_entity_time_idx
    ON audit_log (entity_name, entity_identifier, occurred_at);

REVOKE ALL PRIVILEGES ON TABLE application_settings FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customers FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE warehouses FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE products FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE inventory_movements FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE product_reviews FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer_orders FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE order_items FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE payment_transactions FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE shipment_events FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_log FROM PUBLIC;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_owner;

GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON inventory_movements TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON product_reviews TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment_transactions TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment_events TO app_writer;
GRANT INSERT ON audit_log TO app_writer;

GRANT SELECT ON application_settings TO app_reader;
GRANT SELECT ON customers TO app_reader;
GRANT SELECT ON warehouses TO app_reader;
GRANT SELECT ON products TO app_reader;
GRANT SELECT ON inventory_movements TO app_reader;
GRANT SELECT ON product_reviews TO app_reader;
GRANT SELECT ON customer_orders TO app_reader;
GRANT SELECT ON order_items TO app_reader;
GRANT SELECT ON payment_transactions TO app_reader;
GRANT SELECT ON shipment_events TO app_reader;
GRANT SELECT ON audit_log TO app_reader;

GRANT app_reader TO app_writer;