DROP SCHEMA IF EXISTS app_reporting CASCADE;
DROP SCHEMA IF EXISTS app_audit CASCADE;
DROP SCHEMA IF EXISTS app_core CASCADE;
DROP ROLE IF EXISTS app_support_user;
DROP ROLE IF EXISTS app_reporter;
DROP ROLE IF EXISTS app_service;
DROP ROLE IF EXISTS app_analyst;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_admin NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_analyst NOLOGIN;
CREATE ROLE app_service LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_reporter LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_support_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_admin TO app_service;
GRANT app_writer TO app_service;
GRANT app_readonly TO app_reporter;
GRANT app_analyst TO app_reporter;
GRANT app_writer TO app_support_user;

CREATE SCHEMA app_core;
CREATE SCHEMA app_audit;
CREATE SCHEMA app_reporting;

REVOKE ALL ON SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON SCHEMA app_audit FROM PUBLIC;
REVOKE ALL ON SCHEMA app_reporting FROM PUBLIC;

GRANT USAGE ON SCHEMA app_core TO app_readonly, app_writer, app_admin, app_analyst;
GRANT USAGE ON SCHEMA app_audit TO app_admin, app_analyst;
GRANT USAGE ON SCHEMA app_reporting TO app_readonly, app_writer, app_admin, app_analyst;

CREATE TABLE app_core.tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(50) NOT NULL UNIQUE,
    tenant_name VARCHAR(200) NOT NULL,
    billing_email VARCHAR(255) NOT NULL,
    plan_name VARCHAR(50) NOT NULL DEFAULT 'standard',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT tenants_plan_name_valid CHECK (plan_name IN ('trial', 'standard', 'premium', 'enterprise'))
);

CREATE TABLE app_core.users (
    user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    email VARCHAR(255) NOT NULL,
    full_name VARCHAR(200) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    failed_login_attempts INTEGER NOT NULL DEFAULT 0,
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT users_status_valid CHECK (status IN ('active', 'locked', 'disabled')),
    CONSTRAINT users_failed_login_attempts_non_negative CHECK (failed_login_attempts >= 0),
    CONSTRAINT users_email_unique_per_tenant UNIQUE (tenant_id, email)
);

CREATE TABLE app_core.user_sessions (
    session_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES app_core.users(user_id) ON DELETE CASCADE,
    session_token VARCHAR(255) NOT NULL UNIQUE,
    ip_address VARCHAR(64) NOT NULL,
    user_agent TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMPTZ NOT NULL,
    revoked_at TIMESTAMPTZ,
    CONSTRAINT user_sessions_expiry_after_creation CHECK (expires_at > created_at)
);

CREATE TABLE app_core.products (
    product_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    sku VARCHAR(100) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    category VARCHAR(100) NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT products_unit_price_non_negative CHECK (unit_price >= 0),
    CONSTRAINT products_sku_unique_per_tenant UNIQUE (tenant_id, sku)
);

CREATE TABLE app_core.warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    warehouse_code VARCHAR(50) NOT NULL,
    warehouse_name VARCHAR(200) NOT NULL,
    city VARCHAR(100) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT warehouses_country_code_uppercase CHECK (country_code = UPPER(country_code)),
    CONSTRAINT warehouses_code_unique_per_tenant UNIQUE (tenant_id, warehouse_code)
);

CREATE TABLE app_core.inventory_batches (
    batch_id BIGSERIAL PRIMARY KEY,
    product_id BIGINT NOT NULL REFERENCES app_core.products(product_id) ON DELETE CASCADE,
    warehouse_id BIGINT NOT NULL REFERENCES app_core.warehouses(warehouse_id) ON DELETE CASCADE,
    batch_number VARCHAR(80) NOT NULL,
    quantity_on_hand INTEGER NOT NULL,
    quantity_reserved INTEGER NOT NULL DEFAULT 0,
    received_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMPTZ,
    CONSTRAINT inventory_batches_quantities_non_negative CHECK (quantity_on_hand >= 0 AND quantity_reserved >= 0),
    CONSTRAINT inventory_batches_reserved_not_exceed_on_hand CHECK (quantity_reserved <= quantity_on_hand),
    CONSTRAINT inventory_batches_unique_per_location UNIQUE (product_id, warehouse_id, batch_number)
);

CREATE TABLE app_core.orders (
    order_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    customer_user_id BIGINT REFERENCES app_core.users(user_id) ON DELETE RESTRICT,
    order_number VARCHAR(80) NOT NULL,
    order_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    shipping_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    placed_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT orders_status_valid CHECK (order_status IN ('draft', 'placed', 'paid', 'shipped', 'cancelled', 'refunded')),
    CONSTRAINT orders_currency_code_uppercase CHECK (currency_code = UPPER(currency_code)),
    CONSTRAINT orders_amounts_non_negative CHECK (subtotal_amount >= 0 AND discount_amount >= 0 AND tax_amount >= 0 AND shipping_amount >= 0 AND total_amount >= 0),
    CONSTRAINT orders_order_number_unique_per_tenant UNIQUE (tenant_id, order_number)
);

CREATE TABLE app_core.order_items (
    order_item_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app_core.orders(order_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES app_core.products(product_id) ON DELETE RESTRICT,
    line_number INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL,
    discount_amount NUMERIC(12,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT order_items_quantity_positive CHECK (quantity > 0),
    CONSTRAINT order_items_prices_non_negative CHECK (unit_price >= 0 AND discount_amount >= 0 AND line_total >= 0),
    CONSTRAINT order_items_unique_line UNIQUE (order_id, line_number)
);

CREATE TABLE app_core.payments (
    payment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app_core.orders(order_id) ON DELETE CASCADE,
    payment_method VARCHAR(30) NOT NULL,
    payment_provider VARCHAR(80) NOT NULL,
    external_reference VARCHAR(120),
    payment_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    amount NUMERIC(14,2) NOT NULL,
    authorized_at TIMESTAMPTZ,
    captured_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT payments_method_valid CHECK (payment_method IN ('card', 'bank_transfer', 'wallet', 'cash')),
    CONSTRAINT payments_status_valid CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded')),
    CONSTRAINT payments_amount_positive CHECK (amount > 0)
);

CREATE TABLE app_core.shipments (
    shipment_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL REFERENCES app_core.orders(order_id) ON DELETE CASCADE,
    warehouse_id BIGINT NOT NULL REFERENCES app_core.warehouses(warehouse_id) ON DELETE RESTRICT,
    shipment_number VARCHAR(100) NOT NULL UNIQUE,
    carrier_name VARCHAR(120) NOT NULL,
    tracking_number VARCHAR(120),
    shipment_status VARCHAR(30) NOT NULL DEFAULT 'pending',
    shipped_at TIMESTAMPTZ,
    delivered_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT shipments_status_valid CHECK (shipment_status IN ('pending', 'packed', 'shipped', 'in_transit', 'delivered', 'returned'))
);

CREATE TABLE app_core.shipment_items (
    shipment_item_id BIGSERIAL PRIMARY KEY,
    shipment_id BIGINT NOT NULL REFERENCES app_core.shipments(shipment_id) ON DELETE CASCADE,
    order_item_id BIGINT NOT NULL REFERENCES app_core.order_items(order_item_id) ON DELETE RESTRICT,
    quantity_shipped INTEGER NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT shipment_items_quantity_positive CHECK (quantity_shipped > 0),
    CONSTRAINT shipment_items_unique_pair UNIQUE (shipment_id, order_item_id)
);

CREATE TABLE app_core.support_tickets (
    ticket_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    requester_user_id BIGINT NOT NULL REFERENCES app_core.users(user_id) ON DELETE RESTRICT,
    related_order_id BIGINT REFERENCES app_core.orders(order_id) ON DELETE RESTRICT,
    ticket_subject VARCHAR(255) NOT NULL,
    ticket_priority VARCHAR(20) NOT NULL DEFAULT 'normal',
    ticket_status VARCHAR(20) NOT NULL DEFAULT 'open',
    opened_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    closed_at TIMESTAMPTZ,
    CONSTRAINT support_tickets_priority_valid CHECK (ticket_priority IN ('low', 'normal', 'high', 'urgent')),
    CONSTRAINT support_tickets_status_valid CHECK (ticket_status IN ('open', 'in_progress', 'resolved', 'closed'))
);

CREATE TABLE app_core.ticket_events (
    ticket_event_id BIGSERIAL PRIMARY KEY,
    ticket_id BIGINT NOT NULL REFERENCES app_core.support_tickets(ticket_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES app_core.users(user_id) ON DELETE RESTRICT,
    event_type VARCHAR(30) NOT NULL,
    event_message TEXT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT ticket_events_type_valid CHECK (event_type IN ('comment', 'status_change', 'priority_change', 'assignment_change'))
);

CREATE TABLE app_audit.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES app_core.users(user_id) ON DELETE RESTRICT,
    event_scope VARCHAR(120) NOT NULL,
    event_action VARCHAR(120) NOT NULL,
    target_table VARCHAR(120) NOT NULL,
    target_record_id BIGINT,
    event_details TEXT NOT NULL,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE app_audit.data_change_log (
    change_log_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES app_core.users(user_id) ON DELETE RESTRICT,
    table_name VARCHAR(120) NOT NULL,
    operation_name VARCHAR(20) NOT NULL,
    primary_key_value VARCHAR(120) NOT NULL,
    old_value_text TEXT,
    new_value_text TEXT,
    changed_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT data_change_log_operation_valid CHECK (operation_name IN ('insert', 'update', 'delete'))
);

CREATE TABLE app_audit.login_history (
    login_history_id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES app_core.users(user_id) ON DELETE CASCADE,
    login_result VARCHAR(20) NOT NULL,
    source_label VARCHAR(80) NOT NULL,
    ip_address VARCHAR(64) NOT NULL,
    user_agent TEXT NOT NULL,
    attempted_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT login_history_result_valid CHECK (login_result IN ('success', 'failure', 'blocked'))
);

CREATE TABLE app_reporting.daily_sales_snapshot (
    snapshot_date DATE NOT NULL,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    order_count INTEGER NOT NULL DEFAULT 0,
    paid_order_count INTEGER NOT NULL DEFAULT 0,
    gross_revenue NUMERIC(16,2) NOT NULL DEFAULT 0,
    net_revenue NUMERIC(16,2) NOT NULL DEFAULT 0,
    average_order_value NUMERIC(16,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT daily_sales_snapshot_pk PRIMARY KEY (snapshot_date, tenant_id),
    CONSTRAINT daily_sales_snapshot_non_negative CHECK (order_count >= 0 AND paid_order_count >= 0 AND gross_revenue >= 0 AND net_revenue >= 0 AND average_order_value >= 0)
);

CREATE TABLE app_reporting.inventory_health_snapshot (
    snapshot_date DATE NOT NULL,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES app_core.products(product_id) ON DELETE CASCADE,
    total_on_hand INTEGER NOT NULL DEFAULT 0,
    total_reserved INTEGER NOT NULL DEFAULT 0,
    available_to_sell INTEGER NOT NULL DEFAULT 0,
    low_stock_flag BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT inventory_health_snapshot_pk PRIMARY KEY (snapshot_date, tenant_id, product_id),
    CONSTRAINT inventory_health_snapshot_non_negative CHECK (total_on_hand >= 0 AND total_reserved >= 0 AND available_to_sell >= 0)
);

CREATE VIEW app_reporting.v_order_performance AS
SELECT
    o.order_id,
    o.tenant_id,
    t.tenant_code,
    t.tenant_name,
    o.order_number,
    o.order_status,
    o.currency_code,
    o.subtotal_amount,
    o.discount_amount,
    o.tax_amount,
    o.shipping_amount,
    o.total_amount,
    COALESCE(p.total_paid_amount, 0::NUMERIC(14,2)) AS total_paid_amount,
    COALESCE(oi.item_count, 0) AS item_count,
    COALESCE(oi.total_quantity, 0) AS total_quantity,
    CASE
        WHEN o.order_status IN ('cancelled', 'refunded') THEN 'closed_negative'
        WHEN COALESCE(p.total_paid_amount, 0::NUMERIC(14,2)) >= o.total_amount AND o.total_amount > 0 THEN 'fully_paid'
        WHEN COALESCE(p.total_paid_amount, 0::NUMERIC(14,2)) > 0 AND COALESCE(p.total_paid_amount, 0::NUMERIC(14,2)) < o.total_amount THEN 'partially_paid'
        WHEN o.order_status IN ('draft', 'placed') THEN 'awaiting_payment'
        ELSE 'other'
    END AS payment_bucket,
    CASE
        WHEN o.placed_at IS NULL THEN 0
        ELSE GREATEST(EXTRACT(EPOCH FROM (NOW() - o.placed_at))::BIGINT, 0)
    END AS order_age_seconds,
    o.created_at,
    o.updated_at
FROM app_core.orders o
JOIN app_core.tenants t
    ON t.tenant_id = o.tenant_id
LEFT JOIN (
    SELECT
        p.order_id,
        SUM(
            CASE
                WHEN p.payment_status IN ('authorized', 'captured') THEN p.amount
                ELSE 0::NUMERIC(14,2)
            END
        ) AS total_paid_amount
    FROM app_core.payments p
    GROUP BY p.order_id
) p
    ON p.order_id = o.order_id
LEFT JOIN (
    SELECT
        oi.order_id,
        COUNT(*) AS item_count,
        SUM(oi.quantity) AS total_quantity
    FROM app_core.order_items oi
    GROUP BY oi.order_id
) oi
    ON oi.order_id = o.order_id;

CREATE INDEX idx_users_tenant_status ON app_core.users (tenant_id, status);
CREATE INDEX idx_user_sessions_user_expires ON app_core.user_sessions (user_id, expires_at);
CREATE INDEX idx_products_tenant_category ON app_core.products (tenant_id, category);
CREATE INDEX idx_inventory_batches_product_warehouse ON app_core.inventory_batches (product_id, warehouse_id);
CREATE INDEX idx_orders_tenant_status_created ON app_core.orders (tenant_id, order_status, created_at);
CREATE INDEX idx_order_items_order_product ON app_core.order_items (order_id, product_id);
CREATE INDEX idx_payments_order_status ON app_core.payments (order_id, payment_status);
CREATE INDEX idx_shipments_order_status ON app_core.shipments (order_id, shipment_status);
CREATE INDEX idx_support_tickets_tenant_status ON app_core.support_tickets (tenant_id, ticket_status);
CREATE INDEX idx_ticket_events_ticket_created ON app_core.ticket_events (ticket_id, created_at);
CREATE INDEX idx_audit_events_tenant_occurred ON app_audit.audit_events (tenant_id, occurred_at);
CREATE INDEX idx_data_change_log_table_changed ON app_audit.data_change_log (table_name, changed_at);
CREATE INDEX idx_login_history_user_attempted ON app_audit.login_history (user_id, attempted_at);
CREATE INDEX idx_daily_sales_snapshot_tenant_date ON app_reporting.daily_sales_snapshot (tenant_id, snapshot_date);
CREATE INDEX idx_inventory_health_snapshot_tenant_date ON app_reporting.inventory_health_snapshot (tenant_id, snapshot_date);

REVOKE ALL ON ALL TABLES IN SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA app_audit FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA app_reporting FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA app_audit FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA app_reporting FROM PUBLIC;

GRANT SELECT ON ALL TABLES IN SCHEMA app_core TO app_readonly, app_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_core TO app_writer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_core TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA app_reporting TO app_readonly, app_writer, app_analyst;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_reporting TO app_admin;

GRANT SELECT ON app_audit.audit_events TO app_analyst;
GRANT SELECT ON app_audit.data_change_log TO app_analyst;
GRANT SELECT ON app_audit.login_history TO app_analyst;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_audit TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_writer, app_admin;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_readonly, app_analyst;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_audit TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_reporting TO app_admin;

REVOKE DELETE ON app_core.payments FROM app_writer;
GRANT INSERT, SELECT, UPDATE ON app_core.payments TO app_writer;
GRANT SELECT ON app_reporting.v_order_performance TO app_readonly, app_writer, app_analyst;