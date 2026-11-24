DROP SCHEMA IF EXISTS app CASCADE;
DROP ROLE IF EXISTS svc_ingest_user;
DROP ROLE IF EXISTS svc_api_user;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS app_role_admin;
DROP ROLE IF EXISTS app_role_readwrite;
DROP ROLE IF EXISTS app_role_readonly;

CREATE SCHEMA app;

CREATE TABLE app.tenant (
    id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(50) NOT NULL UNIQUE,
    legal_name VARCHAR(255) NOT NULL,
    display_name VARCHAR(255) NOT NULL,
    billing_email VARCHAR(255) NOT NULL,
    primary_phone VARCHAR(40),
    country_code CHAR(2) NOT NULL,
    default_currency CHAR(3) NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    metadata_json JSON NOT NULL DEFAULT '{}'::JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT tenant_status_chk CHECK (status IN ('active', 'trial', 'suspended', 'terminated'))
);

CREATE TABLE app.app_user (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenant(id) ON DELETE CASCADE,
    external_ref VARCHAR(120),
    username VARCHAR(80) NOT NULL,
    email VARCHAR(255) NOT NULL,
    password_hash TEXT NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    last_login_at TIMESTAMPTZ,
    failed_login_attempts INTEGER NOT NULL DEFAULT 0,
    mfa_enabled BOOLEAN NOT NULL DEFAULT FALSE,
    settings_json JSON NOT NULL DEFAULT '{}'::JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT app_user_status_chk CHECK (status IN ('active', 'invited', 'suspended', 'disabled')),
    CONSTRAINT app_user_failed_login_attempts_chk CHECK (failed_login_attempts >= 0),
    CONSTRAINT app_user_tenant_username_uq UNIQUE (tenant_id, username),
    CONSTRAINT app_user_tenant_email_uq UNIQUE (tenant_id, email)
);

CREATE TABLE app.user_profile (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL UNIQUE REFERENCES app.app_user(id) ON DELETE CASCADE,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    locale_code VARCHAR(10) NOT NULL DEFAULT 'en-US',
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    birth_date DATE,
    profile_photo_url TEXT,
    preferences_json JSON NOT NULL DEFAULT '{}'::JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE app.security_role (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenant(id) ON DELETE CASCADE,
    role_code VARCHAR(80) NOT NULL,
    role_name VARCHAR(120) NOT NULL,
    is_system_role BOOLEAN NOT NULL DEFAULT FALSE,
    description TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT security_role_tenant_role_code_uq UNIQUE (tenant_id, role_code)
);

CREATE TABLE app.security_permission (
    id BIGSERIAL PRIMARY KEY,
    permission_code VARCHAR(120) NOT NULL UNIQUE,
    module_name VARCHAR(80) NOT NULL,
    description TEXT NOT NULL,
    risk_level SMALLINT NOT NULL DEFAULT 1,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT security_permission_risk_level_chk CHECK (risk_level BETWEEN 1 AND 5)
);

CREATE TABLE app.user_security_role (
    id BIGSERIAL PRIMARY KEY,
    user_id BIGINT NOT NULL REFERENCES app.app_user(id) ON DELETE CASCADE,
    role_id BIGINT NOT NULL REFERENCES app.security_role(id) ON DELETE CASCADE,
    granted_by_user_id BIGINT REFERENCES app.app_user(id) ON DELETE RESTRICT,
    granted_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    expires_at TIMESTAMPTZ,
    assignment_reason TEXT,
    CONSTRAINT user_security_role_user_role_uq UNIQUE (user_id, role_id)
);

CREATE TABLE app.role_security_permission (
    id BIGSERIAL PRIMARY KEY,
    role_id BIGINT NOT NULL REFERENCES app.security_role(id) ON DELETE CASCADE,
    permission_id BIGINT NOT NULL REFERENCES app.security_permission(id) ON DELETE CASCADE,
    granted_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    granted_by_user_id BIGINT REFERENCES app.app_user(id) ON DELETE RESTRICT,
    CONSTRAINT role_security_permission_role_permission_uq UNIQUE (role_id, permission_id)
);

CREATE TABLE app.product_category (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenant(id) ON DELETE CASCADE,
    category_code VARCHAR(60) NOT NULL,
    category_name VARCHAR(160) NOT NULL,
    parent_category_id BIGINT REFERENCES app.product_category(id) ON DELETE RESTRICT,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    sort_order INTEGER NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT product_category_tenant_code_uq UNIQUE (tenant_id, category_code)
);

CREATE TABLE app.product (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenant(id) ON DELETE CASCADE,
    category_id BIGINT REFERENCES app.product_category(id) ON DELETE RESTRICT,
    sku VARCHAR(80) NOT NULL,
    product_name VARCHAR(255) NOT NULL,
    product_description TEXT,
    barcode VARCHAR(80),
    unit_of_measure VARCHAR(20) NOT NULL DEFAULT 'unit',
    unit_price NUMERIC(14, 2) NOT NULL DEFAULT 0,
    cost_price NUMERIC(14, 2) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(6, 3) NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    attributes_json JSON NOT NULL DEFAULT '{}'::JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT product_tenant_sku_uq UNIQUE (tenant_id, sku),
    CONSTRAINT product_unit_price_chk CHECK (unit_price >= 0),
    CONSTRAINT product_cost_price_chk CHECK (cost_price >= 0),
    CONSTRAINT product_tax_rate_chk CHECK (tax_rate >= 0 AND tax_rate <= 100)
);

CREATE TABLE app.warehouse (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenant(id) ON DELETE CASCADE,
    warehouse_code VARCHAR(40) NOT NULL,
    warehouse_name VARCHAR(180) NOT NULL,
    address_line_1 VARCHAR(255),
    address_line_2 VARCHAR(255),
    city VARCHAR(120),
    state_region VARCHAR(120),
    postal_code VARCHAR(30),
    country_code CHAR(2) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT warehouse_tenant_code_uq UNIQUE (tenant_id, warehouse_code)
);

CREATE TABLE app.inventory_balance (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenant(id) ON DELETE CASCADE,
    warehouse_id BIGINT NOT NULL REFERENCES app.warehouse(id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES app.product(id) ON DELETE CASCADE,
    quantity_on_hand NUMERIC(18, 4) NOT NULL DEFAULT 0,
    quantity_reserved NUMERIC(18, 4) NOT NULL DEFAULT 0,
    reorder_point NUMERIC(18, 4) NOT NULL DEFAULT 0,
    last_counted_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT inventory_balance_tenant_wh_product_uq UNIQUE (tenant_id, warehouse_id, product_id),
    CONSTRAINT inventory_balance_quantity_on_hand_chk CHECK (quantity_on_hand >= 0),
    CONSTRAINT inventory_balance_quantity_reserved_chk CHECK (quantity_reserved >= 0),
    CONSTRAINT inventory_balance_reorder_point_chk CHECK (reorder_point >= 0)
);

CREATE TABLE app.inventory_movement (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenant(id) ON DELETE CASCADE,
    inventory_balance_id BIGINT NOT NULL REFERENCES app.inventory_balance(id) ON DELETE CASCADE,
    movement_type VARCHAR(20) NOT NULL,
    source_document_type VARCHAR(30),
    source_document_id BIGINT,
    quantity_delta NUMERIC(18, 4) NOT NULL,
    unit_cost NUMERIC(14, 4) NOT NULL DEFAULT 0,
    movement_reason TEXT,
    moved_by_user_id BIGINT REFERENCES app.app_user(id) ON DELETE RESTRICT,
    moved_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT inventory_movement_type_chk CHECK (movement_type IN ('inbound', 'outbound', 'adjustment', 'transfer_in', 'transfer_out'))
);

CREATE TABLE app.customer (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenant(id) ON DELETE CASCADE,
    customer_code VARCHAR(60) NOT NULL,
    customer_name VARCHAR(255) NOT NULL,
    customer_email VARCHAR(255),
    customer_phone VARCHAR(60),
    tax_identifier VARCHAR(80),
    credit_limit NUMERIC(14, 2) NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    profile_json JSON NOT NULL DEFAULT '{}'::JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT customer_tenant_code_uq UNIQUE (tenant_id, customer_code),
    CONSTRAINT customer_credit_limit_chk CHECK (credit_limit >= 0),
    CONSTRAINT customer_status_chk CHECK (status IN ('active', 'on_hold', 'inactive'))
);

CREATE TABLE app.customer_address (
    id BIGSERIAL PRIMARY KEY,
    customer_id BIGINT NOT NULL REFERENCES app.customer(id) ON DELETE CASCADE,
    address_type VARCHAR(20) NOT NULL,
    recipient_name VARCHAR(255),
    address_line_1 VARCHAR(255) NOT NULL,
    address_line_2 VARCHAR(255),
    city VARCHAR(120) NOT NULL,
    state_region VARCHAR(120),
    postal_code VARCHAR(30),
    country_code CHAR(2) NOT NULL,
    is_default BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT customer_address_type_chk CHECK (address_type IN ('billing', 'shipping', 'other'))
);

CREATE TABLE app.sales_order (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenant(id) ON DELETE CASCADE,
    order_number VARCHAR(60) NOT NULL,
    customer_id BIGINT NOT NULL REFERENCES app.customer(id) ON DELETE RESTRICT,
    warehouse_id BIGINT NOT NULL REFERENCES app.warehouse(id) ON DELETE RESTRICT,
    created_by_user_id BIGINT NOT NULL REFERENCES app.app_user(id) ON DELETE RESTRICT,
    order_status VARCHAR(20) NOT NULL DEFAULT 'draft',
    order_date TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    requested_ship_date TIMESTAMPTZ,
    currency_code CHAR(3) NOT NULL,
    subtotal_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    notes TEXT,
    metadata_json JSON NOT NULL DEFAULT '{}'::JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT sales_order_tenant_order_number_uq UNIQUE (tenant_id, order_number),
    CONSTRAINT sales_order_status_chk CHECK (order_status IN ('draft', 'confirmed', 'partially_fulfilled', 'fulfilled', 'cancelled')),
    CONSTRAINT sales_order_subtotal_amount_chk CHECK (subtotal_amount >= 0),
    CONSTRAINT sales_order_tax_amount_chk CHECK (tax_amount >= 0),
    CONSTRAINT sales_order_discount_amount_chk CHECK (discount_amount >= 0),
    CONSTRAINT sales_order_total_amount_chk CHECK (total_amount >= 0)
);

CREATE TABLE app.sales_order_item (
    id BIGSERIAL PRIMARY KEY,
    sales_order_id BIGINT NOT NULL REFERENCES app.sales_order(id) ON DELETE CASCADE,
    product_id BIGINT NOT NULL REFERENCES app.product(id) ON DELETE RESTRICT,
    line_number INTEGER NOT NULL,
    quantity NUMERIC(18, 4) NOT NULL,
    unit_price NUMERIC(14, 2) NOT NULL,
    discount_rate NUMERIC(6, 3) NOT NULL DEFAULT 0,
    tax_rate NUMERIC(6, 3) NOT NULL DEFAULT 0,
    line_subtotal NUMERIC(14, 2) NOT NULL,
    line_tax NUMERIC(14, 2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT sales_order_item_order_line_uq UNIQUE (sales_order_id, line_number),
    CONSTRAINT sales_order_item_quantity_chk CHECK (quantity > 0),
    CONSTRAINT sales_order_item_unit_price_chk CHECK (unit_price >= 0),
    CONSTRAINT sales_order_item_discount_rate_chk CHECK (discount_rate >= 0 AND discount_rate <= 100),
    CONSTRAINT sales_order_item_tax_rate_chk CHECK (tax_rate >= 0 AND tax_rate <= 100)
);

CREATE TABLE app.invoice (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenant(id) ON DELETE CASCADE,
    sales_order_id BIGINT NOT NULL UNIQUE REFERENCES app.sales_order(id) ON DELETE RESTRICT,
    invoice_number VARCHAR(60) NOT NULL,
    invoice_status VARCHAR(20) NOT NULL DEFAULT 'open',
    issue_date TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    due_date TIMESTAMPTZ,
    currency_code CHAR(3) NOT NULL,
    subtotal_amount NUMERIC(14, 2) NOT NULL,
    tax_amount NUMERIC(14, 2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14, 2) NOT NULL,
    balance_due NUMERIC(14, 2) NOT NULL,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT invoice_tenant_invoice_number_uq UNIQUE (tenant_id, invoice_number),
    CONSTRAINT invoice_status_chk CHECK (invoice_status IN ('open', 'partially_paid', 'paid', 'void')),
    CONSTRAINT invoice_balance_due_chk CHECK (balance_due >= 0)
);

CREATE TABLE app.payment (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenant(id) ON DELETE CASCADE,
    invoice_id BIGINT NOT NULL REFERENCES app.invoice(id) ON DELETE RESTRICT,
    payment_reference VARCHAR(80),
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(20) NOT NULL DEFAULT 'captured',
    amount NUMERIC(14, 2) NOT NULL,
    currency_code CHAR(3) NOT NULL,
    paid_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    received_by_user_id BIGINT REFERENCES app.app_user(id) ON DELETE RESTRICT,
    processor_payload JSON NOT NULL DEFAULT '{}'::JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT payment_method_chk CHECK (payment_method IN ('card', 'bank_transfer', 'cash', 'wallet', 'credit_note')),
    CONSTRAINT payment_status_chk CHECK (payment_status IN ('captured', 'pending', 'failed', 'refunded')),
    CONSTRAINT payment_amount_chk CHECK (amount > 0)
);

CREATE TABLE app.audit_log (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenant(id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES app.app_user(id) ON DELETE RESTRICT,
    event_category VARCHAR(40) NOT NULL,
    event_action VARCHAR(120) NOT NULL,
    entity_name VARCHAR(120) NOT NULL,
    entity_id BIGINT,
    event_result VARCHAR(20) NOT NULL,
    correlation_id VARCHAR(120),
    ip_address INET,
    user_agent TEXT,
    payload_before JSON,
    payload_after JSON,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT audit_log_event_result_chk CHECK (event_result IN ('success', 'failure', 'warning', 'info'))
);

CREATE TABLE app.integration_job (
    id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app.tenant(id) ON DELETE CASCADE,
    job_code VARCHAR(80) NOT NULL,
    job_name VARCHAR(180) NOT NULL,
    source_system VARCHAR(120) NOT NULL,
    schedule_cron VARCHAR(120),
    is_enabled BOOLEAN NOT NULL DEFAULT TRUE,
    max_retries INTEGER NOT NULL DEFAULT 3,
    timeout_seconds INTEGER NOT NULL DEFAULT 1800,
    config_json JSON NOT NULL DEFAULT '{}'::JSON,
    created_by_user_id BIGINT REFERENCES app.app_user(id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT integration_job_tenant_job_code_uq UNIQUE (tenant_id, job_code),
    CONSTRAINT integration_job_max_retries_chk CHECK (max_retries >= 0),
    CONSTRAINT integration_job_timeout_seconds_chk CHECK (timeout_seconds > 0)
);

CREATE TABLE app.integration_job_run (
    id BIGSERIAL PRIMARY KEY,
    integration_job_id BIGINT NOT NULL REFERENCES app.integration_job(id) ON DELETE CASCADE,
    run_status VARCHAR(20) NOT NULL DEFAULT 'queued',
    started_at TIMESTAMPTZ,
    finished_at TIMESTAMPTZ,
    duration_ms BIGINT,
    records_read BIGINT NOT NULL DEFAULT 0,
    records_written BIGINT NOT NULL DEFAULT 0,
    error_message TEXT,
    execution_log JSON NOT NULL DEFAULT '{}'::JSON,
    started_by_user_id BIGINT REFERENCES app.app_user(id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    CONSTRAINT integration_job_run_status_chk CHECK (run_status IN ('queued', 'running', 'succeeded', 'failed', 'cancelled')),
    CONSTRAINT integration_job_run_records_read_chk CHECK (records_read >= 0),
    CONSTRAINT integration_job_run_records_written_chk CHECK (records_written >= 0)
);

CREATE INDEX idx_app_user_tenant_id ON app.app_user (tenant_id);
CREATE INDEX idx_user_security_role_user_id ON app.user_security_role (user_id);
CREATE INDEX idx_user_security_role_role_id ON app.user_security_role (role_id);
CREATE INDEX idx_role_security_permission_role_id ON app.role_security_permission (role_id);
CREATE INDEX idx_role_security_permission_permission_id ON app.role_security_permission (permission_id);
CREATE INDEX idx_product_tenant_category ON app.product (tenant_id, category_id);
CREATE INDEX idx_inventory_balance_tenant_product ON app.inventory_balance (tenant_id, product_id);
CREATE INDEX idx_inventory_movement_balance_id ON app.inventory_movement (inventory_balance_id);
CREATE INDEX idx_sales_order_tenant_customer ON app.sales_order (tenant_id, customer_id);
CREATE INDEX idx_sales_order_item_order_id ON app.sales_order_item (sales_order_id);
CREATE INDEX idx_payment_invoice_id ON app.payment (invoice_id);
CREATE INDEX idx_audit_log_tenant_created_at ON app.audit_log (tenant_id, created_at);
CREATE INDEX idx_integration_job_run_job_status ON app.integration_job_run (integration_job_id, run_status);

INSERT INTO app.tenant (tenant_code, legal_name, display_name, billing_email, primary_phone, country_code, default_currency, status, metadata_json)
VALUES
    ('TENANT_ALPHA', 'Alpha Commerce Holdings LLC', 'Alpha Commerce', 'billing@alpha.example', '+1-212-555-0100', 'US', 'USD', 'active', '{"industry":"retail","region":"north_america","tier":"enterprise"}'::JSON),
    ('TENANT_BETA', 'Beta Distribution Group Ltd', 'Beta Distribution', 'accounts@beta.example', '+44-20-7946-0958', 'GB', 'GBP', 'trial', '{"industry":"wholesale","region":"emea","tier":"growth"}'::JSON);

INSERT INTO app.security_permission (permission_code, module_name, description, risk_level)
VALUES
    ('catalog.read', 'catalog', 'Allows reading complete product catalog, category hierarchy, pricing snapshots, and availability metadata.', 1),
    ('catalog.write', 'catalog', 'Allows creating and modifying product records, category assignments, unit pricing, and inventory related catalog attributes.', 3),
    ('order.read', 'sales', 'Allows reading sales orders, associated customer details, invoice status summaries, and fulfillment timestamps.', 1),
    ('order.write', 'sales', 'Allows creating, editing, confirming, and cancelling sales orders before settlement and invoicing.', 4),
    ('invoice.read', 'billing', 'Allows viewing invoices, due dates, balances, and payment allocation outcomes.', 1),
    ('invoice.write', 'billing', 'Allows issuing invoices, updating due dates, and marking billing exceptions.', 4),
    ('payment.capture', 'billing', 'Allows recording and reconciling incoming payments from external processors and manual channels.', 5),
    ('security.manage_roles', 'security', 'Allows assigning and revoking application roles for tenant users with traceable grant reasons.', 5),
    ('integration.execute', 'integration', 'Allows manually triggering and monitoring integration jobs and inspecting execution logs.', 3);

INSERT INTO app.app_user (tenant_id, external_ref, username, email, password_hash, status, mfa_enabled, settings_json)
SELECT
    t.id,
    'bootstrap-admin-' || LOWER(t.tenant_code),
    'admin_' || LOWER(t.tenant_code),
    'admin+' || LOWER(t.tenant_code) || '@example.internal',
    'pbkdf2$sha256$600000$example$hash',
    CASE WHEN t.status = 'active' THEN 'active' ELSE 'invited' END,
    TRUE,
    json_build_object(
        'theme', 'dark',
        'dashboard', json_build_object('default_period', '30d', 'show_inventory_alerts', TRUE, 'show_revenue_summary', TRUE),
        'notifications', json_build_object('email', TRUE, 'sms', FALSE, 'weekly_digest', TRUE),
        'flags', json_build_array('bootstrap_account', 'requires_password_rotation')
    )
FROM app.tenant t;

INSERT INTO app.security_role (tenant_id, role_code, role_name, is_system_role, description)
SELECT
    t.id,
    r.role_code,
    r.role_name,
    TRUE,
    r.description
FROM app.tenant t
CROSS JOIN (
    VALUES
        ('TENANT_ADMIN', 'Tenant Administrator', 'Full administrative access across catalog, sales, billing, security assignments, and integration controls.'),
        ('SALES_MANAGER', 'Sales Manager', 'Operational sales access for order lifecycle management and invoice visibility.'),
        ('INVENTORY_CLERK', 'Inventory Clerk', 'Inventory and catalog maintenance access with limited billing permissions.'),
        ('FINANCE_ANALYST', 'Finance Analyst', 'Read-heavy billing and payment visibility for reconciliation and reporting.')
) AS r(role_code, role_name, description);

INSERT INTO app.role_security_permission (role_id, permission_id, granted_by_user_id)
SELECT
    sr.id,
    sp.id,
    au.id
FROM app.security_role sr
JOIN app.app_user au ON au.tenant_id = sr.tenant_id
JOIN app.security_permission sp ON (
    (sr.role_code = 'TENANT_ADMIN')
    OR (sr.role_code = 'SALES_MANAGER' AND sp.permission_code IN ('catalog.read', 'order.read', 'order.write', 'invoice.read', 'invoice.write'))
    OR (sr.role_code = 'INVENTORY_CLERK' AND sp.permission_code IN ('catalog.read', 'catalog.write', 'order.read'))
    OR (sr.role_code = 'FINANCE_ANALYST' AND sp.permission_code IN ('invoice.read', 'payment.capture', 'order.read'))
)
WHERE au.username = 'admin_' || LOWER((SELECT tenant_code FROM app.tenant t WHERE t.id = sr.tenant_id));

INSERT INTO app.user_security_role (user_id, role_id, granted_by_user_id, assignment_reason)
SELECT
    au.id,
    sr.id,
    au.id,
    'Bootstrap assignment executed during baseline migration to guarantee privileged tenant administration account availability.'
FROM app.app_user au
JOIN app.security_role sr ON sr.tenant_id = au.tenant_id AND sr.role_code = 'TENANT_ADMIN';

CREATE ROLE app_role_readonly NOLOGIN;
CREATE ROLE app_role_readwrite NOLOGIN;
CREATE ROLE app_role_admin NOLOGIN;

CREATE ROLE svc_ingest_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE svc_api_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_role_readonly TO app_role_readwrite;
GRANT app_role_readwrite TO app_role_admin;

GRANT app_role_admin TO svc_ingest_user;
GRANT app_role_readwrite TO svc_api_user;
GRANT app_role_readonly TO analyst_user;

REVOKE ALL ON SCHEMA app FROM PUBLIC;
GRANT USAGE ON SCHEMA app TO app_role_readonly;
GRANT USAGE ON SCHEMA app TO app_role_readwrite;
GRANT USAGE ON SCHEMA app TO app_role_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA app TO app_role_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app TO app_role_readonly;

GRANT INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app TO app_role_readwrite;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app TO app_role_readwrite;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app TO app_role_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app TO app_role_admin;

REVOKE SELECT ON TABLE app.payment FROM app_role_readonly;
GRANT SELECT (id, tenant_id, invoice_id, payment_method, payment_status, amount, currency_code, paid_at, created_at) ON app.payment TO app_role_readonly;