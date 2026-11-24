DROP SCHEMA IF EXISTS enterprise_app CASCADE;
DROP SCHEMA IF EXISTS app_core CASCADE;

DROP ROLE IF EXISTS svc_readonly;
DROP ROLE IF EXISTS svc_writer;
DROP ROLE IF EXISTS svc_admin;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_writer;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_readonly NOLOGIN;
CREATE ROLE app_writer NOLOGIN;
CREATE ROLE app_admin NOLOGIN;

CREATE ROLE svc_readonly LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE svc_writer LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE svc_admin LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_readonly TO svc_readonly;
GRANT app_writer TO svc_writer;
GRANT app_admin TO svc_admin;

CREATE SCHEMA app_core;

REVOKE ALL ON SCHEMA app_core FROM PUBLIC;
GRANT USAGE ON SCHEMA app_core TO app_readonly;
GRANT USAGE ON SCHEMA app_core TO app_writer;
GRANT USAGE, CREATE ON SCHEMA app_core TO app_admin;

CREATE TABLE app_core.tenants
(
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(40) NOT NULL UNIQUE,
    display_name VARCHAR(200) NOT NULL,
    legal_name VARCHAR(300),
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE app_core.offices
(
    office_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    office_code VARCHAR(40) NOT NULL,
    office_name VARCHAR(200) NOT NULL,
    country_code CHAR(2) NOT NULL,
    city_name VARCHAR(120) NOT NULL,
    timezone_name VARCHAR(80) NOT NULL,
    is_headquarters BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, office_code)
);

CREATE TABLE app_core.app_users
(
    app_user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    office_id BIGINT REFERENCES app_core.offices(office_id) ON DELETE RESTRICT,
    email VARCHAR(320) NOT NULL,
    normalized_email VARCHAR(320) NOT NULL,
    full_name VARCHAR(200) NOT NULL,
    password_hash TEXT NOT NULL,
    account_status VARCHAR(20) NOT NULL DEFAULT 'active',
    last_login_at TIMESTAMPTZ,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, normalized_email)
);

CREATE TABLE app_core.roles_catalog
(
    role_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    role_code VARCHAR(60) NOT NULL,
    role_name VARCHAR(160) NOT NULL,
    role_description TEXT,
    is_system_role BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, role_code)
);

CREATE TABLE app_core.user_role_assignments
(
    user_role_assignment_id BIGSERIAL PRIMARY KEY,
    app_user_id BIGINT NOT NULL REFERENCES app_core.app_users(app_user_id) ON DELETE CASCADE,
    role_id BIGINT NOT NULL REFERENCES app_core.roles_catalog(role_id) ON DELETE CASCADE,
    granted_by_user_id BIGINT REFERENCES app_core.app_users(app_user_id) ON DELETE RESTRICT,
    granted_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (app_user_id, role_id)
);

CREATE TABLE app_core.customers
(
    customer_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    customer_code VARCHAR(50) NOT NULL,
    customer_name VARCHAR(240) NOT NULL,
    customer_email VARCHAR(320),
    billing_address TEXT,
    lifecycle_state VARCHAR(30) NOT NULL DEFAULT 'prospect',
    credit_limit NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, customer_code)
);

CREATE TABLE app_core.products
(
    product_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    product_sku VARCHAR(60) NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    unit_price NUMERIC(14,4) NOT NULL,
    tax_rate NUMERIC(8,4) NOT NULL DEFAULT 0,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, product_sku)
);

CREATE TABLE app_core.projects
(
    project_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    office_id BIGINT REFERENCES app_core.offices(office_id) ON DELETE RESTRICT,
    project_code VARCHAR(50) NOT NULL,
    project_name VARCHAR(220) NOT NULL,
    project_state VARCHAR(30) NOT NULL DEFAULT 'planning',
    start_date DATE,
    target_end_date DATE,
    budget_amount NUMERIC(16,2),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, project_code)
);

CREATE TABLE app_core.project_memberships
(
    project_membership_id BIGSERIAL PRIMARY KEY,
    project_id BIGINT NOT NULL REFERENCES app_core.projects(project_id) ON DELETE CASCADE,
    app_user_id BIGINT NOT NULL REFERENCES app_core.app_users(app_user_id) ON DELETE CASCADE,
    assignment_role VARCHAR(40) NOT NULL DEFAULT 'member',
    allocation_percent NUMERIC(5,2) NOT NULL DEFAULT 100.00,
    assigned_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (project_id, app_user_id)
);

CREATE TABLE app_core.sales_orders
(
    sales_order_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    customer_id BIGINT NOT NULL REFERENCES app_core.customers(customer_id) ON DELETE RESTRICT,
    project_id BIGINT REFERENCES app_core.projects(project_id) ON DELETE RESTRICT,
    order_number VARCHAR(80) NOT NULL,
    order_date DATE NOT NULL,
    required_by_date DATE,
    order_status VARCHAR(30) NOT NULL DEFAULT 'draft',
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_by_user_id BIGINT REFERENCES app_core.app_users(app_user_id) ON DELETE RESTRICT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, order_number)
);

CREATE TABLE app_core.sales_order_items
(
    sales_order_item_id BIGSERIAL PRIMARY KEY,
    sales_order_id BIGINT NOT NULL REFERENCES app_core.sales_orders(sales_order_id) ON DELETE CASCADE,
    line_number INTEGER NOT NULL,
    product_id BIGINT NOT NULL REFERENCES app_core.products(product_id) ON DELETE RESTRICT,
    quantity NUMERIC(12,3) NOT NULL,
    unit_price NUMERIC(14,4) NOT NULL,
    discount_percent NUMERIC(7,4) NOT NULL DEFAULT 0,
    line_subtotal NUMERIC(14,2) NOT NULL,
    line_tax NUMERIC(14,2) NOT NULL,
    line_total NUMERIC(14,2) NOT NULL,
    UNIQUE (sales_order_id, line_number)
);

CREATE TABLE app_core.invoices
(
    invoice_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    sales_order_id BIGINT REFERENCES app_core.sales_orders(sales_order_id) ON DELETE RESTRICT,
    customer_id BIGINT NOT NULL REFERENCES app_core.customers(customer_id) ON DELETE RESTRICT,
    invoice_number VARCHAR(80) NOT NULL,
    invoice_date DATE NOT NULL,
    due_date DATE NOT NULL,
    invoice_status VARCHAR(30) NOT NULL DEFAULT 'open',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, invoice_number)
);

CREATE TABLE app_core.invoice_line_items
(
    invoice_line_item_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES app_core.invoices(invoice_id) ON DELETE CASCADE,
    line_number INTEGER NOT NULL,
    description TEXT NOT NULL,
    quantity NUMERIC(12,3) NOT NULL,
    unit_price NUMERIC(14,4) NOT NULL,
    line_subtotal NUMERIC(14,2) NOT NULL,
    line_tax NUMERIC(14,2) NOT NULL,
    line_total NUMERIC(14,2) NOT NULL,
    UNIQUE (invoice_id, line_number)
);

CREATE TABLE app_core.payments
(
    payment_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    invoice_id BIGINT NOT NULL REFERENCES app_core.invoices(invoice_id) ON DELETE RESTRICT,
    payment_reference VARCHAR(120) NOT NULL,
    payment_method VARCHAR(40) NOT NULL,
    payment_date DATE NOT NULL,
    amount_paid NUMERIC(14,2) NOT NULL,
    receipt_payload TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, payment_reference)
);

CREATE TABLE app_core.task_queue
(
    task_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    queue_name VARCHAR(80) NOT NULL,
    task_type VARCHAR(120) NOT NULL,
    task_payload TEXT NOT NULL,
    task_status VARCHAR(30) NOT NULL DEFAULT 'queued',
    priority INTEGER NOT NULL DEFAULT 100,
    available_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    locked_by VARCHAR(120),
    locked_at TIMESTAMPTZ,
    attempts INTEGER NOT NULL DEFAULT 0,
    max_attempts INTEGER NOT NULL DEFAULT 10,
    last_error TEXT,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE app_core.audit_log
(
    audit_log_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES app_core.app_users(app_user_id) ON DELETE RESTRICT,
    event_category VARCHAR(80) NOT NULL,
    event_name VARCHAR(120) NOT NULL,
    entity_name VARCHAR(120) NOT NULL,
    entity_key VARCHAR(120) NOT NULL,
    event_payload TEXT NOT NULL,
    source_ip VARCHAR(64),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE app_core.system_settings
(
    setting_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT REFERENCES app_core.tenants(tenant_id) ON DELETE CASCADE,
    setting_scope VARCHAR(40) NOT NULL,
    setting_key VARCHAR(120) NOT NULL,
    setting_value TEXT NOT NULL,
    is_encrypted BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    UNIQUE (tenant_id, setting_scope, setting_key)
);

CREATE INDEX idx_offices_tenant_headquarters ON app_core.offices (tenant_id, is_headquarters);
CREATE INDEX idx_app_users_tenant_status ON app_core.app_users (tenant_id, account_status);
CREATE INDEX idx_role_assignments_user_role ON app_core.user_role_assignments (app_user_id, role_id);
CREATE INDEX idx_customers_tenant_state ON app_core.customers (tenant_id, lifecycle_state);
CREATE INDEX idx_products_tenant_active ON app_core.products (tenant_id, is_active);
CREATE INDEX idx_projects_tenant_state ON app_core.projects (tenant_id, project_state);
CREATE INDEX idx_project_memberships_project_role ON app_core.project_memberships (project_id, assignment_role);
CREATE INDEX idx_sales_orders_tenant_status_date ON app_core.sales_orders (tenant_id, order_status, order_date);
CREATE INDEX idx_invoice_status_due ON app_core.invoices (tenant_id, invoice_status, due_date);
CREATE INDEX idx_payments_invoice_date ON app_core.payments (invoice_id, payment_date);
CREATE INDEX idx_task_queue_dispatch ON app_core.task_queue (queue_name, task_status, priority, available_at);
CREATE INDEX idx_audit_log_tenant_created ON app_core.audit_log (tenant_id, created_at);
CREATE INDEX idx_system_settings_lookup ON app_core.system_settings (tenant_id, setting_scope, setting_key);

INSERT INTO app_core.tenants (tenant_code, display_name, legal_name, status)
VALUES
('northwind-labs', 'Northwind Labs', 'Northwind Labs Incorporated', 'active'),
('blue-ocean-systems', 'Blue Ocean Systems', 'Blue Ocean Systems LLC', 'active'),
('legacy-harbor', 'Legacy Harbor', 'Legacy Harbor Group', 'suspended');

INSERT INTO app_core.offices (tenant_id, office_code, office_name, country_code, city_name, timezone_name, is_headquarters)
SELECT
    t.tenant_id,
    CONCAT(UPPER(SUBSTRING(REPLACE(t.tenant_code, '-', ''), 1, 3)), '-HQ'),
    CONCAT(t.display_name, ' Headquarters'),
    'US',
    CASE WHEN t.tenant_code = 'legacy-harbor' THEN 'Chicago' ELSE 'Seattle' END,
    CASE WHEN t.tenant_code = 'legacy-harbor' THEN 'America/Chicago' ELSE 'America/Los_Angeles' END,
    TRUE
FROM app_core.tenants t
UNION ALL
SELECT
    t.tenant_id,
    CONCAT(UPPER(SUBSTRING(REPLACE(t.tenant_code, '-', ''), 1, 3)), '-BR1'),
    CONCAT(t.display_name, ' Branch One'),
    'US',
    'Austin',
    'America/Chicago',
    FALSE
FROM app_core.tenants t;

INSERT INTO app_core.app_users (tenant_id, office_id, email, normalized_email, full_name, password_hash, account_status, last_login_at)
SELECT
    t.tenant_id,
    o.office_id,
    CONCAT('owner@', t.tenant_code, '.example.com'),
    LOWER(CONCAT('owner@', t.tenant_code, '.example.com')),
    CONCAT(INITCAP(REPLACE(t.tenant_code, '-', ' ')), ' Owner'),
    CONCAT('pbkdf2$', MD5(t.tenant_code || ':' || t.display_name || ':' || COALESCE(t.legal_name, ''))),
    CASE WHEN t.status = 'active' THEN 'active' ELSE 'suspended' END,
    NOW() - ((LENGTH(t.tenant_code) * 3)::TEXT || ' hours')::INTERVAL
FROM app_core.tenants t
JOIN app_core.offices o
  ON o.tenant_id = t.tenant_id
 AND o.is_headquarters = TRUE;

INSERT INTO app_core.roles_catalog (tenant_id, role_code, role_name, role_description, is_system_role)
SELECT t.tenant_id, 'owner', 'Tenant Owner', 'Unrestricted administrative control over tenant entities and lifecycle administration', TRUE FROM app_core.tenants t
UNION ALL
SELECT t.tenant_id, 'finance', 'Finance Manager', 'Access to quotations, orders, invoices, payments, and month end reconciliation workflows', TRUE FROM app_core.tenants t
UNION ALL
SELECT t.tenant_id, 'operator', 'Platform Operator', 'Operational access to projects, task queues, and audit inspection capabilities', TRUE FROM app_core.tenants t;

INSERT INTO app_core.user_role_assignments (app_user_id, role_id, granted_by_user_id, granted_at)
SELECT
    u.app_user_id,
    r.role_id,
    u.app_user_id,
    NOW() - INTERVAL '1 hour'
FROM app_core.app_users u
JOIN app_core.roles_catalog r
  ON r.tenant_id = u.tenant_id
 AND r.role_code IN ('owner', 'operator');

INSERT INTO app_core.customers (tenant_id, customer_code, customer_name, customer_email, billing_address, lifecycle_state, credit_limit)
SELECT
    t.tenant_id,
    CONCAT('CUS-', UPPER(SUBSTRING(REPLACE(t.tenant_code, '-', ''), 1, 6))),
    CONCAT(t.display_name, ' Strategic Customer'),
    CONCAT('procurement@', t.tenant_code, '.customer.example.com'),
    CONCAT('100 Enterprise Way, Suite ', LPAD((t.tenant_id * 7)::TEXT, 3, '0'), ', Metropolis, USA'),
    CASE WHEN t.status = 'active' THEN 'active' ELSE 'on_hold' END,
    CASE WHEN t.status = 'active' THEN 50000.00 ELSE 10000.00 END
FROM app_core.tenants t;

INSERT INTO app_core.products (tenant_id, product_sku, product_name, unit_price, tax_rate, is_active)
SELECT t.tenant_id, 'PLATFORM-BASE', 'Enterprise Platform Base Subscription', 199.0000, 0.0800, TRUE FROM app_core.tenants t
UNION ALL
SELECT t.tenant_id, 'ANALYTICS-PLUS', 'Advanced Analytics and Forecasting Add-on', 89.5000, 0.0800, TRUE FROM app_core.tenants t
UNION ALL
SELECT t.tenant_id, 'SUPPORT-PREM', 'Premium 24x7 Operational Support', 59.9900, 0.0800, TRUE FROM app_core.tenants t;

INSERT INTO app_core.projects (tenant_id, office_id, project_code, project_name, project_state, start_date, target_end_date, budget_amount)
SELECT
    t.tenant_id,
    o.office_id,
    CONCAT(UPPER(SUBSTRING(REPLACE(t.tenant_code, '-', ''), 1, 5)), '-CORE'),
    CONCAT(t.display_name, ' Core Modernization Program'),
    CASE WHEN t.status = 'active' THEN 'active' ELSE 'maintenance' END,
    CURRENT_DATE - INTERVAL '30 days',
    CURRENT_DATE + INTERVAL '180 days',
    250000.00
FROM app_core.tenants t
JOIN app_core.offices o
  ON o.tenant_id = t.tenant_id
 AND o.is_headquarters = TRUE;

INSERT INTO app_core.project_memberships (project_id, app_user_id, assignment_role, allocation_percent, assigned_at)
SELECT
    p.project_id,
    u.app_user_id,
    'lead',
    100.00,
    NOW() - INTERVAL '12 hours'
FROM app_core.projects p
JOIN app_core.app_users u
  ON u.tenant_id = p.tenant_id;

INSERT INTO app_core.sales_orders (tenant_id, customer_id, project_id, order_number, order_date, required_by_date, order_status, currency_code, subtotal_amount, tax_amount, total_amount, created_by_user_id)
SELECT
    t.tenant_id,
    c.customer_id,
    p.project_id,
    CONCAT('SO-', TO_CHAR(NOW(), 'YYYYMM'), '-', LPAD(t.tenant_id::TEXT, 5, '0')),
    CURRENT_DATE,
    CURRENT_DATE + INTERVAL '14 days',
    'submitted',
    'USD',
    348.49,
    27.88,
    376.37,
    u.app_user_id
FROM app_core.tenants t
JOIN app_core.customers c ON c.tenant_id = t.tenant_id
JOIN app_core.projects p ON p.tenant_id = t.tenant_id
JOIN app_core.app_users u ON u.tenant_id = t.tenant_id;

INSERT INTO app_core.sales_order_items (sales_order_id, line_number, product_id, quantity, unit_price, discount_percent, line_subtotal, line_tax, line_total)
SELECT
    so.sales_order_id,
    ROW_NUMBER() OVER (PARTITION BY so.sales_order_id ORDER BY pr.product_id),
    pr.product_id,
    CASE WHEN pr.product_sku = 'SUPPORT-PREM' THEN 1.000 ELSE 1.000 END,
    pr.unit_price,
    CASE WHEN pr.product_sku = 'ANALYTICS-PLUS' THEN 10.0000 ELSE 0.0000 END,
    ROUND((pr.unit_price * (1 - CASE WHEN pr.product_sku = 'ANALYTICS-PLUS' THEN 0.10 ELSE 0 END))::NUMERIC, 2),
    ROUND((pr.unit_price * (1 - CASE WHEN pr.product_sku = 'ANALYTICS-PLUS' THEN 0.10 ELSE 0 END) * pr.tax_rate)::NUMERIC, 2),
    ROUND((pr.unit_price * (1 - CASE WHEN pr.product_sku = 'ANALYTICS-PLUS' THEN 0.10 ELSE 0 END) * (1 + pr.tax_rate))::NUMERIC, 2)
FROM app_core.sales_orders so
JOIN app_core.products pr
  ON pr.tenant_id = so.tenant_id
 AND pr.product_sku IN ('PLATFORM-BASE', 'ANALYTICS-PLUS', 'SUPPORT-PREM');

INSERT INTO app_core.invoices (tenant_id, sales_order_id, customer_id, invoice_number, invoice_date, due_date, invoice_status, subtotal_amount, tax_amount, total_amount)
SELECT
    so.tenant_id,
    so.sales_order_id,
    so.customer_id,
    CONCAT('INV-', TO_CHAR(NOW(), 'YYYYMMDD'), '-', LPAD(so.sales_order_id::TEXT, 6, '0')),
    CURRENT_DATE,
    CURRENT_DATE + INTERVAL '21 days',
    'open',
    so.subtotal_amount,
    so.tax_amount,
    so.total_amount
FROM app_core.sales_orders so;

INSERT INTO app_core.invoice_line_items (invoice_id, line_number, description, quantity, unit_price, line_subtotal, line_tax, line_total)
SELECT
    i.invoice_id,
    soi.line_number,
    CONCAT(
        'Billed item derived from order line ',
        soi.line_number::TEXT,
        ' for tenant ',
        t.tenant_code,
        ', computed with long form financial expression and persisted for downstream accounting exports'
    ),
    soi.quantity,
    soi.unit_price,
    soi.line_subtotal,
    soi.line_tax,
    soi.line_total
FROM app_core.invoices i
JOIN app_core.sales_orders so ON so.sales_order_id = i.sales_order_id
JOIN app_core.sales_order_items soi ON soi.sales_order_id = so.sales_order_id
JOIN app_core.tenants t ON t.tenant_id = i.tenant_id;

INSERT INTO app_core.payments (tenant_id, invoice_id, payment_reference, payment_method, payment_date, amount_paid, receipt_payload)
SELECT
    i.tenant_id,
    i.invoice_id,
    CONCAT('PAY-', TO_CHAR(NOW(), 'YYYYMMDD'), '-', LPAD(i.invoice_id::TEXT, 7, '0')),
    'bank_transfer',
    CURRENT_DATE + INTERVAL '5 days',
    ROUND((i.total_amount * 0.50)::NUMERIC, 2),
    CONCAT(
        '{"processor":"offline-clearing","note":"partial settlement for invoice ',
        i.invoice_number,
        ' with deterministic synthetic payload generated during migration seeding"}'
    )
FROM app_core.invoices i;

INSERT INTO app_core.task_queue (tenant_id, queue_name, task_type, task_payload, task_status, priority, available_at, attempts, max_attempts)
SELECT
    t.tenant_id,
    'billing-events',
    'send-invoice-notification',
    CONCAT(
        '{"tenant":"', t.tenant_code,
        '","operation":"notify_invoice","channel":"email","template":"invoice_opened","trace":"',
        MD5(t.tenant_code || ':' || NOW()::TEXT),
        '"}'
    ),
    'queued',
    50,
    NOW() + INTERVAL '10 minutes',
    0,
    8
FROM app_core.tenants t;

INSERT INTO app_core.audit_log (tenant_id, actor_user_id, event_category, event_name, entity_name, entity_key, event_payload, source_ip)
SELECT
    t.tenant_id,
    u.app_user_id,
    'bootstrap',
    'migration_seed_completed',
    'tenant',
    t.tenant_id::TEXT,
    CONCAT(
        'Migration bootstrap completed for tenant ',
        t.tenant_code,
        ' with seeded users, roles, customers, products, projects, orders, invoices, payments, queue records, and settings at ',
        TO_CHAR(NOW(), 'YYYY-MM-DD"T"HH24:MI:SSOF')
    ),
    '10.20.30.40'
FROM app_core.tenants t
JOIN app_core.app_users u ON u.tenant_id = t.tenant_id;

INSERT INTO app_core.system_settings (tenant_id, setting_scope, setting_key, setting_value, is_encrypted)
SELECT t.tenant_id, 'billing', 'default_currency', 'USD', FALSE FROM app_core.tenants t
UNION ALL
SELECT t.tenant_id, 'security', 'password_policy', 'min_length=14;require_upper=true;require_digit=true;rotation_days=120', FALSE FROM app_core.tenants t
UNION ALL
SELECT t.tenant_id, 'notifications', 'invoice_email_sender', CONCAT('no-reply@', t.tenant_code, '.example.com'), FALSE FROM app_core.tenants t;

REVOKE ALL ON ALL TABLES IN SCHEMA app_core FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA app_core FROM PUBLIC;

GRANT SELECT ON ALL TABLES IN SCHEMA app_core TO app_readonly;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_core TO app_writer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_core TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_core TO app_readonly;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA app_core TO app_writer;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_core TO app_admin;