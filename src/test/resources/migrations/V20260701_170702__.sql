DROP SCHEMA IF EXISTS app_platform CASCADE;
DROP SCHEMA IF EXISTS reporting_app CASCADE;
DROP SCHEMA IF EXISTS core_app CASCADE;
DROP ROLE IF EXISTS svc_admin;
DROP ROLE IF EXISTS svc_analytics;
DROP ROLE IF EXISTS svc_ingest;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_readonly NOLOGIN INHERIT;
CREATE ROLE app_writer NOLOGIN INHERIT;
CREATE ROLE app_admin NOLOGIN INHERIT;

GRANT app_readonly TO app_writer;
GRANT app_writer TO app_admin;

CREATE ROLE svc_ingest LOGIN INHERIT PASSWORD 'svc_ingest_ChangeMe_2026!';
CREATE ROLE svc_analytics LOGIN INHERIT PASSWORD 'svc_analytics_ChangeMe_2026!';
CREATE ROLE svc_admin LOGIN INHERIT PASSWORD 'svc_admin_ChangeMe_2026!';

GRANT app_writer TO svc_ingest;
GRANT app_readonly TO svc_analytics;
GRANT app_admin TO svc_admin;

CREATE SCHEMA core_app;
CREATE SCHEMA reporting_app;

CREATE TABLE core_app.tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code TEXT NOT NULL UNIQUE,
    display_name TEXT NOT NULL,
    status TEXT NOT NULL DEFAULT (
        CASE
            WHEN clock_timestamp() >= now() THEN 'active'
            ELSE 'inactive'
        END
    ),
    metadata JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT tenants_code_format_chk
        CHECK (
            char_length(tenant_code) BETWEEN 3 AND 32
            AND tenant_code = upper(tenant_code)
            AND tenant_code ~ '^[A-Z0-9_]+$'
        )
);

CREATE TABLE core_app.app_users (
    user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES core_app.tenants(tenant_id) ON DELETE CASCADE,
    external_ref TEXT,
    email TEXT NOT NULL,
    full_name TEXT NOT NULL,
    phone TEXT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    profile JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT app_users_email_format_chk
        CHECK (
            position('@' in email) > 1
            AND position('.' in split_part(email, '@', 2)) > 1
        )
);

CREATE TABLE core_app.user_credentials (
    user_id BIGINT PRIMARY KEY REFERENCES core_app.app_users(user_id) ON DELETE CASCADE,
    password_hash TEXT NOT NULL,
    password_algo TEXT NOT NULL DEFAULT 'argon2id',
    password_updated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    failed_attempts INTEGER NOT NULL DEFAULT 0,
    locked_until TIMESTAMPTZ
);

CREATE TABLE core_app.addresses (
    address_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES core_app.tenants(tenant_id) ON DELETE CASCADE,
    user_id BIGINT REFERENCES core_app.app_users(user_id) ON DELETE CASCADE,
    line_1 TEXT NOT NULL,
    line_2 TEXT,
    city TEXT NOT NULL,
    state_region TEXT,
    postal_code TEXT NOT NULL,
    country_code CHAR(2) NOT NULL,
    latitude NUMERIC(9,6),
    longitude NUMERIC(9,6),
    metadata JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT addresses_geo_chk
        CHECK (
            (latitude IS NULL AND longitude IS NULL)
            OR (latitude BETWEEN -90 AND 90 AND longitude BETWEEN -180 AND 180)
        )
);

CREATE TABLE core_app.products (
    product_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES core_app.tenants(tenant_id) ON DELETE CASCADE,
    sku TEXT NOT NULL,
    product_name TEXT NOT NULL,
    description TEXT,
    unit_price NUMERIC(12,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    attributes JSON NOT NULL DEFAULT '{}'::json,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT products_price_chk CHECK (unit_price >= 0),
    CONSTRAINT products_currency_chk CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT products_sku_chk CHECK (char_length(sku) BETWEEN 2 AND 64),
    CONSTRAINT products_tenant_sku_uk UNIQUE (tenant_id, sku)
);

CREATE TABLE core_app.warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES core_app.tenants(tenant_id) ON DELETE CASCADE,
    warehouse_code TEXT NOT NULL,
    warehouse_name TEXT NOT NULL,
    timezone_name TEXT NOT NULL DEFAULT 'UTC',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT warehouses_tenant_code_uk UNIQUE (tenant_id, warehouse_code),
    CONSTRAINT warehouses_code_chk CHECK (warehouse_code ~ '^[A-Z0-9_-]+$')
);

CREATE TABLE core_app.inventory_batches (
    inventory_batch_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES core_app.tenants(tenant_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES core_app.products(product_id) ON DELETE CASCADE,
    warehouse_id BIGINT NOT NULL REFERENCES core_app.warehouses(warehouse_id) ON DELETE CASCADE,
    batch_code TEXT NOT NULL,
    quantity NUMERIC(14,3) NOT NULL,
    reserved_quantity NUMERIC(14,3) NOT NULL DEFAULT 0,
    received_at DATE NOT NULL DEFAULT CURRENT_DATE,
    expires_at DATE,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT inventory_batches_qty_chk
        CHECK (
            quantity > 0
            AND reserved_quantity >= 0
            AND reserved_quantity <= quantity
        ),
    CONSTRAINT inventory_batches_dates_chk
        CHECK (
            expires_at IS NULL
            OR expires_at >= received_at
        ),
    CONSTRAINT inventory_batches_uk UNIQUE (warehouse_id, product_id, batch_code)
);

CREATE TABLE core_app.customer_orders (
    order_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES core_app.tenants(tenant_id) ON DELETE CASCADE,
    user_id BIGINT NOT NULL REFERENCES core_app.app_users(user_id) ON DELETE RESTRICT,
    order_number TEXT NOT NULL,
    order_status TEXT NOT NULL DEFAULT 'pending',
    billing_address_id BIGINT REFERENCES core_app.addresses(address_id) ON DELETE RESTRICT,
    shipping_address_id BIGINT REFERENCES core_app.addresses(address_id) ON DELETE RESTRICT,
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    placed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    paid_at TIMESTAMPTZ,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    CONSTRAINT customer_orders_amounts_chk
        CHECK (
            subtotal_amount >= 0
            AND tax_amount >= 0
            AND total_amount >= 0
            AND total_amount >= subtotal_amount
        ),
    CONSTRAINT customer_orders_currency_chk CHECK (currency_code ~ '^[A-Z]{3}$'),
    CONSTRAINT customer_orders_uk UNIQUE (tenant_id, order_number)
);

CREATE TABLE core_app.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES core_app.customer_orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES core_app.products(product_id) ON DELETE RESTRICT,
    line_no INTEGER NOT NULL,
    quantity NUMERIC(14,3) NOT NULL,
    unit_price NUMERIC(14,2) NOT NULL,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    CONSTRAINT order_items_qty_chk CHECK (quantity > 0),
    CONSTRAINT order_items_amount_chk
        CHECK (
            unit_price >= 0
            AND discount_amount >= 0
            AND line_total >= 0
            AND line_total <= (quantity * unit_price)
        ),
    CONSTRAINT order_items_order_line_uk UNIQUE (order_id, line_no)
);

CREATE TABLE core_app.payments (
    payment_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES core_app.tenants(tenant_id) ON DELETE CASCADE,
    order_id BIGINT NOT NULL REFERENCES core_app.customer_orders(order_id) ON DELETE CASCADE,
    payment_reference TEXT NOT NULL UNIQUE,
    payment_method TEXT NOT NULL,
    amount NUMERIC(14,2) NOT NULL,
    status TEXT NOT NULL DEFAULT 'authorized',
    processed_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    gateway_payload JSON NOT NULL DEFAULT '{}'::json,
    CONSTRAINT payments_amount_chk CHECK (amount >= 0)
);

CREATE TABLE core_app.shipment_events (
    shipment_event_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES core_app.customer_orders(order_id) ON DELETE CASCADE,
    warehouse_id BIGINT NOT NULL REFERENCES core_app.warehouses(warehouse_id) ON DELETE RESTRICT,
    event_type TEXT NOT NULL,
    event_timestamp TIMESTAMPTZ NOT NULL DEFAULT now(),
    payload JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE core_app.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES core_app.tenants(tenant_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES core_app.app_users(user_id) ON DELETE RESTRICT,
    action_name TEXT NOT NULL,
    entity_name TEXT NOT NULL,
    entity_id TEXT NOT NULL,
    old_data JSON,
    new_data JSON,
    request_context JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE core_app.api_keys (
    api_key_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES core_app.tenants(tenant_id) ON DELETE CASCADE,
    user_id BIGINT REFERENCES core_app.app_users(user_id) ON DELETE CASCADE,
    key_prefix TEXT NOT NULL,
    key_hash TEXT NOT NULL UNIQUE,
    scopes TEXT[] NOT NULL DEFAULT ARRAY['orders:read']::TEXT[],
    expires_at TIMESTAMPTZ,
    revoked_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT api_keys_state_chk
        CHECK (
            revoked_at IS NULL
            OR revoked_at >= created_at
        )
);

CREATE TABLE reporting_app.daily_sales_snapshot (
    snapshot_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES core_app.tenants(tenant_id) ON DELETE CASCADE,
    sales_date DATE NOT NULL,
    order_count INTEGER NOT NULL DEFAULT 0,
    gross_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    net_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
    CONSTRAINT daily_sales_snapshot_metrics_chk
        CHECK (
            order_count >= 0
            AND gross_amount >= 0
            AND net_amount >= 0
            AND gross_amount >= net_amount
        ),
    CONSTRAINT daily_sales_snapshot_uk UNIQUE (tenant_id, sales_date, currency_code)
);

CREATE UNIQUE INDEX app_users_tenant_email_uix
    ON core_app.app_users (tenant_id, lower(email));

CREATE INDEX app_users_tenant_active_idx
    ON core_app.app_users (tenant_id, is_active);

CREATE INDEX products_tenant_active_idx
    ON core_app.products (tenant_id, is_active, product_name);

CREATE INDEX inventory_batches_lookup_idx
    ON core_app.inventory_batches (tenant_id, warehouse_id, product_id);

CREATE INDEX customer_orders_tenant_status_placed_idx
    ON core_app.customer_orders (tenant_id, order_status, placed_at DESC);

CREATE INDEX order_items_order_idx
    ON core_app.order_items (order_id);

CREATE INDEX payments_tenant_processed_idx
    ON core_app.payments (tenant_id, processed_at DESC);

CREATE INDEX shipment_events_order_ts_idx
    ON core_app.shipment_events (order_id, event_timestamp DESC);

CREATE INDEX audit_log_tenant_entity_idx
    ON core_app.audit_log (tenant_id, entity_name, created_at DESC);

CREATE INDEX api_keys_tenant_user_idx
    ON core_app.api_keys (tenant_id, user_id);

INSERT INTO core_app.tenants (
    tenant_code,
    display_name,
    status,
    metadata
)
SELECT
    v.tenant_code,
    v.display_name,
    CASE
        WHEN v.is_enabled THEN 'active'
        ELSE 'suspended'
    END AS status,
    json_build_object(
        'tier', v.tier_name,
        'features', json_build_array(
            CASE WHEN v.enable_orders THEN 'orders' ELSE 'no-orders' END,
            CASE WHEN v.enable_inventory THEN 'inventory' ELSE 'no-inventory' END,
            CASE WHEN v.enable_reporting THEN 'reporting' ELSE 'no-reporting' END
        ),
        'limits', json_build_object(
            'max_users', v.max_users,
            'max_skus', v.max_skus,
            'max_monthly_orders', v.max_monthly_orders
        ),
        'contact', json_build_object(
            'email', lower(v.contact_email),
            'phone', regexp_replace(v.contact_phone, '[^0-9+]', '', 'g')
        )
    ) AS metadata
FROM (
    VALUES
        ('ACME_US', 'Acme Corporation US', TRUE,  'enterprise', TRUE, TRUE, TRUE, 5000, 200000, 1200000, 'ops@acme.example', '+1 (555) 111-2000'),
        ('NOVA_EU', 'Nova Retail Europe', TRUE,   'business',   TRUE, TRUE, TRUE, 1200,  60000,  350000, 'support@nova.example', '+49 30 1234 5678'),
        ('BETA_AP', 'Beta Market APAC',   FALSE,  'starter',    TRUE, FALSE, TRUE,  120,   8000,   40000, 'team@beta.example', '+65 6123 9988')
) AS v(
    tenant_code,
    display_name,
    is_enabled,
    tier_name,
    enable_orders,
    enable_inventory,
    enable_reporting,
    max_users,
    max_skus,
    max_monthly_orders,
    contact_email,
    contact_phone
);

INSERT INTO core_app.app_users (
    tenant_id,
    external_ref,
    email,
    full_name,
    phone,
    is_active,
    profile
)
SELECT
    t.tenant_id,
    concat('ext-', t.tenant_code, '-', to_char(gs.n, 'FM0000')) AS external_ref,
    lower(concat('user', gs.n, '.', replace(t.tenant_code, '_', ''), '@example.org')) AS email,
    initcap(replace(concat('primary user ', gs.n, ' ', t.tenant_code), '_', ' ')) AS full_name,
    concat('+1-555-', lpad((1000 + gs.n)::text, 4, '0')) AS phone,
    (gs.n % 5) <> 0 AS is_active,
    json_build_object(
        'locale', CASE WHEN gs.n % 2 = 0 THEN 'en-US' ELSE 'en-GB' END,
        'timezone', CASE WHEN gs.n % 3 = 0 THEN 'UTC' ELSE 'America/New_York' END,
        'flags', json_build_array(
            CASE WHEN gs.n % 2 = 0 THEN 'can_export' ELSE 'read_only' END,
            CASE WHEN gs.n % 3 = 0 THEN 'beta_user' ELSE 'stable_user' END
        )
    ) AS profile
FROM core_app.tenants t
CROSS JOIN LATERAL generate_series(1, 6) AS gs(n);

REVOKE ALL ON SCHEMA core_app FROM PUBLIC;
REVOKE ALL ON SCHEMA reporting_app FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA core_app FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA reporting_app FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA core_app FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA reporting_app FROM PUBLIC;

GRANT USAGE ON SCHEMA core_app TO app_readonly;
GRANT USAGE ON SCHEMA core_app TO app_writer;
GRANT USAGE, CREATE ON SCHEMA core_app TO app_admin;

GRANT USAGE ON SCHEMA reporting_app TO app_readonly;
GRANT USAGE ON SCHEMA reporting_app TO app_writer;
GRANT USAGE, CREATE ON SCHEMA reporting_app TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA core_app TO app_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting_app TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA core_app TO app_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting_app TO app_writer;

REVOKE DELETE ON TABLE core_app.audit_log FROM app_writer;
GRANT INSERT, SELECT ON TABLE core_app.audit_log TO app_writer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA core_app TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA reporting_app TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA core_app TO app_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA reporting_app TO app_readonly;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA core_app TO app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA reporting_app TO app_writer;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA core_app TO app_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA reporting_app TO app_admin;