DROP ROLE IF EXISTS migration_app_user;
CREATE ROLE migration_app_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
CREATE TABLE audit_log (
    log_id BIGSERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    actor_name VARCHAR(128) NOT NULL,
    action_type VARCHAR(64) NOT NULL,
    details TEXT
);

DROP TABLE IF EXISTS system_configurations CASCADE;
CREATE TABLE system_configurations (
    config_key VARCHAR(128) PRIMARY KEY,
    config_value TEXT NOT NULL,
    is_encrypted BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS departments CASCADE;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_code VARCHAR(32) UNIQUE NOT NULL,
    department_name VARCHAR(255) NOT NULL,
    annual_budget NUMERIC(15, 2) CHECK (annual_budget >= 0.00),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS employees CASCADE;
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(128) NOT NULL,
    last_name VARCHAR(128) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) CHECK (salary > 0.00),
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS projects CASCADE;
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(64) UNIQUE NOT NULL,
    project_title VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    estimated_cost NUMERIC(15, 2),
    project_status VARCHAR(32) DEFAULT 'PLANNING',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS project_assignments CASCADE;
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_role VARCHAR(128) NOT NULL,
    allocation_percentage INTEGER CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS client_organizations CASCADE;
CREATE TABLE client_organizations (
    client_id SERIAL PRIMARY KEY,
    organization_name VARCHAR(255) NOT NULL,
    contact_email VARCHAR(255),
    billing_address TEXT,
    tier_level INTEGER DEFAULT 1,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS client_contracts CASCADE;
CREATE TABLE client_contracts (
    contract_id SERIAL PRIMARY KEY,
    client_id INTEGER REFERENCES client_organizations(client_id),
    contract_reference VARCHAR(128) UNIQUE NOT NULL,
    signed_date DATE NOT NULL,
    expiry_date DATE NOT NULL,
    contract_value NUMERIC(15, 2) NOT NULL,
    is_renewed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS invoices CASCADE;
CREATE TABLE invoices (
    invoice_id SERIAL PRIMARY KEY,
    contract_id INTEGER REFERENCES client_contracts(contract_id),
    invoice_number VARCHAR(64) UNIQUE NOT NULL,
    issue_date DATE NOT NULL,
    due_date DATE NOT NULL,
    total_amount NUMERIC(12, 2) NOT NULL,
    payment_status VARCHAR(32) DEFAULT 'UNPAID',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS invoice_line_items CASCADE;
CREATE TABLE invoice_line_items (
    line_item_id SERIAL PRIMARY KEY,
    invoice_id INTEGER REFERENCES invoices(invoice_id),
    item_description TEXT NOT NULL,
    quantity NUMERIC(10, 2) NOT NULL,
    unit_price NUMERIC(12, 2) NOT NULL,
    subtotal NUMERIC(14, 2) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS task_registry CASCADE;
CREATE TABLE task_registry (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255) NOT NULL,
    task_priority VARCHAR(16) DEFAULT 'MEDIUM',
    completion_percentage INTEGER DEFAULT 0 CHECK (completion_percentage >= 0 AND completion_percentage <= 100),
    due_timestamp TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS error_logs CASCADE;
CREATE TABLE error_logs (
    error_id BIGSERIAL PRIMARY KEY,
    error_code VARCHAR(32) NOT NULL,
    error_message TEXT NOT NULL,
    stack_trace TEXT,
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS document_repository CASCADE;
CREATE TABLE document_repository (
    document_id SERIAL PRIMARY KEY,
    owner_employee_id INTEGER REFERENCES employees(employee_id),
    document_title VARCHAR(255) NOT NULL,
    file_extension VARCHAR(16) NOT NULL,
    file_size_bytes BIGINT NOT NULL,
    storage_path TEXT NOT NULL,
    uploaded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS communication_channels CASCADE;
CREATE TABLE communication_channels (
    channel_id SERIAL PRIMARY KEY,
    channel_identifier VARCHAR(128) UNIQUE NOT NULL,
    channel_type VARCHAR(32) NOT NULL,
    is_secure BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS message_archive CASCADE;
CREATE TABLE message_archive (
    message_id BIGSERIAL PRIMARY KEY,
    channel_id INTEGER REFERENCES communication_channels(channel_id),
    sender_employee_id INTEGER REFERENCES employees(employee_id),
    message_body TEXT NOT NULL,
    sent_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS asset_inventory CASCADE;
CREATE TABLE asset_inventory (
    asset_id SERIAL PRIMARY KEY,
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    asset_tag VARCHAR(64) UNIQUE NOT NULL,
    asset_category VARCHAR(64) NOT NULL,
    purchase_value NUMERIC(10, 2),
    purchase_date DATE,
    is_operational BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS performance_reviews CASCADE;
CREATE TABLE performance_reviews (
    review_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    reviewer_employee_id INTEGER REFERENCES employees(employee_id),
    review_period_start DATE NOT NULL,
    review_period_end DATE NOT NULL,
    overall_score NUMERIC(3, 2) CHECK (overall_score >= 1.00 AND overall_score <= 5.00),
    comments TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS time_tracking CASCADE;
CREATE TABLE time_tracking (
    time_entry_id BIGSERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    project_id INTEGER REFERENCES projects(project_id),
    work_date DATE NOT NULL,
    hours_worked NUMERIC(4, 2) CHECK (hours_worked > 0.00 AND hours_worked <= 24.00),
    description TEXT,
    logged_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS security_tokens CASCADE;
CREATE TABLE security_tokens (
    token_id BIGSERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    token_string VARCHAR(512) UNIQUE NOT NULL,
    expires_at TIMESTAMP WITH TIME ZONE NOT NULL,
    is_revoked BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_app_user