DROP ROLE IF EXISTS ep_readonly_user;
DROP ROLE IF EXISTS ep_writer_user;
DROP ROLE IF EXISTS ep_admin_user;
DROP ROLE IF EXISTS ep_app_reader;
DROP ROLE IF EXISTS ep_app_writer;
DROP ROLE IF EXISTS ep_app_admin;

CREATE ROLE ep_app_reader NOLOGIN;
CREATE ROLE ep_app_writer NOLOGIN;
CREATE ROLE ep_app_admin NOLOGIN;

CREATE USER ep_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER ep_writer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER ep_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ep_app_reader TO ep_readonly_user;
GRANT ep_app_writer TO ep_writer_user;
GRANT ep_app_admin TO ep_admin_user;
GRANT ep_app_reader TO ep_app_writer;
GRANT ep_app_writer TO ep_app_admin;

CREATE SCHEMA enterprise_platform;

CREATE TABLE enterprise_platform.tenants (
    tenant_id BIGSERIAL PRIMARY KEY,
    tenant_code VARCHAR(40) NOT NULL UNIQUE,
    legal_name VARCHAR(200) NOT NULL,
    display_name VARCHAR(200) NOT NULL,
    billing_email VARCHAR(320) NOT NULL,
    support_email VARCHAR(320),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE enterprise_platform.users_account (
    user_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_platform.tenants(tenant_id) ON DELETE CASCADE,
    username VARCHAR(80) NOT NULL,
    email VARCHAR(320) NOT NULL,
    password_hash VARCHAR(200) NOT NULL,
    first_name VARCHAR(120) NOT NULL,
    last_name VARCHAR(120) NOT NULL,
    phone VARCHAR(40),
    locale VARCHAR(20) NOT NULL DEFAULT 'en_US',
    timezone_name VARCHAR(80) NOT NULL DEFAULT 'UTC',
    is_enabled BOOLEAN NOT NULL DEFAULT TRUE,
    last_login_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, username),
    UNIQUE (tenant_id, email)
);

CREATE TABLE enterprise_platform.roles_catalog (
    role_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_platform.tenants(tenant_id) ON DELETE CASCADE,
    role_name VARCHAR(80) NOT NULL,
    role_description TEXT,
    is_system_role BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, role_name)
);

CREATE TABLE enterprise_platform.user_role_map (
    user_id BIGINT NOT NULL REFERENCES enterprise_platform.users_account(user_id) ON DELETE CASCADE,
    role_id BIGINT NOT NULL REFERENCES enterprise_platform.roles_catalog(role_id) ON DELETE CASCADE,
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assigned_by_user_id BIGINT REFERENCES enterprise_platform.users_account(user_id) ON DELETE RESTRICT,
    PRIMARY KEY (user_id, role_id)
);

CREATE TABLE enterprise_platform.departments (
    department_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_platform.tenants(tenant_id) ON DELETE CASCADE,
    department_code VARCHAR(30) NOT NULL,
    department_name VARCHAR(180) NOT NULL,
    cost_center VARCHAR(30),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, department_code)
);

CREATE TABLE enterprise_platform.employees (
    employee_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_platform.tenants(tenant_id) ON DELETE CASCADE,
    user_id BIGINT UNIQUE REFERENCES enterprise_platform.users_account(user_id) ON DELETE RESTRICT,
    department_id BIGINT REFERENCES enterprise_platform.departments(department_id) ON DELETE RESTRICT,
    employee_number VARCHAR(40) NOT NULL,
    employment_type VARCHAR(30) NOT NULL DEFAULT 'FULL_TIME',
    title VARCHAR(180) NOT NULL,
    hire_date DATE NOT NULL,
    termination_date DATE,
    default_hourly_rate NUMERIC(12,2) NOT NULL DEFAULT 0,
    manager_employee_id BIGINT,
    is_billable BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, employee_number),
    FOREIGN KEY (manager_employee_id) REFERENCES enterprise_platform.employees(employee_id) ON DELETE RESTRICT
);

CREATE TABLE enterprise_platform.clients (
    client_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_platform.tenants(tenant_id) ON DELETE CASCADE,
    client_code VARCHAR(40) NOT NULL,
    legal_name VARCHAR(220) NOT NULL,
    display_name VARCHAR(220) NOT NULL,
    primary_contact_name VARCHAR(180),
    primary_contact_email VARCHAR(320),
    phone VARCHAR(40),
    billing_address_line1 VARCHAR(200),
    billing_address_line2 VARCHAR(200),
    billing_city VARCHAR(100),
    billing_state VARCHAR(100),
    billing_postal_code VARCHAR(30),
    billing_country VARCHAR(100),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    risk_level VARCHAR(20) NOT NULL DEFAULT 'LOW',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, client_code)
);

CREATE TABLE enterprise_platform.projects (
    project_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_platform.tenants(tenant_id) ON DELETE CASCADE,
    client_id BIGINT NOT NULL REFERENCES enterprise_platform.clients(client_id) ON DELETE RESTRICT,
    project_code VARCHAR(50) NOT NULL,
    project_name VARCHAR(240) NOT NULL,
    project_description TEXT,
    manager_employee_id BIGINT REFERENCES enterprise_platform.employees(employee_id) ON DELETE RESTRICT,
    status VARCHAR(30) NOT NULL DEFAULT 'PLANNED',
    priority VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    billing_model VARCHAR(30) NOT NULL DEFAULT 'TIME_AND_MATERIAL',
    budget_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    planned_start_date DATE,
    planned_end_date DATE,
    actual_start_date DATE,
    actual_end_date DATE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, project_code)
);

CREATE TABLE enterprise_platform.project_members (
    project_id BIGINT NOT NULL REFERENCES enterprise_platform.projects(project_id) ON DELETE CASCADE,
    employee_id BIGINT NOT NULL REFERENCES enterprise_platform.employees(employee_id) ON DELETE CASCADE,
    allocation_percent NUMERIC(5,2) NOT NULL DEFAULT 100,
    role_on_project VARCHAR(80) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    is_primary BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE enterprise_platform.tasks (
    task_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_platform.tenants(tenant_id) ON DELETE CASCADE,
    project_id BIGINT NOT NULL REFERENCES enterprise_platform.projects(project_id) ON DELETE CASCADE,
    task_code VARCHAR(60) NOT NULL,
    parent_task_id BIGINT REFERENCES enterprise_platform.tasks(task_id) ON DELETE CASCADE,
    title VARCHAR(260) NOT NULL,
    description TEXT,
    status VARCHAR(30) NOT NULL DEFAULT 'OPEN',
    priority VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    assigned_employee_id BIGINT REFERENCES enterprise_platform.employees(employee_id) ON DELETE RESTRICT,
    created_by_user_id BIGINT NOT NULL REFERENCES enterprise_platform.users_account(user_id) ON DELETE RESTRICT,
    estimated_hours NUMERIC(10,2) NOT NULL DEFAULT 0,
    logged_hours NUMERIC(10,2) NOT NULL DEFAULT 0,
    due_date DATE,
    started_at TIMESTAMP,
    completed_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (project_id, task_code)
);

CREATE TABLE enterprise_platform.time_entries (
    time_entry_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_platform.tenants(tenant_id) ON DELETE CASCADE,
    task_id BIGINT NOT NULL REFERENCES enterprise_platform.tasks(task_id) ON DELETE CASCADE,
    employee_id BIGINT NOT NULL REFERENCES enterprise_platform.employees(employee_id) ON DELETE RESTRICT,
    work_date DATE NOT NULL,
    start_at TIMESTAMP,
    end_at TIMESTAMP,
    hours_logged NUMERIC(10,2) NOT NULL,
    billable BOOLEAN NOT NULL DEFAULT TRUE,
    hourly_rate_override NUMERIC(12,2),
    notes TEXT,
    approved_by_user_id BIGINT REFERENCES enterprise_platform.users_account(user_id) ON DELETE RESTRICT,
    approved_at TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE enterprise_platform.contracts (
    contract_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_platform.tenants(tenant_id) ON DELETE CASCADE,
    client_id BIGINT NOT NULL REFERENCES enterprise_platform.clients(client_id) ON DELETE RESTRICT,
    project_id BIGINT REFERENCES enterprise_platform.projects(project_id) ON DELETE RESTRICT,
    contract_number VARCHAR(60) NOT NULL,
    contract_type VARCHAR(40) NOT NULL DEFAULT 'MASTER_SERVICE',
    effective_date DATE NOT NULL,
    expiration_date DATE,
    total_value NUMERIC(14,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    signed_by_client VARCHAR(180),
    signed_by_company VARCHAR(180),
    status VARCHAR(30) NOT NULL DEFAULT 'DRAFT',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, contract_number)
);

CREATE TABLE enterprise_platform.invoices (
    invoice_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_platform.tenants(tenant_id) ON DELETE CASCADE,
    contract_id BIGINT REFERENCES enterprise_platform.contracts(contract_id) ON DELETE RESTRICT,
    client_id BIGINT NOT NULL REFERENCES enterprise_platform.clients(client_id) ON DELETE RESTRICT,
    project_id BIGINT REFERENCES enterprise_platform.projects(project_id) ON DELETE RESTRICT,
    invoice_number VARCHAR(60) NOT NULL,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    status VARCHAR(30) NOT NULL DEFAULT 'DRAFT',
    subtotal_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    discount_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    total_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    amount_paid NUMERIC(14,2) NOT NULL DEFAULT 0,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    notes TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, invoice_number)
);

CREATE TABLE enterprise_platform.invoice_items (
    invoice_item_id BIGSERIAL PRIMARY KEY,
    invoice_id BIGINT NOT NULL REFERENCES enterprise_platform.invoices(invoice_id) ON DELETE CASCADE,
    line_number INTEGER NOT NULL,
    item_type VARCHAR(30) NOT NULL DEFAULT 'SERVICE',
    service_date DATE,
    description TEXT NOT NULL,
    quantity NUMERIC(12,2) NOT NULL DEFAULT 1,
    unit_price NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_subtotal NUMERIC(14,2) NOT NULL DEFAULT 0,
    tax_rate_percent NUMERIC(7,4) NOT NULL DEFAULT 0,
    tax_amount NUMERIC(14,2) NOT NULL DEFAULT 0,
    line_total NUMERIC(14,2) NOT NULL DEFAULT 0,
    UNIQUE (invoice_id, line_number)
);

CREATE TABLE enterprise_platform.payments (
    payment_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_platform.tenants(tenant_id) ON DELETE CASCADE,
    invoice_id BIGINT NOT NULL REFERENCES enterprise_platform.invoices(invoice_id) ON DELETE CASCADE,
    payment_reference VARCHAR(80) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    payment_date DATE NOT NULL,
    amount NUMERIC(14,2) NOT NULL,
    currency_code CHAR(3) NOT NULL DEFAULT 'USD',
    exchange_rate NUMERIC(16,6) NOT NULL DEFAULT 1,
    received_by_user_id BIGINT REFERENCES enterprise_platform.users_account(user_id) ON DELETE RESTRICT,
    notes TEXT,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, payment_reference)
);

CREATE TABLE enterprise_platform.audit_events (
    audit_event_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_platform.tenants(tenant_id) ON DELETE CASCADE,
    actor_user_id BIGINT REFERENCES enterprise_platform.users_account(user_id) ON DELETE RESTRICT,
    entity_name VARCHAR(80) NOT NULL,
    entity_id BIGINT,
    action_name VARCHAR(50) NOT NULL,
    action_result VARCHAR(30) NOT NULL DEFAULT 'SUCCESS',
    ip_address_text VARCHAR(64),
    user_agent TEXT,
    context_project_id BIGINT REFERENCES enterprise_platform.projects(project_id) ON DELETE RESTRICT,
    context_task_id BIGINT REFERENCES enterprise_platform.tasks(task_id) ON DELETE RESTRICT,
    event_payload JSON,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE enterprise_platform.feature_flags (
    feature_flag_id BIGSERIAL PRIMARY KEY,
    tenant_id BIGINT NOT NULL REFERENCES enterprise_platform.tenants(tenant_id) ON DELETE CASCADE,
    flag_key VARCHAR(80) NOT NULL,
    flag_value VARCHAR(200) NOT NULL,
    rollout_percentage NUMERIC(5,2) NOT NULL DEFAULT 0,
    starts_at TIMESTAMP,
    ends_at TIMESTAMP,
    is_enabled BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE (tenant_id, flag_key)
);

CREATE INDEX IF NOT EXISTS idx_users_account_tenant_enabled ON enterprise_platform.users_account (tenant_id, is_enabled);
CREATE INDEX IF NOT EXISTS idx_employees_tenant_department ON enterprise_platform.employees (tenant_id, department_id);
CREATE INDEX IF NOT EXISTS idx_projects_tenant_client_status ON enterprise_platform.projects (tenant_id, client_id, status);
CREATE INDEX IF NOT EXISTS idx_tasks_project_status_priority ON enterprise_platform.tasks (project_id, status, priority);
CREATE INDEX IF NOT EXISTS idx_time_entries_task_employee_date ON enterprise_platform.time_entries (task_id, employee_id, work_date);
CREATE INDEX IF NOT EXISTS idx_invoices_client_due_date ON enterprise_platform.invoices (client_id, due_date);
CREATE INDEX IF NOT EXISTS idx_payments_invoice_payment_date ON enterprise_platform.payments (invoice_id, payment_date);
CREATE INDEX IF NOT EXISTS idx_audit_events_tenant_created ON enterprise_platform.audit_events (tenant_id, created_at);
CREATE INDEX IF NOT EXISTS idx_feature_flags_tenant_enabled ON enterprise_platform.feature_flags (tenant_id, is_enabled);

CREATE VIEW enterprise_platform.v_project_delivery_summary AS
SELECT
    p.project_id,
    p.tenant_id,
    p.project_code,
    p.project_name,
    p.status AS project_status,
    p.priority AS project_priority,
    c.client_code,
    c.display_name AS client_display_name,
    COALESCE(SUM(CASE WHEN t.status IN ('DONE', 'CLOSED') THEN 1 ELSE 0 END), 0) AS completed_tasks,
    COALESCE(SUM(CASE WHEN t.status IN ('OPEN', 'IN_PROGRESS', 'BLOCKED') THEN 1 ELSE 0 END), 0) AS active_tasks,
    COALESCE(SUM(CASE WHEN t.due_date IS NOT NULL AND t.due_date < CURRENT_DATE AND t.status NOT IN ('DONE', 'CLOSED') THEN 1 ELSE 0 END), 0) AS overdue_tasks,
    COALESCE(SUM(CASE WHEN te.billable = TRUE THEN te.hours_logged ELSE 0 END), 0) AS billable_hours,
    COALESCE(SUM(CASE WHEN te.billable = FALSE THEN te.hours_logged ELSE 0 END), 0) AS non_billable_hours,
    COALESCE(SUM(CASE
        WHEN te.billable = TRUE AND te.hourly_rate_override IS NOT NULL THEN te.hours_logged * te.hourly_rate_override
        WHEN te.billable = TRUE AND te.hourly_rate_override IS NULL THEN te.hours_logged * COALESCE(e.default_hourly_rate, 0)
        ELSE 0
    END), 0) AS estimated_billable_value,
    COALESCE(MAX(te.work_date), NULL) AS last_work_date
FROM enterprise_platform.projects p
JOIN enterprise_platform.clients c
  ON c.client_id = p.client_id
LEFT JOIN enterprise_platform.tasks t
  ON t.project_id = p.project_id
LEFT JOIN enterprise_platform.time_entries te
  ON te.task_id = t.task_id
LEFT JOIN enterprise_platform.employees e
  ON e.employee_id = te.employee_id
GROUP BY
    p.project_id,
    p.tenant_id,
    p.project_code,
    p.project_name,
    p.status,
    p.priority,
    c.client_code,
    c.display_name;

CREATE VIEW enterprise_platform.v_revenue_collection_summary AS
SELECT
    i.invoice_id,
    i.tenant_id,
    i.invoice_number,
    i.issue_date,
    i.due_date,
    i.status AS invoice_status,
    cl.client_code,
    cl.display_name AS client_display_name,
    i.currency_code,
    i.total_amount,
    i.amount_paid,
    (i.total_amount - i.amount_paid) AS outstanding_amount,
    COALESCE(SUM(p.amount), 0) AS collected_amount_from_payments,
    CASE
        WHEN (i.total_amount - i.amount_paid) <= 0 THEN 'PAID'
        WHEN i.due_date >= CURRENT_DATE THEN 'CURRENT'
        WHEN i.due_date < CURRENT_DATE AND i.due_date >= CURRENT_DATE - INTERVAL '30 days' THEN 'OVERDUE_1_30'
        WHEN i.due_date < CURRENT_DATE - INTERVAL '30 days' AND i.due_date >= CURRENT_DATE - INTERVAL '60 days' THEN 'OVERDUE_31_60'
        WHEN i.due_date < CURRENT_DATE - INTERVAL '60 days' AND i.due_date >= CURRENT_DATE - INTERVAL '90 days' THEN 'OVERDUE_61_90'
        ELSE 'OVERDUE_90_PLUS'
    END AS aging_bucket,
    CASE
        WHEN i.total_amount <= 0 THEN 0
        ELSE ROUND((i.amount_paid / i.total_amount) * 100, 2)
    END AS paid_percent,
    CASE
        WHEN i.total_amount <= 0 THEN 0
        WHEN i.due_date < CURRENT_DATE AND i.amount_paid < i.total_amount THEN ROUND(((i.total_amount - i.amount_paid) / i.total_amount) * 100, 2)
        ELSE 0
    END AS overdue_percent
FROM enterprise_platform.invoices i
JOIN enterprise_platform.clients cl
  ON cl.client_id = i.client_id
LEFT JOIN enterprise_platform.payments p
  ON p.invoice_id = i.invoice_id
GROUP BY
    i.invoice_id,
    i.tenant_id,
    i.invoice_number,
    i.issue_date,
    i.due_date,
    i.status,
    cl.client_code,
    cl.display_name,
    i.currency_code,
    i.total_amount,
    i.amount_paid;

REVOKE ALL ON SCHEMA enterprise_platform FROM PUBLIC;
REVOKE ALL ON ALL TABLES IN SCHEMA enterprise_platform FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA enterprise_platform FROM PUBLIC;

GRANT USAGE ON SCHEMA enterprise_platform TO ep_app_reader;
GRANT USAGE ON SCHEMA enterprise_platform TO ep_app_writer;
GRANT USAGE ON SCHEMA enterprise_platform TO ep_app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA enterprise_platform TO ep_app_reader;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA enterprise_platform TO ep_app_writer;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA enterprise_platform TO ep_app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA enterprise_platform TO ep_app_reader;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA enterprise_platform TO ep_app_writer;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA enterprise_platform TO ep_app_admin;

GRANT CREATE ON SCHEMA enterprise_platform TO ep_app_admin;