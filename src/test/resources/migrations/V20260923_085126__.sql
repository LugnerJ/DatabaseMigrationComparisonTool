DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS time_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS invoices;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS organizations;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS app_reporter;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    organization_id UUID NOT NULL,
    name VARCHAR(255) NOT NULL,
    legal_name VARCHAR(255) NOT NULL,
    tax_identifier VARCHAR(100) NOT NULL,
    billing_street VARCHAR(255) NOT NULL,
    billing_city VARCHAR(100) NOT NULL,
    billing_state VARCHAR(100) NOT NULL,
    billing_postal_code VARCHAR(20) NOT NULL,
    billing_country VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    annual_budget_limit NUMERIC(18, 4) DEFAULT 10000.0000 NOT NULL,
    max_users_allowed INTEGER DEFAULT 10 NOT NULL,
    CONSTRAINT pk_organizations PRIMARY KEY (organization_id),
    CONSTRAINT uq_organizations_tax_id UNIQUE (tax_identifier),
    CONSTRAINT chk_organizations_budget CHECK (annual_budget_limit >= 0.0000),
    CONSTRAINT chk_organizations_max_users CHECK (max_users_allowed > 0)
);

CREATE TABLE users (
    user_id UUID NOT NULL,
    organization_id UUID NOT NULL,
    first_name VARCHAR(150) NOT NULL,
    last_name VARCHAR(150) NOT NULL,
    email_address VARCHAR(255) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    user_role VARCHAR(50) DEFAULT 'MEMBER' NOT NULL,
    hourly_billing_rate NUMERIC(12, 4) DEFAULT 0.0000 NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    failed_login_attempts INTEGER DEFAULT 0 NOT NULL,
    last_login_at TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_users PRIMARY KEY (user_id),
    CONSTRAINT uq_users_email UNIQUE (email_address),
    CONSTRAINT fk_users_organization FOREIGN KEY (organization_id) REFERENCES organizations(organization_id) ON DELETE CASCADE,
    CONSTRAINT chk_users_hourly_rate CHECK (hourly_billing_rate >= 0.0000),
    CONSTRAINT chk_users_failed_attempts CHECK (failed_login_attempts >= 0)
);

CREATE TABLE projects (
    project_id UUID NOT NULL,
    organization_id UUID NOT NULL,
    project_manager_id UUID,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(50) NOT NULL,
    project_description TEXT,
    project_status VARCHAR(50) DEFAULT 'INITIATION' NOT NULL,
    planned_start_date DATE NOT NULL,
    planned_end_date DATE NOT NULL,
    actual_start_date DATE,
    actual_end_date DATE,
    total_estimated_budget NUMERIC(18, 4) DEFAULT 0.0000 NOT NULL,
    currency_code VARCHAR(3) DEFAULT 'USD' NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_projects PRIMARY KEY (project_id),
    CONSTRAINT uq_projects_code UNIQUE (project_code),
    CONSTRAINT fk_projects_organization FOREIGN KEY (organization_id) REFERENCES organizations(organization_id) ON DELETE CASCADE,
    CONSTRAINT fk_projects_manager FOREIGN KEY (project_manager_id) REFERENCES users(user_id),
    CONSTRAINT chk_projects_dates CHECK (planned_end_date >= planned_start_date),
    CONSTRAINT chk_projects_actual_dates CHECK (actual_end_date IS NULL OR actual_start_date IS NULL OR actual_end_date >= actual_start_date),
    CONSTRAINT chk_projects_budget CHECK (total_estimated_budget >= 0.0000)
);

CREATE TABLE tasks (
    task_id UUID NOT NULL,
    project_id UUID NOT NULL,
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    task_priority VARCHAR(30) DEFAULT 'NORMAL' NOT NULL,
    task_status VARCHAR(50) DEFAULT 'TODO' NOT NULL,
    estimated_completion_hours NUMERIC(10, 2) DEFAULT 0.00 NOT NULL,
    due_date DATE,
    created_by_user_id UUID NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_tasks PRIMARY KEY (task_id),
    CONSTRAINT fk_tasks_project FOREIGN KEY (project_id) REFERENCES projects(project_id) ON DELETE CASCADE,
    CONSTRAINT fk_tasks_creator FOREIGN KEY (created_by_user_id) REFERENCES users(user_id),
    CONSTRAINT chk_tasks_hours CHECK (estimated_completion_hours >= 0.00)
);

CREATE TABLE task_assignments (
    task_id UUID NOT NULL,
    assigned_user_id UUID NOT NULL,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    assigned_by_user_id UUID NOT NULL,
    allocation_percentage NUMERIC(5, 2) DEFAULT 100.00 NOT NULL,
    assignment_notes TEXT,
    CONSTRAINT pk_task_assignments PRIMARY KEY (task_id, assigned_user_id),
    CONSTRAINT fk_assignments_task FOREIGN KEY (task_id) REFERENCES tasks(task_id) ON DELETE CASCADE,
    CONSTRAINT fk_assignments_user FOREIGN KEY (assigned_user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    CONSTRAINT fk_assignments_creator FOREIGN KEY (assigned_by_user_id) REFERENCES users(user_id),
    CONSTRAINT chk_assignments_allocation CHECK (allocation_percentage > 0.00 AND allocation_percentage <= 100.00)
);

CREATE TABLE time_logs (
    time_log_id UUID NOT NULL,
    task_id UUID NOT NULL,
    user_id UUID NOT NULL,
    logged_hours NUMERIC(6, 2) NOT NULL,
    activity_date DATE NOT NULL,
    billing_status VARCHAR(30) DEFAULT 'BILLABLE' NOT NULL,
    is_invoice_generated BOOLEAN DEFAULT FALSE NOT NULL,
    activity_description TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_time_logs PRIMARY KEY (time_log_id),
    CONSTRAINT fk_timelogs_task FOREIGN KEY (task_id) REFERENCES tasks(task_id) ON DELETE CASCADE,
    CONSTRAINT fk_timelogs_user FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    CONSTRAINT chk_timelogs_hours CHECK (logged_hours > 0.00 AND logged_hours <= 24.00)
);

CREATE TABLE invoices (
    invoice_id UUID NOT NULL,
    organization_id UUID NOT NULL,
    project_id UUID NOT NULL,
    invoice_reference_number VARCHAR(100) NOT NULL,
    date_of_issue DATE NOT NULL,
    date_of_maturity DATE NOT NULL,
    net_amount_due NUMERIC(18, 4) DEFAULT 0.0000 NOT NULL,
    tax_rate_applied NUMERIC(5, 2) DEFAULT 0.00 NOT NULL,
    tax_amount_calculated NUMERIC(18, 4) DEFAULT 0.0000 NOT NULL,
    gross_amount_due NUMERIC(18, 4) DEFAULT 0.0000 NOT NULL,
    payment_status VARCHAR(50) DEFAULT 'UNPAID' NOT NULL,
    notes_and_terms TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_invoices PRIMARY KEY (invoice_id),
    CONSTRAINT uq_invoices_ref UNIQUE (invoice_reference_number),
    CONSTRAINT fk_invoices_organization FOREIGN KEY (organization_id) REFERENCES organizations(organization_id) ON DELETE CASCADE,
    CONSTRAINT fk_invoices_project FOREIGN KEY (project_id) REFERENCES projects(project_id) ON DELETE CASCADE,
    CONSTRAINT chk_invoices_dates CHECK (date_of_maturity >= date_of_issue),
    CONSTRAINT chk_invoices_net CHECK (net_amount_due >= 0.0000),
    CONSTRAINT chk_invoices_tax CHECK (tax_amount_calculated >= 0.0000),
    CONSTRAINT chk_invoices_gross CHECK (gross_amount_due = net_amount_due + tax_amount_calculated)
);

CREATE TABLE audit_logs (
    audit_log_id UUID NOT NULL,
    acting_user_id UUID,
    event_type VARCHAR(100) NOT NULL,
    target_schema VARCHAR(100) DEFAULT 'public' NOT NULL,
    target_table_name VARCHAR(100) NOT NULL,
    target_record_id UUID NOT NULL,
    pre_change_state TEXT,
    post_change_state TEXT,
    client_network_address VARCHAR(45) NOT NULL,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP NOT NULL,
    CONSTRAINT pk_audit_logs PRIMARY KEY (audit_log_id),
    CONSTRAINT fk_audit_user FOREIGN KEY (acting_user_id) REFERENCES users(user_id)
);

ALTER TABLE organizations ADD COLUMN metadata_tags VARCHAR(1000) DEFAULT NULL;

CREATE INDEX idx_users_org ON users (organization_id);
CREATE INDEX idx_users_email ON users (email_address);
CREATE INDEX idx_projects_org ON projects (organization_id);
CREATE INDEX idx_projects_mgr ON projects (project_manager_id);
CREATE INDEX idx_tasks_proj ON tasks (project_id);
CREATE INDEX idx_tasks_creator ON tasks (created_by_user_id);
CREATE INDEX idx_assignments_user ON task_assignments (assigned_user_id);
CREATE INDEX idx_timelogs_task ON time_logs (task_id);
CREATE INDEX idx_timelogs_user ON time_logs (user_id);
CREATE INDEX idx_invoices_org ON invoices (organization_id);
CREATE INDEX idx_invoices_proj ON invoices (project_id);
CREATE INDEX idx_audit_user ON audit_logs (acting_user_id);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL SEQUENCES IN SCHEMA public FROM PUBLIC;
REVOKE ALL ON ALL FUNCTIONS IN SCHEMA public FROM PUBLIC;

GRANT ALL PRIVILEGES ON SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT USAGE ON SCHEMA public TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organizations TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_assignments TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE time_logs TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE invoices TO app_developer;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_developer;

GRANT USAGE ON SCHEMA public TO app_reporter;
GRANT SELECT ON TABLE organizations TO app_reporter;
GRANT SELECT ON TABLE users TO app_reporter;
GRANT SELECT ON TABLE projects TO app_reporter;
GRANT SELECT ON TABLE tasks TO app_reporter;
GRANT SELECT ON TABLE task_assignments TO app_reporter;
GRANT SELECT ON TABLE time_logs TO app_reporter;
GRANT SELECT ON TABLE invoices TO app_reporter;
GRANT SELECT ON TABLE audit_logs TO app_reporter;