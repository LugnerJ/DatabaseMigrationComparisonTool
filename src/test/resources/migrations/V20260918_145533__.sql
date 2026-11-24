DROP TABLE IF EXISTS audit_events;
DROP TABLE IF EXISTS notification_deliveries;
DROP TABLE IF EXISTS notifications;
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;
DROP TABLE IF EXISTS tenant_memberships;
DROP TABLE IF EXISTS tenants;

DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_reader;
DROP ROLE IF EXISTS app_owner;
DROP ROLE IF EXISTS reporting_user;

CREATE ROLE app_owner
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    NOINHERIT;

CREATE ROLE app_reader
    NOLOGIN
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT;

CREATE ROLE app_writer
    NOLOGIN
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

CREATE TABLE tenants (
    tenant_id bigint GENERATED ALWAYS AS IDENTITY,
    tenant_code varchar(80) NOT NULL,
    tenant_name varchar(200) NOT NULL,
    billing_email varchar(320) NOT NULL,
    active boolean NOT NULL DEFAULT true,
    settings json NOT NULL DEFAULT '{}'::json,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT tenants_pkey PRIMARY KEY (tenant_id),
    CONSTRAINT tenants_code_key UNIQUE (tenant_code),
    CONSTRAINT tenants_billing_email_key UNIQUE (billing_email),
    CONSTRAINT tenants_code_length CHECK (length(tenant_code) >= 3),
    CONSTRAINT tenants_name_length CHECK (length(tenant_name) >= 1)
);

CREATE TABLE tenant_memberships (
    membership_id bigint GENERATED ALWAYS AS IDENTITY,
    tenant_id bigint NOT NULL,
    member_email varchar(320) NOT NULL,
    member_name varchar(200) NOT NULL,
    membership_role varchar(40) NOT NULL DEFAULT 'member',
    invited_at timestamptz NOT NULL DEFAULT now(),
    accepted_at timestamptz,
    active boolean NOT NULL DEFAULT true,
    metadata json NOT NULL DEFAULT '{}'::json,
    CONSTRAINT tenant_memberships_pkey PRIMARY KEY (membership_id),
    CONSTRAINT tenant_memberships_tenant_fkey
        FOREIGN KEY (tenant_id)
        REFERENCES tenants (tenant_id)
        ON DELETE CASCADE,
    CONSTRAINT tenant_memberships_tenant_email_key
        UNIQUE (tenant_id, member_email),
    CONSTRAINT tenant_memberships_role_check
        CHECK (membership_role IN ('owner', 'administrator', 'member', 'viewer')),
    CONSTRAINT tenant_memberships_email_check
        CHECK (position('@' IN member_email) > 1)
);

CREATE TABLE customers (
    customer_id bigint GENERATED ALWAYS AS IDENTITY,
    tenant_id bigint NOT NULL,
    external_reference varchar(120),
    first_name varchar(120) NOT NULL,
    last_name varchar(120) NOT NULL,
    email varchar(320) NOT NULL,
    phone varchar(50),
    status varchar(30) NOT NULL DEFAULT 'active',
    lifetime_value numeric(16,2) NOT NULL DEFAULT 0.00,
    preferences json NOT NULL DEFAULT '{}'::json,
    registered_at timestamptz NOT NULL DEFAULT now(),
    last_contacted_at timestamptz,
    CONSTRAINT customers_pkey PRIMARY KEY (customer_id),
    CONSTRAINT customers_tenant_fkey
        FOREIGN KEY (tenant_id)
        REFERENCES tenants (tenant_id)
        ON DELETE CASCADE,
    CONSTRAINT customers_tenant_external_key
        UNIQUE (tenant_id, external_reference),
    CONSTRAINT customers_tenant_email_key
        UNIQUE (tenant_id, email),
    CONSTRAINT customers_status_check
        CHECK (status IN ('active', 'inactive', 'prospect', 'archived')),
    CONSTRAINT customers_lifetime_value_check
        CHECK (lifetime_value >= 0),
    CONSTRAINT customers_email_check
        CHECK (position('@' IN email) > 1)
);

CREATE TABLE products (
    product_id bigint GENERATED ALWAYS AS IDENTITY,
    tenant_id bigint NOT NULL,
    sku varchar(100) NOT NULL,
    product_name varchar(240) NOT NULL,
    description text,
    unit_price numeric(16,2) NOT NULL,
    tax_rate numeric(7,4) NOT NULL DEFAULT 0.0000,
    inventory_quantity integer NOT NULL DEFAULT 0,
    active boolean NOT NULL DEFAULT true,
    attributes json NOT NULL DEFAULT '{}'::json,
    created_at timestamptz NOT NULL DEFAULT now(),
    updated_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT products_pkey PRIMARY KEY (product_id),
    CONSTRAINT products_tenant_fkey
        FOREIGN KEY (tenant_id)
        REFERENCES tenants (tenant_id)
        ON DELETE CASCADE,
    CONSTRAINT products_tenant_sku_key
        UNIQUE (tenant_id, sku),
    CONSTRAINT products_unit_price_check
        CHECK (unit_price >= 0),
    CONSTRAINT products_tax_rate_check
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT products_inventory_check
        CHECK (inventory_quantity >= 0)
);

CREATE TABLE orders (
    order_id bigint GENERATED ALWAYS AS IDENTITY,
    tenant_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    order_number varchar(80) NOT NULL,
    order_status varchar(30) NOT NULL DEFAULT 'pending',
    currency_code char(3) NOT NULL DEFAULT 'USD',
    subtotal numeric(16,2) NOT NULL DEFAULT 0.00,
    tax_total numeric(16,2) NOT NULL DEFAULT 0.00,
    discount_total numeric(16,2) NOT NULL DEFAULT 0.00,
    grand_total numeric(16,2) NOT NULL DEFAULT 0.00,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    notes text,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT orders_pkey PRIMARY KEY (order_id),
    CONSTRAINT orders_tenant_fkey
        FOREIGN KEY (tenant_id)
        REFERENCES tenants (tenant_id)
        ON DELETE CASCADE,
    CONSTRAINT orders_customer_fkey
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON DELETE RESTRICT,
    CONSTRAINT orders_tenant_number_key
        UNIQUE (tenant_id, order_number),
    CONSTRAINT orders_status_check
        CHECK (order_status IN ('pending', 'paid', 'processing', 'fulfilled', 'cancelled')),
    CONSTRAINT orders_currency_check
        CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT orders_amounts_check
        CHECK (
            subtotal >= 0
            AND tax_total >= 0
            AND discount_total >= 0
            AND grand_total >= 0
        )
);

CREATE TABLE order_items (
    order_item_id bigint GENERATED ALWAYS AS IDENTITY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity integer NOT NULL,
    unit_price numeric(16,2) NOT NULL,
    line_discount numeric(16,2) NOT NULL DEFAULT 0.00,
    line_total numeric(16,2) NOT NULL,
    item_metadata json NOT NULL DEFAULT '{}'::json,
    CONSTRAINT order_items_pkey PRIMARY KEY (order_item_id),
    CONSTRAINT order_items_order_fkey
        FOREIGN KEY (order_id)
        REFERENCES orders (order_id)
        ON DELETE CASCADE,
    CONSTRAINT order_items_product_fkey
        FOREIGN KEY (product_id)
        REFERENCES products (product_id)
        ON DELETE RESTRICT,
    CONSTRAINT order_items_order_product_key
        UNIQUE (order_id, product_id),
    CONSTRAINT order_items_quantity_check
        CHECK (quantity > 0),
    CONSTRAINT order_items_price_check
        CHECK (unit_price >= 0),
    CONSTRAINT order_items_discount_check
        CHECK (line_discount >= 0),
    CONSTRAINT order_items_total_check
        CHECK (line_total >= 0)
);

CREATE TABLE notifications (
    notification_id bigint GENERATED ALWAYS AS IDENTITY,
    tenant_id bigint NOT NULL,
    customer_id bigint,
    notification_type varchar(50) NOT NULL,
    subject varchar(240) NOT NULL,
    message text NOT NULL,
    payload json NOT NULL DEFAULT '{}'::json,
    priority smallint NOT NULL DEFAULT 5,
    scheduled_at timestamptz NOT NULL DEFAULT now(),
    sent_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT notifications_pkey PRIMARY KEY (notification_id),
    CONSTRAINT notifications_tenant_fkey
        FOREIGN KEY (tenant_id)
        REFERENCES tenants (tenant_id)
        ON DELETE CASCADE,
    CONSTRAINT notifications_customer_fkey
        FOREIGN KEY (customer_id)
        REFERENCES customers (customer_id)
        ON DELETE SET NULL,
    CONSTRAINT notifications_priority_check
        CHECK (priority BETWEEN 1 AND 10)
);

CREATE TABLE notification_deliveries (
    delivery_id bigint GENERATED ALWAYS AS IDENTITY,
    notification_id bigint NOT NULL,
    channel varchar(30) NOT NULL,
    destination varchar(320) NOT NULL,
    delivery_status varchar(30) NOT NULL DEFAULT 'queued',
    attempt_count integer NOT NULL DEFAULT 0,
    last_attempt_at timestamptz,
    delivered_at timestamptz,
    failure_reason text,
    response_payload json NOT NULL DEFAULT '{}'::json,
    CONSTRAINT notification_deliveries_pkey PRIMARY KEY (delivery_id),
    CONSTRAINT notification_deliveries_notification_fkey
        FOREIGN KEY (notification_id)
        REFERENCES notifications (notification_id)
        ON DELETE CASCADE,
    CONSTRAINT notification_deliveries_unique_target
        UNIQUE (notification_id, channel, destination),
    CONSTRAINT notification_deliveries_channel_check
        CHECK (channel IN ('email', 'sms', 'webhook', 'in_app')),
    CONSTRAINT notification_deliveries_status_check
        CHECK (delivery_status IN ('queued', 'processing', 'delivered', 'failed')),
    CONSTRAINT notification_deliveries_attempt_check
        CHECK (attempt_count >= 0)
);

CREATE TABLE audit_events (
    audit_event_id bigint GENERATED ALWAYS AS IDENTITY,
    tenant_id bigint,
    actor_email varchar(320),
    event_name varchar(120) NOT NULL,
    entity_type varchar(80) NOT NULL,
    entity_id varchar(120),
    event_details json NOT NULL DEFAULT '{}'::json,
    occurred_at timestamptz NOT NULL DEFAULT now(),
    source_ip_text varchar(80),
    CONSTRAINT audit_events_pkey PRIMARY KEY (audit_event_id),
    CONSTRAINT audit_events_tenant_fkey
        FOREIGN KEY (tenant_id)
        REFERENCES tenants (tenant_id)
        ON DELETE SET NULL,
    CONSTRAINT audit_events_name_check
        CHECK (length(event_name) >= 1),
    CONSTRAINT audit_events_entity_check
        CHECK (length(entity_type) >= 1)
);

CREATE INDEX customers_tenant_status_idx
    ON customers (tenant_id, status);

CREATE INDEX products_tenant_active_idx
    ON products (tenant_id, active);

CREATE INDEX orders_tenant_status_created_idx
    ON orders (tenant_id, order_status, created_at);

CREATE INDEX notifications_pending_idx
    ON notifications (tenant_id, scheduled_at)
    WHERE sent_at IS NULL;

CREATE INDEX audit_events_tenant_occurred_idx
    ON audit_events (tenant_id, occurred_at);

GRANT USAGE ON SCHEMA public TO app_reader;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO reporting_user;

GRANT SELECT ON tenants TO app_reader;
GRANT SELECT ON tenant_memberships TO app_reader;
GRANT SELECT ON customers TO app_reader;
GRANT SELECT ON products TO app_reader;
GRANT SELECT ON orders TO app_reader;
GRANT SELECT ON order_items TO app_reader;
GRANT SELECT ON notifications TO app_reader;
GRANT SELECT ON notification_deliveries TO app_reader;
GRANT SELECT ON audit_events TO app_reader;

GRANT SELECT, INSERT, UPDATE ON tenants TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON tenant_memberships TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customers TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON products TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON orders TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_items TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON notifications TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON notification_deliveries TO app_writer;
GRANT SELECT, INSERT ON audit_events TO app_writer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_owner;

GRANT app_reader TO reporting_user;
GRANT app_writer TO app_owner;

GRANT ALL PRIVILEGES ON tenants TO app_owner;
GRANT ALL PRIVILEGES ON tenant_memberships TO app_owner;
GRANT ALL PRIVILEGES ON customers TO app_owner;
GRANT ALL PRIVILEGES ON products TO app_owner;
GRANT ALL PRIVILEGES ON orders TO app_owner;
GRANT ALL PRIVILEGES ON order_items TO app_owner;
GRANT ALL PRIVILEGES ON notifications TO app_owner;
GRANT ALL PRIVILEGES ON notification_deliveries TO app_owner;
GRANT ALL PRIVILEGES ON audit_events TO app_owner;