DROP VIEW IF EXISTS audit_event CASCADE;
DROP VIEW IF EXISTS order_summary CASCADE;
DROP VIEW IF EXISTS customer_activity CASCADE;

DROP TABLE IF EXISTS notification_delivery;
DROP TABLE IF EXISTS notification;
DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS sales_order;
DROP TABLE IF EXISTS product_inventory;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS product_category;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS application_setting;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;

CREATE USER app_admin
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    INHERIT;

CREATE USER app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    INHERIT;

CREATE USER app_reader
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    INHERIT;

CREATE TABLE application_setting (
    setting_id bigserial PRIMARY KEY,
    setting_key varchar(150) NOT NULL UNIQUE,
    setting_value text NOT NULL,
    description text,
    is_sensitive boolean NOT NULL DEFAULT false,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT application_setting_key_nonempty
        CHECK (length(btrim(setting_key)) > 0),
    CONSTRAINT application_setting_value_nonempty
        CHECK (length(btrim(setting_value)) > 0)
);

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(100) NOT NULL UNIQUE,
    first_name varchar(100) NOT NULL,
    last_name varchar(100) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    date_of_birth date,
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_first_name_nonempty
        CHECK (length(btrim(first_name)) > 0),
    CONSTRAINT customer_last_name_nonempty
        CHECK (length(btrim(last_name)) > 0),
    CONSTRAINT customer_email_normalized
        CHECK (email = lower(email)),
    CONSTRAINT customer_status_valid
        CHECK (customer_status IN ('active', 'inactive', 'suspended', 'prospect'))
);

CREATE TABLE customer_address (
    customer_address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_type varchar(20) NOT NULL DEFAULT 'shipping',
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(100) NOT NULL,
    state_region varchar(100),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT customer_address_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT customer_address_type_valid
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT customer_address_country_valid
        CHECK (country_code = upper(country_code) AND length(country_code) = 2),
    CONSTRAINT customer_address_line_nonempty
        CHECK (length(btrim(address_line_1)) > 0)
);

CREATE TABLE product_category (
    category_id bigserial PRIMARY KEY,
    parent_category_id bigint,
    category_code varchar(60) NOT NULL UNIQUE,
    category_name varchar(150) NOT NULL,
    category_description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_category_parent_fk
        FOREIGN KEY (parent_category_id) REFERENCES product_category (category_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT product_category_name_nonempty
        CHECK (length(btrim(category_name)) > 0),
    CONSTRAINT product_category_order_valid
        CHECK (display_order >= 0)
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    category_id bigint NOT NULL,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(200) NOT NULL,
    product_description text,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0,
    weight_grams numeric(12,3),
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_category_fk
        FOREIGN KEY (category_id) REFERENCES product_category (category_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT product_name_nonempty
        CHECK (length(btrim(product_name)) > 0),
    CONSTRAINT product_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT product_tax_rate_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT product_weight_valid
        CHECK (weight_grams IS NULL OR weight_grams >= 0)
);

CREATE TABLE product_inventory (
    inventory_id bigserial PRIMARY KEY,
    product_id bigint NOT NULL UNIQUE,
    warehouse_code varchar(40) NOT NULL,
    quantity_on_hand integer NOT NULL DEFAULT 0,
    quantity_reserved integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    last_counted_at timestamp with time zone,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_inventory_product_fk
        FOREIGN KEY (product_id) REFERENCES product (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT product_inventory_quantity_valid
        CHECK (quantity_on_hand >= 0 AND quantity_reserved >= 0),
    CONSTRAINT product_inventory_reservation_valid
        CHECK (quantity_reserved <= quantity_on_hand),
    CONSTRAINT product_inventory_threshold_valid
        CHECK (reorder_threshold >= 0)
);

CREATE TABLE sales_order (
    order_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    billing_address_id bigint,
    shipping_address_id bigint,
    order_number varchar(50) NOT NULL UNIQUE,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(14,2) NOT NULL DEFAULT 0,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    total_amount numeric(14,2) NOT NULL DEFAULT 0,
    placed_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT sales_order_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT sales_order_billing_address_fk
        FOREIGN KEY (billing_address_id) REFERENCES customer_address (customer_address_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT sales_order_shipping_address_fk
        FOREIGN KEY (shipping_address_id) REFERENCES customer_address (customer_address_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT sales_order_status_valid
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'completed', 'cancelled')),
    CONSTRAINT sales_order_currency_valid
        CHECK (currency_code = upper(currency_code) AND length(currency_code) = 3),
    CONSTRAINT sales_order_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND discount_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT sales_order_total_consistent
        CHECK (
            total_amount = subtotal_amount + tax_amount + shipping_amount - discount_amount
        )
);

CREATE TABLE order_item (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(14,2) NOT NULL,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_item_order_fk
        FOREIGN KEY (order_id) REFERENCES sales_order (order_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_item_product_fk
        FOREIGN KEY (product_id) REFERENCES product (product_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT order_item_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT order_item_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT order_item_tax_nonnegative
        CHECK (tax_amount >= 0),
    CONSTRAINT order_item_total_consistent
        CHECK (line_total = (quantity * unit_price) + tax_amount),
    CONSTRAINT order_item_order_product_unique
        UNIQUE (order_id, product_id)
);

CREATE TABLE payment_transaction (
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    provider_reference varchar(150) UNIQUE,
    payment_method varchar(30) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'initiated',
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    processed_at timestamp with time zone,
    failure_reason text,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_transaction_order_fk
        FOREIGN KEY (order_id) REFERENCES sales_order (order_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT payment_transaction_method_valid
        CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'cash')),
    CONSTRAINT payment_transaction_status_valid
        CHECK (payment_status IN ('initiated', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payment_transaction_amount_positive
        CHECK (amount > 0),
    CONSTRAINT payment_transaction_currency_valid
        CHECK (currency_code = upper(currency_code) AND length(currency_code) = 3)
);

CREATE TABLE notification (
    notification_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL,
    notification_type varchar(40) NOT NULL,
    subject varchar(250) NOT NULL,
    message_body text NOT NULL,
    notification_status varchar(30) NOT NULL DEFAULT 'queued',
    scheduled_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    sent_at timestamp with time zone,
    created_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT notification_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT notification_type_valid
        CHECK (notification_type IN ('email', 'sms', 'push', 'system')),
    CONSTRAINT notification_status_valid
        CHECK (notification_status IN ('queued', 'processing', 'sent', 'failed', 'cancelled')),
    CONSTRAINT notification_subject_nonempty
        CHECK (length(btrim(subject)) > 0),
    CONSTRAINT notification_message_nonempty
        CHECK (length(btrim(message_body)) > 0)
);

CREATE TABLE notification_delivery (
    delivery_id bigserial PRIMARY KEY,
    notification_id bigint NOT NULL,
    attempt_number integer NOT NULL DEFAULT 1,
    provider_name varchar(80),
    provider_message_id varchar(150),
    delivery_status varchar(30) NOT NULL DEFAULT 'pending',
    response_code integer,
    response_message text,
    attempted_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT notification_delivery_notification_fk
        FOREIGN KEY (notification_id) REFERENCES notification (notification_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT notification_delivery_attempt_valid
        CHECK (attempt_number > 0),
    CONSTRAINT notification_delivery_status_valid
        CHECK (delivery_status IN ('pending', 'accepted', 'delivered', 'bounced', 'failed')),
    CONSTRAINT notification_delivery_response_code_valid
        CHECK (response_code IS NULL OR response_code BETWEEN 100 AND 599),
    CONSTRAINT notification_delivery_unique_attempt
        UNIQUE (notification_id, attempt_number)
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    customer_id bigint,
    order_id bigint,
    event_type varchar(80) NOT NULL,
    actor_name varchar(150) NOT NULL,
    event_description text NOT NULL,
    event_payload json,
    occurred_at timestamp with time zone NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_event_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer (customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT audit_event_order_fk
        FOREIGN KEY (order_id) REFERENCES sales_order (order_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT audit_event_type_nonempty
        CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_event_actor_nonempty
        CHECK (length(btrim(actor_name)) > 0),
    CONSTRAINT audit_event_description_nonempty
        CHECK (length(btrim(event_description)) > 0)
);

CREATE INDEX customer_status_created_idx
    ON customer (customer_status, created_at DESC);

CREATE INDEX customer_address_customer_type_idx
    ON customer_address (customer_id, address_type, is_default DESC);

CREATE INDEX product_category_active_order_idx
    ON product_category (is_active, display_order, category_name);

CREATE INDEX product_active_category_idx
    ON product (category_id, is_active, product_name);

CREATE INDEX product_inventory_reorder_idx
    ON product_inventory (warehouse_code, quantity_on_hand, reorder_threshold);

CREATE INDEX sales_order_customer_status_idx
    ON sales_order (customer_id, order_status, created_at DESC);

CREATE INDEX sales_order_placed_at_idx
    ON sales_order (placed_at DESC);

CREATE INDEX order_item_product_idx
    ON order_item (product_id, order_id);

CREATE INDEX payment_transaction_order_status_idx
    ON payment_transaction (order_id, payment_status, created_at DESC);

CREATE INDEX notification_customer_status_idx
    ON notification (customer_id, notification_status, scheduled_at);

CREATE INDEX audit_event_customer_occurred_idx
    ON audit_event (customer_id, occurred_at DESC);

CREATE INDEX audit_event_order_occurred_idx
    ON audit_event (order_id, occurred_at DESC);

REVOKE ALL ON TABLE application_setting FROM PUBLIC;
REVOKE ALL ON TABLE customer FROM PUBLIC;
REVOKE ALL ON TABLE customer_address FROM PUBLIC;
REVOKE ALL ON TABLE product_category FROM PUBLIC;
REVOKE ALL ON TABLE product FROM PUBLIC;
REVOKE ALL ON TABLE product_inventory FROM PUBLIC;
REVOKE ALL ON TABLE sales_order FROM PUBLIC;
REVOKE ALL ON TABLE order_item FROM PUBLIC;
REVOKE ALL ON TABLE payment_transaction FROM PUBLIC;
REVOKE ALL ON TABLE notification FROM PUBLIC;
REVOKE ALL ON TABLE notification_delivery FROM PUBLIC;
REVOKE ALL ON TABLE audit_event FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_reader;

GRANT ALL PRIVILEGES ON TABLE application_setting TO app_admin;
GRANT ALL PRIVILEGES ON TABLE customer TO app_admin;
GRANT ALL PRIVILEGES ON TABLE customer_address TO app_admin;
GRANT ALL PRIVILEGES ON TABLE product_category TO app_admin;
GRANT ALL PRIVILEGES ON TABLE product TO app_admin;
GRANT ALL PRIVILEGES ON TABLE product_inventory TO app_admin;
GRANT ALL PRIVILEGES ON TABLE sales_order TO app_admin;
GRANT ALL PRIVILEGES ON TABLE order_item TO app_admin;
GRANT ALL PRIVILEGES ON TABLE payment_transaction TO app_admin;
GRANT ALL PRIVILEGES ON TABLE notification TO app_admin;
GRANT ALL PRIVILEGES ON TABLE notification_delivery TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_event TO app_admin;

GRANT SELECT ON TABLE application_setting TO app_reader;
GRANT SELECT ON TABLE customer TO app_reader;
GRANT SELECT ON TABLE customer_address TO app_reader;
GRANT SELECT ON TABLE product_category TO app_reader;
GRANT SELECT ON TABLE product TO app_reader;
GRANT SELECT ON TABLE product_inventory TO app_reader;
GRANT SELECT ON TABLE sales_order TO app_reader;
GRANT SELECT ON TABLE order_item TO app_reader;
GRANT SELECT ON TABLE payment_transaction TO app_reader;
GRANT SELECT ON TABLE notification TO app_reader;
GRANT SELECT ON TABLE notification_delivery TO app_reader;
GRANT SELECT ON TABLE audit_event TO app_reader;

GRANT SELECT, INSERT, UPDATE ON TABLE customer TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_address TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product_category TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE product_inventory TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE sales_order TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_item TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE payment_transaction TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE notification TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE notification_delivery TO app_writer;
GRANT INSERT ON TABLE audit_event TO app_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

GRANT app_reader TO app_writer;
GRANT app_reader TO app_admin;
GRANT app_writer TO app_admin;