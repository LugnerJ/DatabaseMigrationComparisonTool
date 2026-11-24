DROP TABLE IF EXISTS dashboard_widgets;
DROP TABLE IF EXISTS reporting_templates;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS payment_transactions;
DROP TABLE IF EXISTS user_subscriptions;
DROP TABLE IF EXISTS billing_accounts;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS subscription_plans;
DROP TABLE IF EXISTS system_metrics;
DROP TABLE IF EXISTS tenant_profiles;

DROP USER IF EXISTS billing_admin;
DROP USER IF EXISTS report_viewer;
DROP USER IF EXISTS metrics_collector;

CREATE USER billing_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER metrics_collector WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE tenant_profiles (
    tenant_id UUID PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    domain VARCHAR(255) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    settings JSONB,
    CONSTRAINT check_domain_format CHECK (domain IS NULL OR (domain LIKE '%.com' OR domain LIKE '%.org' OR domain LIKE '%.net' OR domain LIKE '%.io'))
);

CREATE TABLE app_users (
    user_id UUID PRIMARY KEY,
    tenant_id UUID REFERENCES tenant_profiles(tenant_id),
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role VARCHAR(50) CHECK (role IN ('Owner', 'Admin', 'BillingAdmin', 'Member', 'Guest')),
    failed_login_attempts INTEGER DEFAULT 0 CHECK (failed_login_attempts >= 0),
    last_login_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_email_structure CHECK (email LIKE '%@%.%')
);

CREATE TABLE subscription_plans (
    plan_id UUID PRIMARY KEY,
    plan_name VARCHAR(100) UNIQUE NOT NULL,
    price_monthly NUMERIC(12, 4) NOT NULL CHECK (price_monthly >= 0),
    price_yearly NUMERIC(12, 4) NOT NULL CHECK (price_yearly >= 0),
    max_users INTEGER NOT NULL CHECK (max_users > 0),
    features JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_pricing_ratio CHECK (price_yearly >= (price_monthly * 10.0) AND price_yearly <= (price_monthly * 12.0))
);

CREATE TABLE billing_accounts (
    billing_account_id UUID PRIMARY KEY,
    tenant_id UUID REFERENCES tenant_profiles(tenant_id),
    tax_identifier VARCHAR(100),
    billing_email VARCHAR(255) NOT NULL,
    currency CHAR(3) DEFAULT 'USD',
    account_balance NUMERIC(12, 4) DEFAULT 0.0000,
    payment_method_token VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_subscriptions (
    subscription_id UUID PRIMARY KEY,
    tenant_id UUID REFERENCES tenant_profiles(tenant_id),
    plan_id UUID REFERENCES subscription_plans(plan_id),
    status VARCHAR(50) CHECK (status IN ('active', 'past_due', 'canceled', 'trialing')),
    current_period_start TIMESTAMP NOT NULL,
    current_period_end TIMESTAMP NOT NULL,
    cancel_at_period_end BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_dates CHECK (current_period_end > current_period_start)
);

CREATE TABLE payment_transactions (
    transaction_id UUID PRIMARY KEY,
    billing_account_id UUID REFERENCES billing_accounts(billing_account_id),
    amount NUMERIC(12, 4) NOT NULL CHECK (amount <> 0),
    currency CHAR(3) NOT NULL,
    status VARCHAR(50) CHECK (status IN ('success', 'failed', 'pending', 'refunded')),
    gateway_reference VARCHAR(255),
    error_message TEXT,
    transaction_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    tenant_id UUID REFERENCES tenant_profiles(tenant_id),
    user_id UUID REFERENCES app_users(user_id),
    action VARCHAR(100) NOT NULL,
    entity_type VARCHAR(100) NOT NULL,
    entity_id VARCHAR(255),
    old_values JSONB,
    new_values JSONB,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_metrics (
    metric_id BIGSERIAL PRIMARY KEY,
    node_name VARCHAR(100) NOT NULL,
    cpu_utilization NUMERIC(5,2) CHECK (cpu_utilization >= 0 AND cpu_utilization <= 100),
    memory_utilization NUMERIC(5,2) CHECK (memory_utilization >= 0 AND memory_utilization <= 100),
    disk_io_read_bytes BIGINT CHECK (disk_io_read_bytes >= 0),
    disk_io_write_bytes BIGINT CHECK (disk_io_write_bytes >= 0),
    active_connections INTEGER CHECK (active_connections >= 0),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_resource_limits CHECK ((cpu_utilization + memory_utilization) <= 200.00)
);

CREATE TABLE reporting_templates (
    template_id UUID PRIMARY KEY,
    template_name VARCHAR(255) NOT NULL,
    query_definition TEXT NOT NULL,
    parameters JSONB,
    created_by UUID REFERENCES app_users(user_id),
    is_shared BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE dashboard_widgets (
    widget_id UUID PRIMARY KEY,
    dashboard_name VARCHAR(100) NOT NULL,
    template_id UUID REFERENCES reporting_templates(template_id),
    position_x INTEGER CHECK (position_x >= 0),
    position_y INTEGER CHECK (position_y >= 0),
    width INTEGER CHECK (width > 0),
    height INTEGER CHECK (height > 0),
    widget_config JSONB,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT check_widget_area CHECK ((width * height) <= 144)
);

ALTER TABLE tenant_profiles ADD COLUMN internal_notes TEXT;
ALTER TABLE app_users ADD COLUMN force_password_reset BOOLEAN DEFAULT FALSE;

GRANT SELECT, INSERT, UPDATE ON TABLE payment_transactions TO billing_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE billing_accounts TO billing_admin;
GRANT SELECT ON TABLE tenant_profiles TO billing_admin;
GRANT SELECT ON TABLE subscription_plans TO billing_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE user_subscriptions TO billing_admin;

GRANT SELECT ON TABLE reporting_templates TO report_viewer;
GRANT SELECT ON TABLE dashboard_widgets TO report_viewer;
GRANT SELECT ON TABLE tenant_profiles TO report_viewer;
GRANT SELECT ON TABLE system_metrics TO report_viewer;

GRANT SELECT, INSERT ON TABLE system_metrics TO metrics_collector;
GRANT USAGE, SELECT ON SEQUENCE system_metrics_metric_id_seq TO metrics_collector;

INSERT INTO tenant_profiles (tenant_id, company_name, domain, is_active, settings, internal_notes)
VALUES 
(
    'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d'::uuid, 
    'Acme Corporation', 
    'acme.com', 
    TRUE, 
    '{"tier": "enterprise", "allowed_regions": ["us-east-1", "eu-west-1"]}'::jsonb,
    CONCAT('Tenant initiated at ', CURRENT_TIMESTAMP::text, ' with enterprise tier.')
),
(
    'b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e'::uuid, 
    'Initech Global', 
    'initech.org', 
    TRUE, 
    '{"tier": "professional", "allowed_regions": ["us-west-2"]}'::jsonb,
    COALESCE(NULLIF('Initech setup notes', ''), 'No initial setup notes provided')
);

INSERT INTO app_users (user_id, tenant_id, email, password_hash, first_name, last_name, role, failed_login_attempts, force_password_reset)
VALUES
(
    'c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f'::uuid,
    'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d'::uuid,
    'admin@acme.com',
    MD5('supersecretpassword123'),
    'John',
    'Doe',
    'Owner',
    0,
    FALSE
),
(
    'd4e5f6a7-b8c9-0d1e-2f3a-4b5c6d7e8f9a'::uuid,
    'b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e'::uuid,
    'peter.gibbons@initech.org',
    MD5('pcloadletter'),
    'Peter',
    'Gibbons',
    'Admin',
    (CASE WHEN RANDOM() > 0.5 THEN 1 ELSE 0 END),
    TRUE
);

INSERT INTO subscription_plans (plan_id, plan_name, price_monthly, price_yearly, max_users, features)
VALUES
(
    'e5f6a7b8-c9d0-1e2f-3a4b-5c6d7e8f9a0b'::uuid,
    'Professional Plan',
    49.0000,
    490.0000,
    50,
    '{"sso": true, "api_access": true, "max_storage_gb": 100}'::jsonb
),
(
    'f6a7b8c9-d0e1-2f3a-4b5c-6d7e8f9a0b1c'::uuid,
    'Enterprise Tier',
    199.0000,
    1990.0000,
    1000,
    '{"sso": true, "api_access": true, "max_storage_gb": 10000, "dedicated_support": true}'::jsonb
);

INSERT INTO billing_accounts (billing_account_id, tenant_id, tax_identifier, billing_email, currency, account_balance, payment_method_token)
VALUES
(
    '7a8b9c0d-1e2f-3a4b-5c6d-7e8f9a0b1c2d'::uuid,
    'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d'::uuid,
    'US-998877665',
    'billing-dept@acme.com',
    'USD',
    -150.5000,
    'tok_123abc456def'
),
(
    '8b9c0d1e-2f3a-4b5c-6d7e-8f9a0b1c2d3e'::uuid,
    'b2c3d4e5-f6a7-8b9c-0d1e-2f3a4b5c6d7e'::uuid,
    'EU-112233445',
    'finance@initech.org',
    'EUR',
    0.0000,
    'tok_789ghi012jkl'
);

INSERT INTO user_subscriptions (subscription_id, tenant_id, plan_id, status, current_period_start, current_period_end, cancel_at_period_end)
VALUES
(
    '9c0d1e2f-3a4b-5c6d-7e8f-9a0b1c2d3e4f'::uuid,
    'a1b2c3d4-e5f6-7a8b-9c0d-1e2f3a4b5c6d'::uuid,
    'f6a7b8c9-d0e1-2f3a-4b5c-6d7e8f9a0b1c'::uuid,
    'active',
    CURRENT_TIMESTAMP - INTERVAL '15 days',
    CURRENT_TIMESTAMP + INTERVAL '15 days',
    FALSE
);

INSERT INTO payment_transactions (transaction_id, billing_account_id, amount, currency, status, gateway_reference, error_message)
VALUES
(
    '0d1e2f3a-4b5c-6d7e-8f9a-0b1c2d3e4f5a'::uuid,
    '7a8b9c0d-1e2f-3a4b-5c6d-7e8f9a0b1c2d'::uuid,
    1990.0000,
    'USD',
    'success',
    'ch_1Hq2E3r4t5y6u7i8',
    NULL
);

INSERT INTO system_metrics (node_name, cpu_utilization, memory_utilization, disk_io_read_bytes, disk_io_write_bytes, active_connections)
VALUES
('node-us-east-01', 12.45, 45.60, 1048576, 524288, 145),
('node-us-east-02', 24.80, 52.10, 4194304, 2097152, 280),
('node-eu-west-01', 8.10, 31.25, 512000, 256000, 42);

INSERT INTO reporting_templates (template_id, template_name, query_definition, parameters, created_by, is_shared)
VALUES
(
    '1e2f3a4b-5c6d-7e8f-9a0b-1c2d3e4f5a6b'::uuid,
    'Monthly Revenue Analysis',
    'SELECT EXTRACT(MONTH FROM transaction_date) AS month, SUM(amount) AS total FROM payment_transactions WHERE status = ''success'' GROUP BY month ORDER BY month ASC',
    '{"currency": "USD"}'::jsonb,
    'c3d4e5f6-a7b8-9c0d-1e2f-3a4b5c6d7e8f'::uuid,
    TRUE
);

INSERT INTO dashboard_widgets (widget_id, dashboard_name, template_id, position_x, position_y, width, height, widget_config)
VALUES
(
    '2f3a4b5c-6d7e-8f9a-0b1c-2d3e4f5a6b7c'::uuid,
    'Executive Overview',
    '1e2f3a4b-5c6d-7e8f-9a0b-1c2d3e4f5a6b'::uuid,
    0,
    0,
    6,
    4,
    '{"chart_type": "bar_chart", "refresh_interval_seconds": 3600}'::jsonb
);