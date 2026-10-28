DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS notification_delivery;
DROP TABLE IF EXISTS notification;
DROP TABLE IF EXISTS support_message;
DROP TABLE IF EXISTS support_ticket;
DROP TABLE IF EXISTS inventory_reservation;
DROP TABLE IF EXISTS inventory_item;
DROP TABLE IF EXISTS product_review;
DROP TABLE IF EXISTS order_line;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;

DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS migration_owner;

CREATE USER migration_owner
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE USER application_user
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE USER reporting_user
    WITH PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION
    NOBYPASSRLS;

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    external_reference varchar(120) NOT NULL UNIQUE,
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL UNIQUE,
    phone_number varchar(40),
    preferred_locale varchar(20) NOT NULL DEFAULT 'en-US',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    account_status varchar(30) NOT NULL DEFAULT 'active',
    profile_document json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_authenticated_at timestamptz,
    created_by varchar(120) NOT NULL DEFAULT CURRENT_USER
);

CREATE TABLE customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES customer(customer_id)
        ON DELETE CASCADE,
    address_type varchar(30) NOT NULL,
    recipient_name varchar(240) NOT NULL,
    address_line_one varchar(240) NOT NULL,
    address_line_two varchar(240),
    city varchar(160) NOT NULL,
    region varchar(160),
    postal_code varchar(40) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    address_metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    sku varchar(80) NOT NULL UNIQUE,
    product_name varchar(240) NOT NULL,
    product_description text,
    category_name varchar(160) NOT NULL,
    unit_price numeric(18,4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    tax_rate numeric(8,5) NOT NULL DEFAULT 0,
    weight_grams numeric(14,3),
    available_from timestamptz,
    discontinued_at timestamptz,
    attributes json,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer_order (
    order_id bigserial PRIMARY KEY,
    order_number varchar(80) NOT NULL UNIQUE,
    customer_id bigint NOT NULL
        REFERENCES customer(customer_id),
    billing_address_id bigint
        REFERENCES customer_address(address_id),
    shipping_address_id bigint
        REFERENCES customer_address(address_id),
    order_status varchar(40) NOT NULL DEFAULT 'pending',
    payment_status varchar(40) NOT NULL DEFAULT 'unpaid',
    fulfillment_status varchar(40) NOT NULL DEFAULT 'unfulfilled',
    subtotal_amount numeric(18,4) NOT NULL DEFAULT 0,
    discount_amount numeric(18,4) NOT NULL DEFAULT 0,
    shipping_amount numeric(18,4) NOT NULL DEFAULT 0,
    tax_amount numeric(18,4) NOT NULL DEFAULT 0,
    total_amount numeric(18,4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    customer_note text,
    internal_note text,
    placed_at timestamptz,
    paid_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_line (
    order_line_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL
        REFERENCES customer_order(order_id)
        ON DELETE CASCADE,
    product_id bigint NOT NULL
        REFERENCES product(product_id),
    line_number integer NOT NULL,
    product_name_snapshot varchar(240) NOT NULL,
    sku_snapshot varchar(80) NOT NULL,
    quantity numeric(14,3) NOT NULL DEFAULT 1,
    unit_price numeric(18,4) NOT NULL DEFAULT 0,
    discount_amount numeric(18,4) NOT NULL DEFAULT 0,
    tax_amount numeric(18,4) NOT NULL DEFAULT 0,
    extended_amount numeric(18,4) NOT NULL DEFAULT 0,
    fulfillment_status varchar(40) NOT NULL DEFAULT 'unfulfilled',
    selected_options json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (order_id, line_number)
);

CREATE TABLE product_review (
    review_id bigserial PRIMARY KEY,
    product_id bigint NOT NULL
        REFERENCES product(product_id)
        ON DELETE CASCADE,
    customer_id bigint NOT NULL
        REFERENCES customer(customer_id)
        ON DELETE CASCADE,
    order_id bigint
        REFERENCES customer_order(order_id),
    rating smallint NOT NULL,
    review_title varchar(240),
    review_body text,
    moderation_status varchar(40) NOT NULL DEFAULT 'pending',
    moderation_note text,
    helpful_vote_count integer NOT NULL DEFAULT 0,
    published_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (product_id, customer_id, order_id)
);

CREATE TABLE inventory_item (
    inventory_item_id bigserial PRIMARY KEY,
    product_id bigint NOT NULL
        REFERENCES product(product_id)
        ON DELETE CASCADE,
    warehouse_code varchar(40) NOT NULL,
    bin_code varchar(80),
    quantity_on_hand numeric(16,3) NOT NULL DEFAULT 0,
    quantity_allocated numeric(16,3) NOT NULL DEFAULT 0,
    quantity_available numeric(16,3) NOT NULL DEFAULT 0,
    reorder_point numeric(16,3) NOT NULL DEFAULT 0,
    reorder_quantity numeric(16,3) NOT NULL DEFAULT 0,
    last_counted_at timestamptz,
    last_received_at timestamptz,
    attributes json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (product_id, warehouse_code, bin_code)
);

CREATE TABLE inventory_reservation (
    reservation_id bigserial PRIMARY KEY,
    inventory_item_id bigint NOT NULL
        REFERENCES inventory_item(inventory_item_id)
        ON DELETE CASCADE,
    order_id bigint NOT NULL
        REFERENCES customer_order(order_id)
        ON DELETE CASCADE,
    order_line_id bigint
        REFERENCES order_line(order_line_id),
    reserved_quantity numeric(16,3) NOT NULL DEFAULT 0,
    reservation_status varchar(40) NOT NULL DEFAULT 'reserved',
    expires_at timestamptz,
    released_at timestamptz,
    release_reason text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE support_ticket (
    ticket_id bigserial PRIMARY KEY,
    ticket_number varchar(80) NOT NULL UNIQUE,
    customer_id bigint
        REFERENCES customer(customer_id),
    order_id bigint
        REFERENCES customer_order(order_id),
    assigned_user_name varchar(160),
    subject varchar(240) NOT NULL,
    description text NOT NULL,
    priority varchar(30) NOT NULL DEFAULT 'normal',
    ticket_status varchar(40) NOT NULL DEFAULT 'open',
    source_channel varchar(40) NOT NULL DEFAULT 'web',
    tags json,
    first_response_at timestamptz,
    resolved_at timestamptz,
    closed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE support_message (
    message_id bigserial PRIMARY KEY,
    ticket_id bigint NOT NULL
        REFERENCES support_ticket(ticket_id)
        ON DELETE CASCADE,
    author_customer_id bigint
        REFERENCES customer(customer_id),
    author_user_name varchar(160),
    message_body text NOT NULL,
    message_format varchar(30) NOT NULL DEFAULT 'plain_text',
    is_internal boolean NOT NULL DEFAULT false,
    attachment_metadata json,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE notification (
    notification_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL
        REFERENCES customer(customer_id)
        ON DELETE CASCADE,
    notification_type varchar(80) NOT NULL,
    subject varchar(240) NOT NULL,
    body text NOT NULL,
    payload json,
    priority varchar(30) NOT NULL DEFAULT 'normal',
    scheduled_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE notification_delivery (
    delivery_id bigserial PRIMARY KEY,
    notification_id bigint NOT NULL
        REFERENCES notification(notification_id)
        ON DELETE CASCADE,
    delivery_channel varchar(40) NOT NULL,
    destination varchar(320) NOT NULL,
    delivery_status varchar(40) NOT NULL DEFAULT 'pending',
    attempt_count integer NOT NULL DEFAULT 0,
    provider_message_id varchar(240),
    last_error text,
    scheduled_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    sent_at timestamptz,
    delivered_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (notification_id, delivery_channel, destination)
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    entity_type varchar(100) NOT NULL,
    entity_id bigint,
    event_type varchar(100) NOT NULL,
    actor_name varchar(160) NOT NULL DEFAULT CURRENT_USER,
    request_identifier varchar(160),
    source_ip_text varchar(80),
    event_payload json,
    event_timestamp timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX customer_email_lower_idx
    ON customer (lower(email));

CREATE INDEX customer_address_customer_idx
    ON customer_address (customer_id, address_type, is_primary);

CREATE INDEX product_category_active_idx
    ON product (category_name, is_active, product_name);

CREATE INDEX customer_order_customer_status_idx
    ON customer_order (customer_id, order_status, created_at DESC);

CREATE INDEX customer_order_payment_fulfillment_idx
    ON customer_order (payment_status, fulfillment_status, created_at DESC);

CREATE INDEX order_line_product_idx
    ON order_line (product_id, created_at DESC);

CREATE INDEX product_review_product_status_idx
    ON product_review (product_id, moderation_status, published_at DESC);

CREATE INDEX inventory_item_product_warehouse_idx
    ON inventory_item (product_id, warehouse_code);

CREATE INDEX inventory_reservation_order_status_idx
    ON inventory_reservation (order_id, reservation_status);

CREATE INDEX support_ticket_customer_status_idx
    ON support_ticket (customer_id, ticket_status, priority, created_at DESC);

CREATE INDEX support_message_ticket_created_idx
    ON support_message (ticket_id, created_at);

CREATE INDEX notification_customer_schedule_idx
    ON notification (customer_id, scheduled_at, expires_at);

CREATE INDEX notification_delivery_status_idx
    ON notification_delivery (delivery_status, scheduled_at);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_type, entity_id, event_timestamp DESC);

REVOKE ALL PRIVILEGES ON TABLE customer FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer_address FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE product FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE customer_order FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE order_line FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE product_review FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE inventory_item FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE inventory_reservation FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE support_ticket FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE support_message FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE notification FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE notification_delivery FROM PUBLIC;
REVOKE ALL PRIVILEGES ON TABLE audit_event FROM PUBLIC;

GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT USAGE ON SCHEMA public TO migration_owner;

GRANT SELECT, INSERT, UPDATE
    ON customer
    TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON customer_address
    TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON customer_order
    TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON order_line
    TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON product_review
    TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON support_ticket
    TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON support_message
    TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON notification
    TO application_user;

GRANT SELECT, INSERT, UPDATE
    ON notification_delivery
    TO application_user;

GRANT SELECT
    ON product
    TO application_user;

GRANT SELECT
    ON inventory_item
    TO application_user;

GRANT SELECT
    ON inventory_reservation
    TO application_user;

GRANT INSERT
    ON audit_event
    TO application_user;

GRANT SELECT
    ON customer
    TO reporting_user;

GRANT SELECT
    ON customer_address
    TO reporting_user;

GRANT SELECT
    ON product
    TO reporting_user;

GRANT SELECT
    ON customer_order
    TO reporting_user;

GRANT SELECT
    ON order_line
    TO reporting_user;

GRANT SELECT
    ON product_review
    TO reporting_user;

GRANT SELECT
    ON inventory_item
    TO reporting_user;

GRANT SELECT
    ON inventory_reservation
    TO reporting_user;

GRANT SELECT
    ON support_ticket
    TO reporting_user;

GRANT SELECT
    ON support_message
    TO reporting_user;

GRANT SELECT
    ON notification
    TO reporting_user;

GRANT SELECT
    ON notification_delivery
    TO reporting_user;

GRANT SELECT
    ON audit_event
    TO reporting_user;

GRANT ALL PRIVILEGES
    ON ALL SEQUENCES IN SCHEMA public
    TO migration_owner;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO application_user;

GRANT USAGE, SELECT
    ON ALL SEQUENCES IN SCHEMA public
    TO reporting_user;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON customer
    TO migration_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON customer_address
    TO migration_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON product
    TO migration_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON customer_order
    TO migration_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON order_line
    TO migration_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON product_review
    TO migration_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON inventory_item
    TO migration_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON inventory_reservation
    TO migration_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON support_ticket
    TO migration_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON support_message
    TO migration_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON notification
    TO migration_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON notification_delivery
    TO migration_owner;

GRANT SELECT, INSERT, UPDATE, DELETE
    ON audit_event
    TO migration_owner;