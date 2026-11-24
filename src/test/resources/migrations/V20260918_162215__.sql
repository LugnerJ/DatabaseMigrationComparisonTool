DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS shipments;
DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS inventory;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS addresses;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS app_users;

DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_readonly TO app_service;
GRANT app_writer TO app_service;
GRANT app_writer TO app_admin;

CREATE TABLE app_users (
    user_id bigserial PRIMARY KEY,
    username varchar(120) NOT NULL UNIQUE,
    email varchar(320) NOT NULL UNIQUE,
    password_hash text NOT NULL,
    display_name varchar(200) NOT NULL,
    is_active boolean NOT NULL DEFAULT true,
    is_verified boolean NOT NULL DEFAULT false,
    login_attempts integer NOT NULL DEFAULT 0,
    last_login_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT app_users_username_expression_chk
        CHECK (length(btrim(username)) >= 3 AND username = btrim(username)),
    CONSTRAINT app_users_email_expression_chk
        CHECK (position('@' IN email) > 1 AND length(email) <= 320),
    CONSTRAINT app_users_login_attempts_chk
        CHECK (login_attempts >= 0 AND login_attempts <= 100)
);

CREATE TABLE products (
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    description text,
    unit_price numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT products_sku_expression_chk
        CHECK (length(btrim(sku)) >= 2 AND sku = upper(btrim(sku))),
    CONSTRAINT products_name_expression_chk
        CHECK (length(btrim(product_name)) >= 2),
    CONSTRAINT products_price_expression_chk
        CHECK (unit_price >= 0.00 AND unit_price < 1000000000.00),
    CONSTRAINT products_currency_expression_chk
        CHECK (currency_code = upper(currency_code) AND currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE addresses (
    address_id bigserial PRIMARY KEY,
    user_id bigint NOT NULL,
    address_type varchar(30) NOT NULL DEFAULT 'shipping',
    recipient_name varchar(200) NOT NULL,
    address_line_1 varchar(240) NOT NULL,
    address_line_2 varchar(240),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(40) NOT NULL,
    country_code char(2) NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT addresses_user_fk
        FOREIGN KEY (user_id) REFERENCES app_users (user_id),
    CONSTRAINT addresses_type_chk
        CHECK (address_type IN ('billing', 'shipping', 'other')),
    CONSTRAINT addresses_country_chk
        CHECK (country_code = upper(country_code) AND country_code ~ '^[A-Z]{2}$'),
    CONSTRAINT addresses_recipient_chk
        CHECK (length(btrim(recipient_name)) >= 2),
    CONSTRAINT addresses_postal_chk
        CHECK (length(btrim(postal_code)) >= 2)
);

CREATE TABLE orders (
    order_id bigserial PRIMARY KEY,
    order_number varchar(40) NOT NULL UNIQUE,
    user_id bigint NOT NULL,
    billing_address_id bigint,
    shipping_address_id bigint,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    subtotal numeric(14,2) NOT NULL DEFAULT 0.00,
    tax_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    shipping_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    total_amount numeric(14,2) NOT NULL DEFAULT 0.00,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    notes text,
    placed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT orders_user_fk
        FOREIGN KEY (user_id) REFERENCES app_users (user_id),
    CONSTRAINT orders_billing_address_fk
        FOREIGN KEY (billing_address_id) REFERENCES addresses (address_id),
    CONSTRAINT orders_shipping_address_fk
        FOREIGN KEY (shipping_address_id) REFERENCES addresses (address_id),
    CONSTRAINT orders_number_expression_chk
        CHECK (order_number = upper(order_number) AND length(order_number) >= 6),
    CONSTRAINT orders_status_chk
        CHECK (order_status IN ('pending', 'confirmed', 'processing', 'shipped', 'delivered', 'cancelled', 'refunded')),
    CONSTRAINT orders_amounts_chk
        CHECK (
            subtotal >= 0.00
            AND tax_amount >= 0.00
            AND shipping_amount >= 0.00
            AND discount_amount >= 0.00
            AND total_amount >= 0.00
            AND total_amount = subtotal + tax_amount + shipping_amount - discount_amount
        ),
    CONSTRAINT orders_currency_chk
        CHECK (currency_code = upper(currency_code) AND currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE order_items (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    line_discount numeric(14,2) NOT NULL DEFAULT 0.00,
    line_total numeric(14,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_items_order_fk
        FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT order_items_product_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT order_items_quantity_chk
        CHECK (quantity > 0 AND quantity <= 100000),
    CONSTRAINT order_items_price_chk
        CHECK (unit_price >= 0.00 AND line_discount >= 0.00),
    CONSTRAINT order_items_total_chk
        CHECK (line_total = (quantity * unit_price) - line_discount AND line_total >= 0.00),
    CONSTRAINT order_items_unique_product
        UNIQUE (order_id, product_id)
);

CREATE TABLE payments (
    payment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    payment_reference varchar(120) NOT NULL UNIQUE,
    payment_method varchar(40) NOT NULL,
    payment_status varchar(30) NOT NULL DEFAULT 'authorized',
    amount numeric(14,2) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_response text,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payments_order_fk
        FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT payments_method_chk
        CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'cash', 'other')),
    CONSTRAINT payments_status_chk
        CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payments_amount_chk
        CHECK (amount > 0.00),
    CONSTRAINT payments_currency_chk
        CHECK (currency_code = upper(currency_code) AND currency_code ~ '^[A-Z]{3}$')
);

CREATE TABLE shipments (
    shipment_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL,
    address_id bigint NOT NULL,
    carrier_name varchar(120),
    tracking_number varchar(160) UNIQUE,
    shipment_status varchar(30) NOT NULL DEFAULT 'pending',
    shipped_at timestamptz,
    delivered_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT shipments_order_fk
        FOREIGN KEY (order_id) REFERENCES orders (order_id),
    CONSTRAINT shipments_address_fk
        FOREIGN KEY (address_id) REFERENCES addresses (address_id),
    CONSTRAINT shipments_status_chk
        CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'in_transit', 'delivered', 'lost', 'returned')),
    CONSTRAINT shipments_delivery_dates_chk
        CHECK (delivered_at IS NULL OR shipped_at IS NULL OR delivered_at >= shipped_at)
);

CREATE TABLE inventory (
    inventory_id bigserial PRIMARY KEY,
    product_id bigint NOT NULL UNIQUE,
    warehouse_code varchar(40) NOT NULL,
    quantity_on_hand integer NOT NULL DEFAULT 0,
    quantity_reserved integer NOT NULL DEFAULT 0,
    reorder_level integer NOT NULL DEFAULT 0,
    last_restocked_at timestamptz,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT inventory_product_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT inventory_warehouse_chk
        CHECK (warehouse_code = upper(warehouse_code) AND length(btrim(warehouse_code)) >= 2),
    CONSTRAINT inventory_quantities_chk
        CHECK (
            quantity_on_hand >= 0
            AND quantity_reserved >= 0
            AND reorder_level >= 0
            AND quantity_reserved <= quantity_on_hand
        )
);

CREATE TABLE reviews (
    review_id bigserial PRIMARY KEY,
    product_id bigint NOT NULL,
    user_id bigint NOT NULL,
    rating smallint NOT NULL,
    review_title varchar(200),
    review_body text,
    is_published boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT reviews_product_fk
        FOREIGN KEY (product_id) REFERENCES products (product_id),
    CONSTRAINT reviews_user_fk
        FOREIGN KEY (user_id) REFERENCES app_users (user_id),
    CONSTRAINT reviews_rating_chk
        CHECK (rating BETWEEN 1 AND 5),
    CONSTRAINT reviews_content_chk
        CHECK (
            (review_title IS NULL OR length(btrim(review_title)) >= 3)
            AND (review_body IS NULL OR length(btrim(review_body)) >= 10)
        ),
    CONSTRAINT reviews_unique_user_product
        UNIQUE (product_id, user_id)
);

CREATE TABLE notifications (
    notification_id bigserial PRIMARY KEY,
    user_id bigint NOT NULL,
    notification_type varchar(50) NOT NULL,
    subject varchar(240) NOT NULL,
    message text NOT NULL,
    is_read boolean NOT NULL DEFAULT false,
    read_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT notifications_user_fk
        FOREIGN KEY (user_id) REFERENCES app_users (user_id),
    CONSTRAINT notifications_type_chk
        CHECK (notification_type IN ('account', 'order', 'payment', 'shipment', 'promotion', 'system')),
    CONSTRAINT notifications_read_state_chk
        CHECK ((is_read = false AND read_at IS NULL) OR (is_read = true AND read_at IS NOT NULL)),
    CONSTRAINT notifications_subject_chk
        CHECK (length(btrim(subject)) >= 2),
    CONSTRAINT notifications_message_chk
        CHECK (length(btrim(message)) >= 1)
);

CREATE TABLE audit_events (
    audit_event_id bigserial PRIMARY KEY,
    user_id bigint,
    event_type varchar(80) NOT NULL,
    entity_name varchar(100) NOT NULL,
    entity_id bigint,
    event_payload text,
    client_ip_address varchar(64),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_events_user_fk
        FOREIGN KEY (user_id) REFERENCES app_users (user_id),
    CONSTRAINT audit_events_type_chk
        CHECK (length(btrim(event_type)) >= 2),
    CONSTRAINT audit_events_entity_chk
        CHECK (length(btrim(entity_name)) >= 2),
    CONSTRAINT audit_events_ip_chk
        CHECK (client_ip_address IS NULL OR length(btrim(client_ip_address)) >= 3)
);

CREATE INDEX app_users_active_idx
    ON app_users (is_active, created_at DESC);

CREATE INDEX addresses_user_type_idx
    ON addresses (user_id, address_type, is_default DESC);

CREATE INDEX orders_user_status_idx
    ON orders (user_id, order_status, created_at DESC);

CREATE INDEX orders_created_at_idx
    ON orders (created_at DESC);

CREATE INDEX order_items_product_idx
    ON order_items (product_id, created_at DESC);

CREATE INDEX payments_order_status_idx
    ON payments (order_id, payment_status, created_at DESC);

CREATE INDEX shipments_order_status_idx
    ON shipments (order_id, shipment_status);

CREATE INDEX reviews_product_published_idx
    ON reviews (product_id, is_published, created_at DESC);

CREATE INDEX notifications_user_unread_idx
    ON notifications (user_id, is_read, created_at DESC);

CREATE INDEX audit_events_entity_idx
    ON audit_events (entity_name, entity_id, occurred_at DESC);

REVOKE ALL ON TABLE app_users FROM PUBLIC;
REVOKE ALL ON TABLE products FROM PUBLIC;
REVOKE ALL ON TABLE addresses FROM PUBLIC;
REVOKE ALL ON TABLE orders FROM PUBLIC;
REVOKE ALL ON TABLE order_items FROM PUBLIC;
REVOKE ALL ON TABLE payments FROM PUBLIC;
REVOKE ALL ON TABLE shipments FROM PUBLIC;
REVOKE ALL ON TABLE inventory FROM PUBLIC;
REVOKE ALL ON TABLE reviews FROM PUBLIC;
REVOKE ALL ON TABLE notifications FROM PUBLIC;
REVOKE ALL ON TABLE audit_events FROM PUBLIC;

GRANT SELECT ON TABLE products TO app_readonly;
GRANT SELECT ON TABLE reviews TO app_readonly;
GRANT SELECT ON TABLE inventory TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON TABLE app_users TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE addresses TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE products TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE orders TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE payments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE shipments TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE inventory TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE reviews TO app_writer;
GRANT SELECT, INSERT, UPDATE ON TABLE notifications TO app_writer;
GRANT INSERT, SELECT ON TABLE audit_events TO app_writer;

GRANT ALL PRIVILEGES ON TABLE app_users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE products TO app_admin;
GRANT ALL PRIVILEGES ON TABLE addresses TO app_admin;
GRANT ALL PRIVILEGES ON TABLE orders TO app_admin;
GRANT ALL PRIVILEGES ON TABLE order_items TO app_admin;
GRANT ALL PRIVILEGES ON TABLE payments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE shipments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE inventory TO app_admin;
GRANT ALL PRIVILEGES ON TABLE reviews TO app_admin;
GRANT ALL PRIVILEGES ON TABLE notifications TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_events TO app_admin;

GRANT USAGE, SELECT ON SEQUENCE app_users_user_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE addresses_address_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE payments_payment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE shipments_shipment_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE inventory_inventory_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE reviews_review_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE notifications_notification_id_seq TO app_writer;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO app_writer;

GRANT USAGE, SELECT ON SEQUENCE app_users_user_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE products_product_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE addresses_address_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE orders_order_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE order_items_order_item_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE payments_payment_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE shipments_shipment_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE inventory_inventory_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE reviews_review_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE notifications_notification_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE audit_events_audit_event_id_seq TO app_admin;