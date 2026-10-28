DROP SCHEMA IF EXISTS enterprise_app CASCADE;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_readonly
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
NOINHERIT;

CREATE ROLE app_writer
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
NOINHERIT;

CREATE ROLE app_admin
LOGIN
PASSWORD 'iAmAHighlySecure!Password!1'
NOSUPERUSER
NOCREATEDB
NOCREATEROLE
INHERIT;

CREATE SCHEMA enterprise_app;

CREATE TABLE enterprise_app.tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(40) NOT NULL UNIQUE,
    tenant_name VARCHAR(200) NOT NULL,
    legal_name VARCHAR(300) NOT NULL,
    tax_identifier VARCHAR(80) NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'active',
    billing_email VARCHAR(320) NOT NULL,
    support_email VARCHAR(320),
    phone_number VARCHAR(40),
    country_code CHAR(2) NOT NULL,
    timezone_name VARCHAR(100) NOT NULL DEFAULT 'UTC',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CHECK (status IN ('active', 'suspended', 'pending', 'archived'))
);

CREATE TABLE enterprise_app.offices (
    office_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_app.tenants(tenant_id) ON DELETE CASCADE,
    office_code VARCHAR(40) NOT NULL,
    office_name VARCHAR(200) NOT NULL,
    address_line_1 VARCHAR(250) NOT NULL,
    address_line_2 VARCHAR(250),
    city VARCHAR(150) NOT NULL,
    state_region VARCHAR(150),
    postal_code VARCHAR(20) NOT NULL,
    country_code CHAR(2) NOT NULL,
    is_headquarters BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, office_code)
);

CREATE TABLE enterprise_app.app_users (
    app_user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_app.tenants(tenant_id) ON DELETE CASCADE,
    office_id BIGINT REFERENCES enterprise_app.offices(office_id) ON DELETE RESTRICT,
    external_user_ref VARCHAR(120),
    username VARCHAR(120) NOT NULL,
    email VARCHAR(320) NOT NULL,
    password_hash VARCHAR(500) NOT NULL,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    locale_code VARCHAR(20) NOT NULL DEFAULT 'en_US',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    must_change_password BOOLEAN NOT NULL DEFAULT TRUE,
    failed_login_count INTEGER NOT NULL DEFAULT 0,
    last_login_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, username),
    UNIQUE (tenant_id, email)
);

CREATE TABLE enterprise_app.roles_catalog (
    role_id BIGSERIAL PRIMARY KEY,
    role_key VARCHAR(80) NOT NULL UNIQUE,
    role_name VARCHAR(150) NOT NULL,
    role_description TEXT NOT NULL,
    is_system_role BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE enterprise_app.user_role_assignments (
    user_role_assignment_id BIGSERIAL PRIMARY KEY,
    app_user_id BIGINT NOT NULL REFERENCES enterprise_app.app_users(app_user_id) ON DELETE CASCADE,
    role_id BIGINT NOT NULL REFERENCES enterprise_app.roles_catalog(role_id) ON DELETE RESTRICT,
    granted_by_user_id BIGINT REFERENCES enterprise_app.app_users(app_user_id) ON DELETE RESTRICT,
    granted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    UNIQUE (app_user_id, role_id)
);

CREATE TABLE enterprise_app.customers (
    customer_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_app.tenants(tenant_id) ON DELETE CASCADE,
    customer_code VARCHAR(60) NOT NULL,
    company_name VARCHAR(250) NOT NULL,
    primary_contact_name VARCHAR(220),
    primary_contact_email VARCHAR(320),
    primary_contact_phone VARCHAR(40),
    segment VARCHAR(50) NOT NULL DEFAULT 'standard',
    risk_grade VARCHAR(20) NOT NULL DEFAULT 'low',
    credit_limit NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    preferred_currency CHAR(3) NOT NULL DEFAULT 'USD',
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, customer_code),
    CHECK (segment IN ('standard', 'enterprise', 'public', 'startup', 'nonprofit')),
    CHECK (risk_grade IN ('low', 'medium', 'high', 'restricted'))
);
commit;
CREATE TABLE enterprise_app.products (
    product_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_app.tenants(tenant_id) ON DELETE CASCADE,
    product_code VARCHAR(60) NOT NULL,
    product_name VARCHAR(250) NOT NULL,
    product_description TEXT,
    category_name VARCHAR(120) NOT NULL,
    unit_of_measure VARCHAR(30) NOT NULL DEFAULT 'unit',
    base_price NUMERIC(18,4) NOT NULL,
    tax_rate_percent NUMERIC(6,3) NOT NULL DEFAULT 0.000,
    is_discontinued BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, product_code)
);

CREATE TABLE enterprise_app.projects (
    project_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_app.tenants(tenant_id) ON DELETE CASCADE,
    project_code VARCHAR(60) NOT NULL,
    project_name VARCHAR(250) NOT NULL,
    project_description TEXT NOT NULL,
    customer_id BIGINT REFERENCES enterprise_app.customers(customer_id) ON DELETE RESTRICT,
    owner_user_id BIGINT REFERENCES enterprise_app.app_users(app_user_id) ON DELETE RESTRICT,
    start_date DATE,
    target_end_date DATE,
    budget_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    status VARCHAR(40) NOT NULL DEFAULT 'planned',
    priority VARCHAR(20) NOT NULL DEFAULT 'normal',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, project_code),
    CHECK (status IN ('planned', 'active', 'on_hold', 'completed', 'cancelled')),
    CHECK (priority IN ('low', 'normal', 'high', 'critical'))
);

CREATE TABLE enterprise_app.project_memberships (
    project_membership_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES enterprise_app.projects(project_id) ON DELETE CASCADE,
    app_user_id BIGINT NOT NULL REFERENCES enterprise_app.app_users(app_user_id) ON DELETE CASCADE,
    membership_role VARCHAR(60) NOT NULL,
    allocation_percent NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    released_at TIMESTAMP,
    UNIQUE (project_id, app_user_id),
    CHECK (membership_role IN ('owner', 'manager', 'contributor', 'reviewer', 'observer'))
);

CREATE TABLE enterprise_app.sales_orders (
    sales_order_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_app.tenants(tenant_id) ON DELETE CASCADE,
    customer_id BIGINT NOT NULL REFERENCES enterprise_app.customers(customer_id) ON DELETE RESTRICT,
    order_number VARCHAR(80) NOT NULL,
    order_date DATE NOT NULL DEFAULT CURRENT_DATE,
    promised_date DATE,
    status VARCHAR(40) NOT NULL DEFAULT 'draft',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    discount_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    shipping_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    notes TEXT,
    created_by_user_id BIGINT REFERENCES enterprise_app.app_users(app_user_id) ON DELETE RESTRICT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, order_number),
    CHECK (status IN ('draft', 'submitted', 'confirmed', 'partially_fulfilled', 'fulfilled', 'cancelled'))
);

CREATE TABLE enterprise_app.sales_order_items (
    sales_order_item_id BIGSERIAL PRIMARY KEY,
    sales_order_id BIGINT NOT NULL REFERENCES enterprise_app.sales_orders(sales_order_id) ON DELETE CASCADE,
    line_number INTEGER NOT NULL,
    product_id BIGINT NOT NULL REFERENCES enterprise_app.products(product_id) ON DELETE RESTRICT,
    quantity NUMERIC(18,4) NOT NULL,
    unit_price NUMERIC(18,4) NOT NULL,
    discount_percent NUMERIC(7,4) NOT NULL DEFAULT 0.0000,
    tax_percent NUMERIC(7,4) NOT NULL DEFAULT 0.0000,
    line_subtotal NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    item_description TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (sales_order_id, line_number)
);
commit;
CREATE TABLE enterprise_app.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_app.tenants(tenant_id) ON DELETE CASCADE,
    sales_order_id BIGINT REFERENCES enterprise_app.sales_orders(sales_order_id) ON DELETE RESTRICT,
    customer_id BIGINT NOT NULL REFERENCES enterprise_app.customers(customer_id) ON DELETE RESTRICT,
    invoice_number VARCHAR(80) NOT NULL,
    invoice_date DATE NOT NULL DEFAULT CURRENT_DATE,
    due_date DATE NOT NULL,
    status VARCHAR(40) NOT NULL DEFAULT 'draft',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    tax_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    total_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    balance_due_amount NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    created_by_user_id BIGINT REFERENCES enterprise_app.app_users(app_user_id) ON DELETE RESTRICT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, invoice_number),
    CHECK (status IN ('draft', 'issued', 'partially_paid', 'paid', 'void', 'overdue'))
);

CREATE TABLE enterprise_app.invoice_line_items (
    invoice_line_item_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES enterprise_app.invoices(invoice_id) ON DELETE CASCADE,
    line_number INTEGER NOT NULL,
    description TEXT NOT NULL,
    quantity NUMERIC(18,4) NOT NULL,
    unit_price NUMERIC(18,4) NOT NULL,
    tax_percent NUMERIC(7,4) NOT NULL DEFAULT 0.0000,
    line_subtotal NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    line_total NUMERIC(18,2) NOT NULL DEFAULT 0.00,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (invoice_id, line_number)
);

CREATE TABLE enterprise_app.payments (
    payment_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_app.tenants(tenant_id) ON DELETE CASCADE,
    invoice_id BIGINT NOT NULL REFERENCES enterprise_app.invoices(invoice_id) ON DELETE RESTRICT,
    payment_reference VARCHAR(120) NOT NULL,
    payment_method VARCHAR(40) NOT NULL,
    payment_channel VARCHAR(60) NOT NULL DEFAULT 'manual',
    payment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    amount NUMERIC(18,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    status VARCHAR(30) NOT NULL DEFAULT 'captured',
    external_transaction_ref VARCHAR(160),
    notes TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, payment_reference),
    CHECK (payment_method IN ('bank_transfer', 'card', 'cash', 'check', 'wallet', 'other')),
    CHECK (status IN ('captured', 'pending', 'failed', 'refunded', 'reversed'))
);

CREATE TABLE enterprise_app.task_queue (
    task_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT REFERENCES enterprise_app.tenants(tenant_id) ON DELETE CASCADE,
    task_type VARCHAR(120) NOT NULL,
    task_payload TEXT NOT NULL,
    deduplication_key VARCHAR(180),
    priority INTEGER NOT NULL DEFAULT 100,
    status VARCHAR(40) NOT NULL DEFAULT 'queued',
    attempt_count INTEGER NOT NULL DEFAULT 0,
    max_attempts INTEGER NOT NULL DEFAULT 5,
    available_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    started_at TIMESTAMP,
    finished_at TIMESTAMP,
    last_error_message TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (task_type, deduplication_key),
    CHECK (status IN ('queued', 'running', 'completed', 'failed', 'dead_letter'))
);

CREATE TABLE enterprise_app.audit_log (
    audit_log_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT REFERENCES enterprise_app.tenants(tenant_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES enterprise_app.app_users(app_user_id) ON DELETE RESTRICT,
    event_type VARCHAR(120) NOT NULL,
    entity_type VARCHAR(120) NOT NULL,
    entity_id VARCHAR(120) NOT NULL,
    event_summary TEXT NOT NULL,
    before_state TEXT,
    after_state TEXT,
    correlation_id VARCHAR(120),
    ip_address_text VARCHAR(80),
    user_agent TEXT,
    occurred_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);
commit;
CREATE TABLE enterprise_app.system_settings (
    setting_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT REFERENCES enterprise_app.tenants(tenant_id) ON DELETE CASCADE,
    setting_group VARCHAR(80) NOT NULL,
    setting_key VARCHAR(120) NOT NULL,
    setting_value TEXT NOT NULL,
    value_type VARCHAR(30) NOT NULL DEFAULT 'text',
    is_sensitive BOOLEAN NOT NULL DEFAULT FALSE,
    description TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, setting_group, setting_key),
    CHECK (value_type IN ('text', 'integer', 'numeric', 'boolean', 'date', 'timestamp'))
);

CREATE INDEX idx_offices_tenant_id ON enterprise_app.offices (tenant_id);
CREATE INDEX idx_app_users_tenant_id ON enterprise_app.app_users (tenant_id);
CREATE INDEX idx_app_users_email ON enterprise_app.app_users (email);
CREATE INDEX idx_user_role_assignments_user_id ON enterprise_app.user_role_assignments (app_user_id);
CREATE INDEX idx_customers_tenant_id ON enterprise_app.customers (tenant_id);
CREATE INDEX idx_products_tenant_id ON enterprise_app.products (tenant_id);
CREATE INDEX idx_projects_tenant_id ON enterprise_app.projects (tenant_id);
CREATE INDEX idx_project_memberships_project_id ON enterprise_app.project_memberships (project_id);
CREATE INDEX idx_sales_orders_tenant_id ON enterprise_app.sales_orders (tenant_id);
CREATE INDEX idx_sales_order_items_order_id ON enterprise_app.sales_order_items (sales_order_id);
CREATE INDEX idx_invoices_tenant_id ON enterprise_app.invoices (tenant_id);
CREATE INDEX idx_invoice_line_items_invoice_id ON enterprise_app.invoice_line_items (invoice_id);
CREATE INDEX idx_payments_invoice_id ON enterprise_app.payments (invoice_id);
CREATE INDEX idx_task_queue_status_available_at ON enterprise_app.task_queue (status, available_at);
CREATE INDEX idx_audit_log_tenant_occurred_at ON enterprise_app.audit_log (tenant_id, occurred_at);
CREATE INDEX idx_system_settings_tenant_group_key ON enterprise_app.system_settings (tenant_id, setting_group, setting_key);

INSERT INTO enterprise_app.roles_catalog (
    role_key,
    role_name,
    role_description,
    is_system_role
) VALUES
(
    'tenant_admin',
    'Tenant Administrator',
    'Full tenant-level administrative role with permission to create and deactivate users, assign all application roles, update financial settings, configure project defaults, and approve actions that would otherwise require elevated authorization according to internal policy.',
    TRUE
),
(
    'finance_manager',
    'Finance Manager',
    'Role with authority to issue invoices, register or reverse payments, update taxation values, approve credit limit changes, and finalize period-end summaries where dual-control rules are met and audit notes are supplied for every critical transition.',
    TRUE
),
(
    'project_manager',
    'Project Manager',
    'Role responsible for creating and updating projects, assigning participants, changing project status transitions, validating budget allocations, escalating high-priority risks, and closing deliveries with complete retrospective commentary and owner acknowledgements.',
    TRUE
),
(
    'support_agent',
    'Support Agent',
    'Role designed for customer support personnel with permissions to review customer account metadata, append service notes, view non-sensitive operational logs, and submit remediation tasks while being denied access to billing credentials and security-sensitive settings.',
    TRUE
);

INSERT INTO enterprise_app.tenants (
    tenant_code,
    tenant_name,
    legal_name,
    tax_identifier,
    status,
    billing_email,
    support_email,
    phone_number,
    country_code,
    timezone_name
) VALUES
(
    'ACME-PRIMARY',
    'Acme Primary Operations',
    'Acme Primary Operations Incorporated',
    'TAX-ACME-2026-PRIMARY',
    'active',
    'billing@acme-primary.example.com',
    'support@acme-primary.example.com',
    '+1-202-555-0184',
    'US',
    'UTC'
);
commit;
INSERT INTO enterprise_app.system_settings (
    tenant_id,
    setting_group,
    setting_key,
    setting_value,
    value_type,
    is_sensitive,
    description
)
SELECT
    t.tenant_id,
    'notifications',
    'invoice_email_template',
    'Dear customer,' || E'\n' ||
    'This is a system-generated reminder regarding invoice {{invoice_number}} for total amount {{total_amount}} due on {{due_date}}.' || E'\n' ||
    'If payment has already been submitted through your preferred channel, please disregard this message.' || E'\n' ||
    'For clarification, contact our billing desk and reference correlation id {{correlation_id}} to accelerate processing.' || E'\n' ||
    'Thank you for your continued collaboration.',
    'text',
    FALSE,
    'Default invoice reminder template intentionally verbose to ensure all required legal and support references are preserved in every outbound communication.'
FROM enterprise_app.tenants t
WHERE t.tenant_code = 'ACME-PRIMARY';

INSERT INTO enterprise_app.system_settings (
    tenant_id,
    setting_group,
    setting_key,
    setting_value,
    value_type,
    is_sensitive,
    description
)
SELECT
    t.tenant_id,
    'security',
    'password_policy_expression',
    'min_length=14;require_upper=true;require_lower=true;require_digit=true;require_symbol=true;history_count=12;max_age_days=90;lockout_threshold=6;lockout_duration_minutes=45;session_idle_timeout_minutes=30;require_mfa_for_admin=true',
    'text',
    TRUE,
    'Composite password and session security policy expression represented as a semicolon-delimited definition string for deterministic parser behavior.'
FROM enterprise_app.tenants t
WHERE t.tenant_code = 'ACME-PRIMARY';

REVOKE ALL ON SCHEMA enterprise_app FROM PUBLIC;
GRANT USAGE ON SCHEMA enterprise_app TO app_readonly;
GRANT USAGE ON SCHEMA enterprise_app TO app_writer;
GRANT USAGE, CREATE ON SCHEMA enterprise_app TO app_admin;

REVOKE ALL ON ALL TABLES IN SCHEMA enterprise_app FROM PUBLIC;
GRANT SELECT ON ALL TABLES IN SCHEMA enterprise_app TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA enterprise_app TO app_writer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA enterprise_app TO app_admin;

REVOKE ALL ON ALL SEQUENCES IN SCHEMA enterprise_app FROM PUBLIC;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA enterprise_app TO app_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise_app TO app_writer;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA enterprise_app TO app_admin;