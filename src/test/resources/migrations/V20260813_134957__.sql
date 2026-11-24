DROP VIEW IF EXISTS reporting_customer_summary;
DROP VIEW IF EXISTS reporting_order_summary;
DROP TABLE IF EXISTS audit_event;
DROP TABLE IF EXISTS shipment_tracking;
DROP TABLE IF EXISTS payment_transaction;
DROP TABLE IF EXISTS order_item;
DROP TABLE IF EXISTS sales_order;
DROP TABLE IF EXISTS product;
DROP TABLE IF EXISTS customer_address;
DROP TABLE IF EXISTS customer_account;
DROP TABLE IF EXISTS tenant;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_owner;

CREATE ROLE app_owner
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    CREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_writer
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE ROLE app_readonly
    LOGIN
    PASSWORD 'iAmAHighlySecure!Password!1'
    NOSUPERUSER
    NOCREATEDB
    NOCREATEROLE
    INHERIT
    NOREPLICATION;

CREATE TABLE tenant (
    tenant_id bigint PRIMARY KEY,
    tenant_code text NOT NULL UNIQUE,
    tenant_name text NOT NULL,
    billing_email text NOT NULL,
    status text NOT NULL DEFAULT 'active',
    plan_name text NOT NULL DEFAULT 'standard',
    settings_text text NOT NULL DEFAULT '{}',
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT tenant_code_nonempty CHECK (length(btrim(tenant_code)) > 0),
    CONSTRAINT tenant_name_nonempty CHECK (length(btrim(tenant_name)) > 0),
    CONSTRAINT tenant_status_valid CHECK (status IN ('active', 'suspended', 'closed')),
    CONSTRAINT tenant_plan_valid CHECK (plan_name IN ('starter', 'standard', 'enterprise'))
);

CREATE TABLE customer_account (
    customer_id bigint PRIMARY KEY,
    tenant_id bigint NOT NULL,
    external_reference text NOT NULL,
    email_address text NOT NULL,
    display_name text NOT NULL,
    phone_number text,
    lifecycle_status text NOT NULL DEFAULT 'prospect',
    marketing_opt_in boolean NOT NULL DEFAULT false,
    credit_limit numeric(14,2) NOT NULL DEFAULT 0,
    registered_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_contacted_at timestamptz,
    CONSTRAINT customer_tenant_fk
        FOREIGN KEY (tenant_id) REFERENCES tenant (tenant_id),
    CONSTRAINT customer_reference_unique
        UNIQUE (tenant_id, external_reference),
    CONSTRAINT customer_email_unique
        UNIQUE (tenant_id, email_address),
    CONSTRAINT customer_status_valid
        CHECK (lifecycle_status IN ('prospect', 'active', 'inactive', 'blocked')),
    CONSTRAINT customer_credit_nonnegative
        CHECK (credit_limit >= 0),
    CONSTRAINT customer_name_nonempty
        CHECK (length(btrim(display_name)) > 0)
);

CREATE TABLE customer_address (
    address_id bigint PRIMARY KEY,
    customer_id bigint NOT NULL,
    address_kind text NOT NULL,
    recipient_name text NOT NULL,
    street_line_one text NOT NULL,
    street_line_two text,
    city_name text NOT NULL,
    region_name text,
    postal_code text NOT NULL,
    country_code text NOT NULL,
    is_default boolean NOT NULL DEFAULT false,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT address_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer_account (customer_id),
    CONSTRAINT address_kind_valid
        CHECK (address_kind IN ('billing', 'shipping', 'other')),
    CONSTRAINT address_country_valid
        CHECK (length(country_code) = 2),
    CONSTRAINT address_postal_nonempty
        CHECK (length(btrim(postal_code)) > 0)
);

CREATE TABLE product (
    product_id bigint PRIMARY KEY,
    tenant_id bigint NOT NULL,
    product_code text NOT NULL,
    product_name text NOT NULL,
    description_text text,
    product_category text NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    tax_rate numeric(6,3) NOT NULL DEFAULT 0,
    inventory_quantity numeric(14,3) NOT NULL DEFAULT 0,
    reorder_threshold numeric(14,3) NOT NULL DEFAULT 0,
    is_active boolean NOT NULL DEFAULT true,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT product_tenant_fk
        FOREIGN KEY (tenant_id) REFERENCES tenant (tenant_id),
    CONSTRAINT product_code_unique
        UNIQUE (tenant_id, product_code),
    CONSTRAINT product_name_nonempty
        CHECK (length(btrim(product_name)) > 0),
    CONSTRAINT product_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT product_tax_valid
        CHECK (tax_rate >= 0 AND tax_rate <= 100),
    CONSTRAINT product_inventory_valid
        CHECK (inventory_quantity >= 0),
    CONSTRAINT product_reorder_valid
        CHECK (reorder_threshold >= 0)
);

CREATE TABLE sales_order (
    order_id bigint PRIMARY KEY,
    tenant_id bigint NOT NULL,
    customer_id bigint NOT NULL,
    order_number text NOT NULL,
    order_status text NOT NULL DEFAULT 'draft',
    currency_code text NOT NULL DEFAULT 'USD',
    subtotal_amount numeric(16,2) NOT NULL DEFAULT 0,
    discount_amount numeric(16,2) NOT NULL DEFAULT 0,
    tax_amount numeric(16,2) NOT NULL DEFAULT 0,
    shipping_amount numeric(16,2) NOT NULL DEFAULT 0,
    total_amount numeric(16,2) NOT NULL DEFAULT 0,
    placed_at timestamptz,
    fulfilled_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT order_tenant_fk
        FOREIGN KEY (tenant_id) REFERENCES tenant (tenant_id),
    CONSTRAINT order_customer_fk
        FOREIGN KEY (customer_id) REFERENCES customer_account (customer_id),
    CONSTRAINT order_number_unique
        UNIQUE (tenant_id, order_number),
    CONSTRAINT order_status_valid
        CHECK (order_status IN ('draft', 'pending', 'paid', 'processing', 'fulfilled', 'cancelled')),
    CONSTRAINT order_currency_valid
        CHECK (length(currency_code) = 3),
    CONSTRAINT order_amounts_nonnegative
        CHECK (
            subtotal_amount >= 0
            AND discount_amount >= 0
            AND tax_amount >= 0
            AND shipping_amount >= 0
            AND total_amount >= 0
        ),
    CONSTRAINT order_total_consistent
        CHECK (
            total_amount = subtotal_amount - discount_amount + tax_amount + shipping_amount
        )
);

CREATE TABLE order_item (
    order_item_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    product_id bigint NOT NULL,
    quantity numeric(14,3) NOT NULL,
    unit_price numeric(14,2) NOT NULL,
    discount_amount numeric(14,2) NOT NULL DEFAULT 0,
    line_total numeric(16,2) NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT item_order_fk
        FOREIGN KEY (order_id) REFERENCES sales_order (order_id),
    CONSTRAINT item_product_fk
        FOREIGN KEY (product_id) REFERENCES product (product_id),
    CONSTRAINT item_quantity_positive
        CHECK (quantity > 0),
    CONSTRAINT item_unit_price_nonnegative
        CHECK (unit_price >= 0),
    CONSTRAINT item_discount_nonnegative
        CHECK (discount_amount >= 0),
    CONSTRAINT item_total_nonnegative
        CHECK (line_total >= 0),
    CONSTRAINT item_order_product_unique
        UNIQUE (order_id, product_id)
);

CREATE TABLE payment_transaction (
    payment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    payment_reference text NOT NULL UNIQUE,
    payment_method text NOT NULL,
    payment_status text NOT NULL DEFAULT 'initiated',
    amount numeric(16,2) NOT NULL,
    provider_name text,
    provider_response text,
    processed_at timestamptz,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT payment_order_fk
        FOREIGN KEY (order_id) REFERENCES sales_order (order_id),
    CONSTRAINT payment_method_valid
        CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'cash')),
    CONSTRAINT payment_status_valid
        CHECK (payment_status IN ('initiated', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payment_amount_positive
        CHECK (amount > 0)
);

CREATE TABLE shipment_tracking (
    shipment_id bigint PRIMARY KEY,
    order_id bigint NOT NULL,
    tracking_number text NOT NULL UNIQUE,
    carrier_name text NOT NULL,
    shipment_status text NOT NULL DEFAULT 'label_created',
    shipped_at timestamptz,
    delivered_at timestamptz,
    destination_country text NOT NULL,
    latest_event_text text,
    CONSTRAINT shipment_order_fk
        FOREIGN KEY (order_id) REFERENCES sales_order (order_id),
    CONSTRAINT shipment_status_valid
        CHECK (shipment_status IN ('label_created', 'in_transit', 'delayed', 'delivered', 'returned')),
    CONSTRAINT shipment_country_valid
        CHECK (length(destination_country) = 2)
);

CREATE TABLE audit_event (
    audit_event_id bigint PRIMARY KEY,
    tenant_id bigint NOT NULL,
    actor_name text NOT NULL,
    event_type text NOT NULL,
    entity_name text NOT NULL,
    entity_identifier text NOT NULL,
    event_payload text NOT NULL DEFAULT '{}',
    occurred_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT audit_tenant_fk
        FOREIGN KEY (tenant_id) REFERENCES tenant (tenant_id),
    CONSTRAINT audit_actor_nonempty
        CHECK (length(btrim(actor_name)) > 0),
    CONSTRAINT audit_event_type_nonempty
        CHECK (length(btrim(event_type)) > 0),
    CONSTRAINT audit_entity_nonempty
        CHECK (length(btrim(entity_name)) > 0)
);

CREATE INDEX customer_account_tenant_status_idx
    ON customer_account (tenant_id, lifecycle_status, registered_at);

CREATE INDEX customer_address_customer_kind_idx
    ON customer_address (customer_id, address_kind, is_default);

CREATE INDEX product_tenant_category_active_idx
    ON product (tenant_id, product_category, is_active);

CREATE INDEX sales_order_tenant_status_created_idx
    ON sales_order (tenant_id, order_status, created_at);

CREATE INDEX sales_order_customer_created_idx
    ON sales_order (customer_id, created_at);

CREATE INDEX order_item_product_idx
    ON order_item (product_id, order_id);

CREATE INDEX payment_transaction_order_status_idx
    ON payment_transaction (order_id, payment_status, created_at);

CREATE INDEX shipment_tracking_order_status_idx
    ON shipment_tracking (order_id, shipment_status);

CREATE INDEX audit_event_tenant_time_idx
    ON audit_event (tenant_id, occurred_at, event_type);

CREATE VIEW reporting_customer_summary AS
SELECT
    c.tenant_id,
    c.customer_id,
    c.display_name,
    c.email_address,
    c.lifecycle_status,
    count(DISTINCT o.order_id) AS order_count,
    COALESCE(sum(o.total_amount), 0::numeric) AS lifetime_order_value,
    max(o.created_at) AS last_order_at,
    count(DISTINCT a.address_id) AS address_count
FROM customer_account AS c
LEFT JOIN sales_order AS o
    ON o.customer_id = c.customer_id
LEFT JOIN customer_address AS a
    ON a.customer_id = c.customer_id
GROUP BY
    c.tenant_id,
    c.customer_id,
    c.display_name,
    c.email_address,
    c.lifecycle_status;

CREATE VIEW reporting_order_summary AS
SELECT
    o.tenant_id,
    o.order_id,
    o.order_number,
    o.order_status,
    o.currency_code,
    c.display_name AS customer_name,
    c.email_address AS customer_email,
    count(i.order_item_id) AS item_count,
    COALESCE(sum(i.quantity), 0::numeric) AS total_quantity,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    p.payment_status,
    s.shipment_status,
    o.created_at,
    o.placed_at
FROM sales_order AS o
JOIN customer_account AS c
    ON c.customer_id = o.customer_id
LEFT JOIN order_item AS i
    ON i.order_id = o.order_id
LEFT JOIN payment_transaction AS p
    ON p.order_id = o.order_id
LEFT JOIN shipment_tracking AS s
    ON s.order_id = o.order_id
GROUP BY
    o.tenant_id,
    o.order_id,
    o.order_number,
    o.order_status,
    o.currency_code,
    c.display_name,
    c.email_address,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    p.payment_status,
    s.shipment_status,
    o.created_at,
    o.placed_at;

GRANT USAGE ON SCHEMA public TO app_owner;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_owner;
GRANT SELECT, INSERT, UPDATE, DELETE ON tenant TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_account TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON customer_address TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON product TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON sales_order TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON order_item TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON payment_transaction TO app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON shipment_tracking TO app_writer;
GRANT INSERT, SELECT ON audit_event TO app_writer;

GRANT SELECT ON tenant TO app_readonly;
GRANT SELECT ON customer_account TO app_readonly;
GRANT SELECT ON customer_address TO app_readonly;
GRANT SELECT ON product TO app_readonly;
GRANT SELECT ON sales_order TO app_readonly;
GRANT SELECT ON order_item TO app_readonly;
GRANT SELECT ON payment_transaction TO app_readonly;
GRANT SELECT ON shipment_tracking TO app_readonly;
GRANT SELECT ON audit_event TO app_readonly;
GRANT SELECT ON reporting_customer_summary TO app_readonly;
GRANT SELECT ON reporting_order_summary TO app_readonly;

GRANT app_readonly TO app_writer;
GRANT app_writer TO app_owner;