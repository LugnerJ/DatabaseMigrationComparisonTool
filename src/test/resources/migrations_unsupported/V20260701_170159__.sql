DROP SCHEMA IF EXISTS app_core CASCADE;
DROP ROLE IF EXISTS app_user_reader;
DROP ROLE IF EXISTS app_user_writer;
DROP ROLE IF EXISTS app_user_admin;

CREATE ROLE app_user_admin
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
INHERIT
NOREPLICATION;

CREATE ROLE app_user_writer
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
INHERIT
NOREPLICATION;

CREATE ROLE app_user_reader
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
INHERIT
NOREPLICATION;

CREATE SCHEMA app_core;

CREATE TABLE app_core.tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(40) NOT NULL UNIQUE,
    tenant_name VARCHAR(200) NOT NULL,
    legal_name VARCHAR(300) NOT NULL,
    billing_email VARCHAR(320) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    plan_tier VARCHAR(30) NOT NULL DEFAULT 'standard',
    timezone_name VARCHAR(100) NOT NULL DEFAULT 'UTC',
    metadata JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT tenants_status_chk CHECK (status IN ('active', 'suspended', 'archived')),
    CONSTRAINT tenants_plan_tier_chk CHECK (plan_tier IN ('trial', 'standard', 'premium', 'enterprise')),
    CONSTRAINT tenants_code_len_chk CHECK (char_length(tenant_code) >= 3)
);

CREATE TABLE app_core.app_users (
    user_id BIGSERIAL PRIMARY KEY,
    external_ref VARCHAR(80),
    email VARCHAR(320) NOT NULL,
    password_hash TEXT NOT NULL,
    given_name VARCHAR(120) NOT NULL,
    family_name VARCHAR(120) NOT NULL,
    locale VARCHAR(20) NOT NULL DEFAULT 'en-US',
    is_platform_admin BOOLEAN NOT NULL DEFAULT FALSE,
    user_status VARCHAR(20) NOT NULL DEFAULT 'active',
    last_login_at TIMESTAMPTZ,
    profile JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT app_users_email_chk CHECK (position('@' IN email) > 1),
    CONSTRAINT app_users_status_chk CHECK (user_status IN ('invited', 'active', 'disabled', 'deleted'))
);

CREATE TABLE app_core.tenant_memberships (
    tenant_membership_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    membership_role VARCHAR(30) NOT NULL,
    membership_status VARCHAR(20) NOT NULL DEFAULT 'active',
    invited_by_user_id BIGINT,
    invited_at TIMESTAMPTZ,
    joined_at TIMESTAMPTZ,
    permissions JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT tenant_memberships_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT tenant_memberships_user_fk FOREIGN KEY (user_id) REFERENCES app_core.app_users(user_id) ON DELETE CASCADE,
    CONSTRAINT tenant_memberships_invited_by_fk FOREIGN KEY (invited_by_user_id) REFERENCES app_core.app_users(user_id),
    CONSTRAINT tenant_memberships_unique UNIQUE (tenant_id, user_id),
    CONSTRAINT tenant_memberships_role_chk CHECK (membership_role IN ('owner', 'admin', 'manager', 'member', 'auditor')),
    CONSTRAINT tenant_memberships_status_chk CHECK (membership_status IN ('invited', 'active', 'suspended', 'removed'))
);

CREATE TABLE app_core.projects (
    project_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    project_key VARCHAR(40) NOT NULL,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    owner_user_id BIGINT NOT NULL,
    visibility VARCHAR(20) NOT NULL DEFAULT 'private',
    lifecycle_state VARCHAR(20) NOT NULL DEFAULT 'active',
    settings JSON NOT NULL DEFAULT '{}'::json,
    starts_on DATE,
    ends_on DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT projects_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT projects_owner_fk FOREIGN KEY (owner_user_id) REFERENCES app_core.app_users(user_id),
    CONSTRAINT projects_unique_key UNIQUE (tenant_id, project_key),
    CONSTRAINT projects_visibility_chk CHECK (visibility IN ('private', 'internal', 'public')),
    CONSTRAINT projects_state_chk CHECK (lifecycle_state IN ('planned', 'active', 'on_hold', 'completed', 'archived')),
    CONSTRAINT projects_date_window_chk CHECK (ends_on IS NULL OR starts_on IS NULL OR ends_on >= starts_on)
);

CREATE TABLE app_core.project_memberships (
    project_membership_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    project_id BIGINT NOT NULL,
    user_id BIGINT NOT NULL,
    project_role VARCHAR(30) NOT NULL,
    allocation_percent NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    active_from DATE,
    active_until DATE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT project_memberships_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT project_memberships_project_fk FOREIGN KEY (project_id) REFERENCES app_core.projects(project_id) ON DELETE CASCADE,
    CONSTRAINT project_memberships_user_fk FOREIGN KEY (user_id) REFERENCES app_core.app_users(user_id) ON DELETE CASCADE,
    CONSTRAINT project_memberships_unique UNIQUE (project_id, user_id),
    CONSTRAINT project_memberships_role_chk CHECK (project_role IN ('lead', 'maintainer', 'developer', 'reporter', 'viewer')),
    CONSTRAINT project_memberships_allocation_chk CHECK (allocation_percent >= 0.00 AND allocation_percent <= 100.00),
    CONSTRAINT project_memberships_window_chk CHECK (active_until IS NULL OR active_from IS NULL OR active_until >= active_from)
);

CREATE TABLE app_core.environments (
    environment_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    project_id BIGINT NOT NULL,
    environment_name VARCHAR(80) NOT NULL,
    environment_type VARCHAR(30) NOT NULL,
    region_code VARCHAR(30) NOT NULL,
    endpoint_url TEXT,
    deployment_strategy VARCHAR(30) NOT NULL DEFAULT 'rolling',
    is_production BOOLEAN NOT NULL DEFAULT FALSE,
    config JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT environments_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT environments_project_fk FOREIGN KEY (project_id) REFERENCES app_core.projects(project_id) ON DELETE CASCADE,
    CONSTRAINT environments_unique_name UNIQUE (project_id, environment_name),
    CONSTRAINT environments_type_chk CHECK (environment_type IN ('dev', 'test', 'staging', 'prod', 'sandbox')),
    CONSTRAINT environments_strategy_chk CHECK (deployment_strategy IN ('rolling', 'blue_green', 'canary', 'recreate'))
);

CREATE TABLE app_core.service_accounts (
    service_account_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    project_id BIGINT NOT NULL,
    service_name VARCHAR(120) NOT NULL,
    principal VARCHAR(180) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    secret_rotates_every_days INTEGER NOT NULL DEFAULT 90,
    last_rotated_at TIMESTAMPTZ,
    created_by_user_id BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT service_accounts_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT service_accounts_project_fk FOREIGN KEY (project_id) REFERENCES app_core.projects(project_id) ON DELETE CASCADE,
    CONSTRAINT service_accounts_created_by_fk FOREIGN KEY (created_by_user_id) REFERENCES app_core.app_users(user_id),
    CONSTRAINT service_accounts_unique_principal UNIQUE (tenant_id, principal),
    CONSTRAINT service_accounts_status_chk CHECK (status IN ('active', 'disabled', 'revoked')),
    CONSTRAINT service_accounts_rotation_chk CHECK (secret_rotates_every_days >= 1 AND secret_rotates_every_days <= 3650)
);

CREATE TABLE app_core.api_tokens (
    api_token_id BIGSERIAL PRIMARY KEY,
    service_account_id BIGINT NOT NULL,
    token_fingerprint VARCHAR(128) NOT NULL,
    token_scope VARCHAR(40) NOT NULL,
    token_status VARCHAR(20) NOT NULL DEFAULT 'active',
    issued_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMPTZ,
    revoked_at TIMESTAMPTZ,
    revoked_reason TEXT,
    CONSTRAINT api_tokens_service_account_fk FOREIGN KEY (service_account_id) REFERENCES app_core.service_accounts(service_account_id) ON DELETE CASCADE,
    CONSTRAINT api_tokens_unique_fingerprint UNIQUE (token_fingerprint),
    CONSTRAINT api_tokens_scope_chk CHECK (token_scope IN ('read', 'write', 'admin', 'deploy', 'ops')),
    CONSTRAINT api_tokens_status_chk CHECK (token_status IN ('active', 'expired', 'revoked')),
    CONSTRAINT api_tokens_expiry_chk CHECK (expires_at IS NULL OR expires_at > issued_at)
);

CREATE TABLE app_core.products (
    product_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    sku VARCHAR(64) NOT NULL,
    product_name VARCHAR(240) NOT NULL,
    product_type VARCHAR(40) NOT NULL,
    unit_of_measure VARCHAR(20) NOT NULL DEFAULT 'unit',
    list_price NUMERIC(14,2) NOT NULL,
    cost_price NUMERIC(14,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    tags TEXT[] NOT NULL DEFAULT ARRAY[]::TEXT[],
    attributes JSON NOT NULL DEFAULT '{}'::json,
    created_by_user_id BIGINT NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT products_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT products_created_by_fk FOREIGN KEY (created_by_user_id) REFERENCES app_core.app_users(user_id),
    CONSTRAINT products_unique_sku UNIQUE (tenant_id, sku),
    CONSTRAINT products_type_chk CHECK (product_type IN ('physical', 'digital', 'service', 'bundle')),
    CONSTRAINT products_price_chk CHECK (list_price >= 0 AND cost_price >= 0)
);

CREATE TABLE app_core.warehouses (
    warehouse_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    warehouse_code VARCHAR(40) NOT NULL,
    warehouse_name VARCHAR(200) NOT NULL,
    country_code CHAR(2) NOT NULL,
    city_name VARCHAR(120) NOT NULL,
    timezone_name VARCHAR(100) NOT NULL DEFAULT 'UTC',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    capacity_units BIGINT,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT warehouses_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT warehouses_unique_code UNIQUE (tenant_id, warehouse_code),
    CONSTRAINT warehouses_capacity_chk CHECK (capacity_units IS NULL OR capacity_units >= 0)
);

CREATE TABLE app_core.stock_movements (
    stock_movement_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    warehouse_id BIGINT NOT NULL,
    movement_type VARCHAR(20) NOT NULL,
    quantity_delta NUMERIC(14,3) NOT NULL,
    unit_cost NUMERIC(14,4),
    reference_kind VARCHAR(30),
    reference_id VARCHAR(80),
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    performed_by_user_id BIGINT NOT NULL,
    notes TEXT,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    CONSTRAINT stock_movements_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT stock_movements_product_fk FOREIGN KEY (product_id) REFERENCES app_core.products(product_id) ON DELETE CASCADE,
    CONSTRAINT stock_movements_warehouse_fk FOREIGN KEY (warehouse_id) REFERENCES app_core.warehouses(warehouse_id) ON DELETE CASCADE,
    CONSTRAINT stock_movements_user_fk FOREIGN KEY (performed_by_user_id) REFERENCES app_core.app_users(user_id),
    CONSTRAINT stock_movements_type_chk CHECK (movement_type IN ('receipt', 'issue', 'transfer_in', 'transfer_out', 'adjustment', 'return')),
    CONSTRAINT stock_movements_qty_chk CHECK (quantity_delta <> 0),
    CONSTRAINT stock_movements_cost_chk CHECK (unit_cost IS NULL OR unit_cost >= 0)
);

CREATE TABLE app_core.customer_orders (
    order_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    order_number VARCHAR(50) NOT NULL,
    customer_ref VARCHAR(80) NOT NULL,
    order_status VARCHAR(20) NOT NULL DEFAULT 'draft',
    order_source VARCHAR(30) NOT NULL DEFAULT 'web',
    ordered_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expected_ship_at TIMESTAMPTZ,
    shipped_at TIMESTAMPTZ,
    cancelled_at TIMESTAMPTZ,
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    placed_by_user_id BIGINT NOT NULL,
    notes TEXT,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    CONSTRAINT customer_orders_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT customer_orders_user_fk FOREIGN KEY (placed_by_user_id) REFERENCES app_core.app_users(user_id),
    CONSTRAINT customer_orders_unique_number UNIQUE (tenant_id, order_number),
    CONSTRAINT customer_orders_status_chk CHECK (order_status IN ('draft', 'submitted', 'confirmed', 'partially_shipped', 'shipped', 'cancelled', 'completed')),
    CONSTRAINT customer_orders_source_chk CHECK (order_source IN ('web', 'api', 'phone', 'email', 'marketplace')),
    CONSTRAINT customer_orders_amounts_chk CHECK (subtotal_amount >= 0 AND tax_amount >= 0 AND discount_amount >= 0 AND total_amount >= 0)
);

CREATE TABLE app_core.order_lines (
    order_line_id BIGSERIAL PRIMARY KEY,
    order_id BIGINT NOT NULL,
    product_id BIGINT NOT NULL,
    line_number INTEGER NOT NULL,
    quantity NUMERIC(14,3) NOT NULL,
    unit_price NUMERIC(14,4) NOT NULL,
    discount_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(7,4) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT order_lines_order_fk FOREIGN KEY (order_id) REFERENCES app_core.customer_orders(order_id) ON DELETE CASCADE,
    CONSTRAINT order_lines_product_fk FOREIGN KEY (product_id) REFERENCES app_core.products(product_id),
    CONSTRAINT order_lines_unique_line UNIQUE (order_id, line_number),
    CONSTRAINT order_lines_quantity_chk CHECK (quantity > 0),
    CONSTRAINT order_lines_unit_price_chk CHECK (unit_price >= 0),
    CONSTRAINT order_lines_rate_chk CHECK (discount_rate >= 0 AND discount_rate <= 1 AND tax_rate >= 0 AND tax_rate <= 1),
    CONSTRAINT order_lines_total_chk CHECK (line_total >= 0)
);

CREATE TABLE app_core.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    order_id BIGINT NOT NULL,
    invoice_number VARCHAR(60) NOT NULL,
    invoice_status VARCHAR(20) NOT NULL DEFAULT 'open',
    issued_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    due_at TIMESTAMPTZ,
    closed_at TIMESTAMPTZ,
    amount_net NUMERIC(14,2) NOT NULL,
    amount_tax NUMERIC(14,2) NOT NULL,
    amount_gross NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    metadata JSON NOT NULL DEFAULT '{}'::json,
    CONSTRAINT invoices_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT invoices_order_fk FOREIGN KEY (order_id) REFERENCES app_core.customer_orders(order_id) ON DELETE CASCADE,
    CONSTRAINT invoices_unique_number UNIQUE (tenant_id, invoice_number),
    CONSTRAINT invoices_status_chk CHECK (invoice_status IN ('open', 'partially_paid', 'paid', 'void', 'written_off')),
    CONSTRAINT invoices_amount_chk CHECK (amount_net >= 0 AND amount_tax >= 0 AND amount_gross >= 0)
);

CREATE TABLE app_core.payments (
    payment_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL,
    payment_reference VARCHAR(80) NOT NULL,
    provider_name VARCHAR(60) NOT NULL,
    payment_method VARCHAR(40) NOT NULL,
    payment_status VARCHAR(20) NOT NULL DEFAULT 'pending',
    amount_paid NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    received_at TIMESTAMPTZ,
    settled_at TIMESTAMPTZ,
    metadata JSON NOT NULL DEFAULT '{}'::json,
    CONSTRAINT payments_invoice_fk FOREIGN KEY (invoice_id) REFERENCES app_core.invoices(invoice_id) ON DELETE CASCADE,
    CONSTRAINT payments_unique_reference UNIQUE (payment_reference),
    CONSTRAINT payments_method_chk CHECK (payment_method IN ('card', 'bank_transfer', 'paypal', 'cash', 'credit_note')),
    CONSTRAINT payments_status_chk CHECK (payment_status IN ('pending', 'authorized', 'captured', 'failed', 'refunded', 'cancelled')),
    CONSTRAINT payments_amount_chk CHECK (amount_paid > 0),
    CONSTRAINT payments_settle_window_chk CHECK (settled_at IS NULL OR received_at IS NULL OR settled_at >= received_at)
);

CREATE TABLE app_core.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL,
    actor_user_id BIGINT,
    project_id BIGINT,
    event_category VARCHAR(50) NOT NULL,
    event_action VARCHAR(80) NOT NULL,
    target_entity VARCHAR(80) NOT NULL,
    target_id VARCHAR(120) NOT NULL,
    request_id VARCHAR(120),
    correlation_id VARCHAR(120),
    source_ip INET,
    user_agent TEXT,
    event_payload JSON NOT NULL DEFAULT '{}'::json,
    occurred_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT audit_events_tenant_fk FOREIGN KEY (tenant_id) REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    CONSTRAINT audit_events_actor_fk FOREIGN KEY (actor_user_id) REFERENCES app_core.app_users(user_id),
    CONSTRAINT audit_events_project_fk FOREIGN KEY (project_id) REFERENCES app_core.projects(project_id),
    CONSTRAINT audit_events_category_chk CHECK (char_length(event_category) >= 2),
    CONSTRAINT audit_events_action_chk CHECK (char_length(event_action) >= 2)
);

CREATE UNIQUE INDEX ux_app_users_email_lower ON app_core.app_users (lower(email));
CREATE INDEX ix_tenant_memberships_tenant_role ON app_core.tenant_memberships (tenant_id, membership_role);
CREATE INDEX ix_projects_tenant_state ON app_core.projects (tenant_id, lifecycle_state);
CREATE INDEX ix_project_memberships_user ON app_core.project_memberships (user_id);
CREATE INDEX ix_environments_project_type ON app_core.environments (project_id, environment_type);
CREATE INDEX ix_service_accounts_project_status ON app_core.service_accounts (project_id, status);
CREATE INDEX ix_api_tokens_service_status ON app_core.api_tokens (service_account_id, token_status);
CREATE INDEX ix_products_tenant_active ON app_core.products (tenant_id, is_active);
CREATE INDEX ix_warehouses_tenant_active ON app_core.warehouses (tenant_id, is_active);
CREATE INDEX ix_stock_movements_product_time ON app_core.stock_movements (product_id, occurred_at DESC);
CREATE INDEX ix_customer_orders_tenant_status ON app_core.customer_orders (tenant_id, order_status);
CREATE INDEX ix_customer_orders_ordered_at ON app_core.customer_orders (ordered_at DESC);
CREATE INDEX ix_order_lines_order ON app_core.order_lines (order_id);
CREATE INDEX ix_invoices_order_status ON app_core.invoices (order_id, invoice_status);
CREATE INDEX ix_payments_invoice_status ON app_core.payments (invoice_id, payment_status);
CREATE INDEX ix_audit_events_tenant_time ON app_core.audit_events (tenant_id, occurred_at DESC);
CREATE INDEX ix_audit_events_target ON app_core.audit_events (target_entity, target_id);

REVOKE ALL ON SCHEMA app_core FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_core FROM PUBLIC;
REVOKE ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_core FROM PUBLIC;

GRANT USAGE ON SCHEMA app_core TO app_user_admin;
GRANT USAGE ON SCHEMA app_core TO app_user_writer;
GRANT USAGE ON SCHEMA app_core TO app_user_reader;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_core TO app_user_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_core TO app_user_writer;
GRANT SELECT ON ALL TABLES IN SCHEMA app_core TO app_user_reader;

GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_core TO app_user_admin;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_core TO app_user_writer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_user_reader;