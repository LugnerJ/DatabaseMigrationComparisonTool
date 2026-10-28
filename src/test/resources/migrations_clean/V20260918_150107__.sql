DROP ROLE IF EXISTS reporting_user;
DROP ROLE IF EXISTS application_user;
DROP ROLE IF EXISTS application_owner;

DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS notification_delivery;
DROP TABLE IF EXISTS notification;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS customer_order;
DROP TABLE IF EXISTS product_category;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer;
DROP TABLE IF EXISTS tenant;

CREATE ROLE application_owner NOLOGIN;
CREATE ROLE application_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE reporting_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE tenant (
    tenant_id bigserial PRIMARY KEY,
    tenant_code varchar(64) NOT NULL UNIQUE,
    tenant_name varchar(200) NOT NULL,
    billing_email varchar(320) NOT NULL,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE customer (
    customer_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenant (tenant_id),
    external_reference varchar(120),
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone_number varchar(40),
    date_of_birth date,
    customer_status varchar(30) NOT NULL DEFAULT 'active',
    marketing_consent boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, email),
    UNIQUE (tenant_id, external_reference)
);

CREATE TABLE customer_address (
    address_id bigserial PRIMARY KEY,
    customer_id bigint NOT NULL REFERENCES customer (customer_id),
    address_type varchar(30) NOT NULL,
    address_line_1 varchar(200) NOT NULL,
    address_line_2 varchar(200),
    city varchar(120) NOT NULL,
    region varchar(120),
    postal_code varchar(30) NOT NULL,
    country_code char(2) NOT NULL,
    is_primary boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_category (
    category_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenant (tenant_id),
    parent_category_id bigint REFERENCES product_category (category_id),
    category_code varchar(80) NOT NULL,
    category_name varchar(200) NOT NULL,
    category_description text,
    display_order integer NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, category_code)
);

CREATE TABLE product (
    product_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenant (tenant_id),
    category_id bigint REFERENCES product_category (category_id),
    sku varchar(100) NOT NULL,
    product_name varchar(240) NOT NULL,
    product_description text,
    unit_price numeric(18, 4) NOT NULL,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    inventory_quantity integer NOT NULL DEFAULT 0,
    reorder_threshold integer NOT NULL DEFAULT 0,
    is_taxable boolean NOT NULL DEFAULT true,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, sku)
);

CREATE TABLE customer_order (
    order_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenant (tenant_id),
    customer_id bigint NOT NULL REFERENCES customer (customer_id),
    billing_address_id bigint REFERENCES customer_address (address_id),
    shipping_address_id bigint REFERENCES customer_address (address_id),
    order_number varchar(80) NOT NULL,
    order_status varchar(40) NOT NULL DEFAULT 'pending',
    subtotal_amount numeric(18, 4) NOT NULL DEFAULT 0,
    tax_amount numeric(18, 4) NOT NULL DEFAULT 0,
    shipping_amount numeric(18, 4) NOT NULL DEFAULT 0,
    discount_amount numeric(18, 4) NOT NULL DEFAULT 0,
    total_amount numeric(18, 4) NOT NULL DEFAULT 0,
    currency_code char(3) NOT NULL DEFAULT 'USD',
    placed_at timestamptz,
    fulfilled_at timestamptz,
    cancelled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, order_number)
);

CREATE TABLE order_item (
    order_item_id bigserial PRIMARY KEY,
    order_id bigint NOT NULL REFERENCES customer_order (order_id),
    product_id bigint NOT NULL REFERENCES product (product_id),
    product_sku varchar(100) NOT NULL,
    product_name varchar(240) NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(18, 4) NOT NULL,
    discount_amount numeric(18, 4) NOT NULL DEFAULT 0,
    tax_amount numeric(18, 4) NOT NULL DEFAULT 0,
    line_total numeric(18, 4) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE payment_transaction (
    payment_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenant (tenant_id),
    order_id bigint NOT NULL REFERENCES customer_order (order_id),
    transaction_reference varchar(160) NOT NULL,
    provider_name varchar(80) NOT NULL,
    payment_method varchar(50) NOT NULL,
    transaction_status varchar(40) NOT NULL DEFAULT 'initiated',
    requested_amount numeric(18, 4) NOT NULL,
    settled_amount numeric(18, 4),
    currency_code char(3) NOT NULL DEFAULT 'USD',
    provider_response text,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, transaction_reference)
);

CREATE TABLE notification (
    notification_id bigserial PRIMARY KEY,
    tenant_id bigint NOT NULL REFERENCES tenant (tenant_id),
    customer_id bigint REFERENCES customer (customer_id),
    order_id bigint REFERENCES customer_order (order_id),
    notification_type varchar(60) NOT NULL,
    subject varchar(300) NOT NULL,
    message_body text NOT NULL,
    priority varchar(20) NOT NULL DEFAULT 'normal',
    notification_status varchar(30) NOT NULL DEFAULT 'queued',
    scheduled_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    sent_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE notification_delivery (
    delivery_id bigserial PRIMARY KEY,
    notification_id bigint NOT NULL REFERENCES notification (notification_id),
    delivery_channel varchar(30) NOT NULL,
    destination varchar(320) NOT NULL,
    provider_message_id varchar(200),
    delivery_status varchar(30) NOT NULL DEFAULT 'pending',
    attempt_count integer NOT NULL DEFAULT 0,
    last_attempt_at timestamptz,
    delivered_at timestamptz,
    failure_reason text,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (notification_id, delivery_channel, destination)
);

CREATE TABLE audit_event (
    audit_event_id bigserial PRIMARY KEY,
    tenant_id bigint REFERENCES tenant (tenant_id),
    actor_identifier varchar(200) NOT NULL,
    event_type varchar(100) NOT NULL,
    entity_name varchar(100) NOT NULL,
    entity_identifier varchar(200),
    event_payload text,
    request_identifier varchar(160),
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX customer_tenant_status_idx
    ON customer (tenant_id, customer_status);

CREATE INDEX customer_created_at_idx
    ON customer (created_at);

CREATE INDEX customer_address_customer_type_idx
    ON customer_address (customer_id, address_type);

CREATE INDEX product_category_parent_idx
    ON product_category (parent_category_id);

CREATE INDEX product_tenant_category_idx
    ON product (tenant_id, category_id);

CREATE INDEX product_active_inventory_idx
    ON product (tenant_id, is_active, inventory_quantity);

CREATE INDEX customer_order_customer_created_idx
    ON customer_order (customer_id, created_at DESC);

CREATE INDEX customer_order_tenant_status_idx
    ON customer_order (tenant_id, order_status);

CREATE INDEX order_item_order_idx
    ON order_item (order_id);

CREATE INDEX order_item_product_idx
    ON order_item (product_id);

CREATE INDEX payment_transaction_order_idx
    ON payment_transaction (order_id);

CREATE INDEX payment_transaction_status_idx
    ON payment_transaction (tenant_id, transaction_status, created_at);

CREATE INDEX notification_pending_schedule_idx
    ON notification (notification_status, scheduled_at);

CREATE INDEX notification_customer_idx
    ON notification (customer_id, created_at DESC);

CREATE INDEX notification_delivery_status_idx
    ON notification_delivery (delivery_status, last_attempt_at);

CREATE INDEX audit_event_tenant_time_idx
    ON audit_event (tenant_id, occurred_at DESC);

CREATE INDEX audit_event_entity_idx
    ON audit_event (entity_name, entity_identifier);

GRANT USAGE ON SCHEMA public TO application_owner;
GRANT USAGE ON SCHEMA public TO application_user;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT ALL PRIVILEGES ON TABLE tenant TO application_owner;
GRANT ALL PRIVILEGES ON TABLE customer TO application_owner;
GRANT ALL PRIVILEGES ON TABLE customer_address TO application_owner;
GRANT ALL PRIVILEGES ON TABLE product_category TO application_owner;
GRANT ALL PRIVILEGES ON TABLE product TO application_owner;
GRANT ALL PRIVILEGES ON TABLE customer_order TO application_owner;
GRANT ALL PRIVILEGES ON TABLE order_item TO application_owner;
GRANT ALL PRIVILEGES ON TABLE payment_transaction TO application_owner;
GRANT ALL PRIVILEGES ON TABLE notification TO application_owner;
GRANT ALL PRIVILEGES ON TABLE notification_delivery TO application_owner;
GRANT ALL PRIVILEGES ON TABLE audit_event TO application_owner;

GRANT SELECT, INSERT, UPDATE ON TABLE tenant TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE customer TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_address TO application_user;
GRANT SELECT ON TABLE product_category TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE product TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE customer_order TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE order_item TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE payment_transaction TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE notification TO application_user;
GRANT SELECT, INSERT, UPDATE ON TABLE notification_delivery TO application_user;
GRANT INSERT ON TABLE audit_event TO application_user;

GRANT SELECT ON TABLE tenant TO reporting_user;
GRANT SELECT ON TABLE customer TO reporting_user;
GRANT SELECT ON TABLE customer_address TO reporting_user;
GRANT SELECT ON TABLE product_category TO reporting_user;
GRANT SELECT ON TABLE product TO reporting_user;
GRANT SELECT ON TABLE customer_order TO reporting_user;
GRANT SELECT ON TABLE order_item TO reporting_user;
GRANT SELECT ON TABLE payment_transaction TO reporting_user;
GRANT SELECT ON TABLE notification TO reporting_user;
GRANT SELECT ON TABLE notification_delivery TO reporting_user;
GRANT SELECT ON TABLE audit_event TO reporting_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_owner;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;

REVOKE DELETE ON TABLE tenant FROM application_user;
REVOKE DELETE ON TABLE customer FROM application_user;
REVOKE DELETE ON TABLE customer_order FROM application_user;
REVOKE DELETE ON TABLE payment_transaction FROM application_user;
REVOKE INSERT, UPDATE, DELETE ON TABLE audit_event FROM reporting_user;