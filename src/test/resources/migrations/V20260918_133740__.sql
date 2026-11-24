DROP ROLE IF EXISTS migration_app_user;
CREATE ROLE migration_app_user LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log CASCADE;
CREATE TABLE audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(128) NOT NULL,
    operation_type VARCHAR(16) NOT NULL,
    record_id BIGINT NOT NULL,
    old_data TEXT,
    new_data TEXT,
    performed_by VARCHAR(128) DEFAULT CURRENT_USER,
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    session_info TEXT DEFAULT current_setting('application_name', true)
);

DROP TABLE IF EXISTS system_configurations CASCADE;
CREATE TABLE system_configurations (
    config_key VARCHAR(128) PRIMARY KEY,
    config_value TEXT NOT NULL,
    description TEXT,
    is_encrypted BOOLEAN DEFAULT FALSE,
    category VARCHAR(64) DEFAULT 'GENERAL',
    validation_regex VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS user_profiles CASCADE;
CREATE TABLE user_profiles (
    profile_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(64) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(64) NOT NULL,
    last_name VARCHAR(64) NOT NULL,
    birth_date DATE,
    bio TEXT,
    account_status VARCHAR(32) DEFAULT 'PENDING' CHECK (account_status IN ('PENDING', 'ACTIVE', 'SUSPENDED', 'CLOSED')),
    login_attempts INT DEFAULT 0 CHECK (login_attempts >= 0),
    last_login_at TIMESTAMP WITH TIME ZONE,
    preferences JSON,
    metadata JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS organization_units CASCADE;
CREATE TABLE organization_units (
    unit_id BIGSERIAL PRIMARY KEY,
    parent_unit_id BIGINT REFERENCES organization_units(unit_id),
    unit_name VARCHAR(128) NOT NULL,
    unit_code VARCHAR(32) UNIQUE NOT NULL,
    region_code VARCHAR(16) DEFAULT 'US-EAST',
    budget NUMERIC(15, 2) DEFAULT 0.00 CHECK (budget >= 0.00),
    is_active BOOLEAN DEFAULT TRUE,
    established_date DATE DEFAULT CURRENT_DATE,
    contact_details JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS employee_records CASCADE;
CREATE TABLE employee_records (
    employee_id BIGSERIAL PRIMARY KEY,
    profile_id BIGINT UNIQUE REFERENCES user_profiles(profile_id),
    unit_id BIGINT REFERENCES organization_units(unit_id),
    badge_number VARCHAR(32) UNIQUE NOT NULL,
    job_title VARCHAR(128) NOT NULL,
    employment_type VARCHAR(32) DEFAULT 'FULL_TIME' CHECK (employment_type IN ('FULL_TIME', 'PART_TIME', 'CONTRACTOR', 'INTERN')),
    hourly_rate NUMERIC(10, 2) CHECK (hourly_rate IS NULL OR hourly_rate >= 0.00),
    salary NUMERIC(12, 2) CHECK (salary IS NULL OR salary >= 0.00),
    hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
    termination_date DATE,
    emergency_contact JSON,
    skills TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS project_workspaces CASCADE;
CREATE TABLE project_workspaces (
    workspace_id BIGSERIAL PRIMARY KEY,
    owner_id BIGINT REFERENCES user_profiles(profile_id),
    workspace_name VARCHAR(128) NOT NULL,
    workspace_slug VARCHAR(128) UNIQUE NOT NULL,
    description TEXT,
    priority_level INT DEFAULT 3 CHECK (priority_level BETWEEN 1 AND 5),
    estimated_hours NUMERIC(8, 2) DEFAULT 0.00,
    actual_hours NUMERIC(8, 2) DEFAULT 0.00,
    project_status VARCHAR(32) DEFAULT 'PLANNING' CHECK (project_status IN ('PLANNING', 'IN_PROGRESS', 'REVIEW', 'COMPLETED', 'ARCHIVED')),
    tags VARCHAR(64)[],
    start_date DATE DEFAULT CURRENT_DATE,
    target_end_date DATE,
    completed_at TIMESTAMP WITH TIME ZONE,
    settings JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS workspace_tasks CASCADE;
CREATE TABLE workspace_tasks (
    task_id BIGSERIAL PRIMARY KEY,
    workspace_id BIGINT REFERENCES project_workspaces(workspace_id),
    assigned_to BIGINT REFERENCES employee_records(employee_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    task_sequence INT DEFAULT 1,
    progress_percentage INT DEFAULT 0 CHECK (progress_percentage BETWEEN 0 AND 100),
    severity VARCHAR(16) DEFAULT 'MEDIUM' CHECK (severity IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL', 'BLOCKER')),
    is_completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP WITH TIME ZONE,
    subtasks JSON,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

DROP TABLE IF EXISTS transaction_ledger CASCADE;
CREATE TABLE transaction_ledger (
    transaction_id BIGSERIAL PRIMARY KEY,
    workspace_id BIGINT REFERENCES project_workspaces(workspace_id),
    source_account VARCHAR(64) NOT NULL,
    target_account VARCHAR(64) NOT NULL,
    amount NUMERIC(15, 4) NOT NULL CHECK (amount <> 0),
    currency_code CHAR(3) DEFAULT 'USD',
    exchange_rate NUMERIC(10, 6) DEFAULT 1.000000,
    transaction_type VARCHAR(32) NOT NULL,
    reference_number VARCHAR(128) UNIQUE,
    payload JSON,
    status VARCHAR(32) DEFAULT 'COMMITTED' CHECK (status IN ('PENDING', 'COMMITTED', 'REVERSED', 'FAILED')),
    processed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_user_profiles_username ON user_profiles(username);
CREATE INDEX idx_user_profiles_email ON user_profiles(email);
CREATE INDEX idx_user_profiles_status ON user_profiles(account_status);
CREATE INDEX idx_employee_badge ON employee_records(badge_number);
CREATE INDEX idx_employee_unit ON employee_records(unit_id);
CREATE INDEX idx_workspace_owner ON project_workspaces(owner_id);
CREATE INDEX idx_workspace_slug ON project_workspaces(workspace_slug);
CREATE INDEX idx_workspace_status ON project_workspaces(project_status);
CREATE INDEX idx_tasks_workspace ON workspace_tasks(workspace_id);
CREATE INDEX idx_tasks_assignee ON workspace_tasks(assigned_to);
CREATE INDEX idx_ledger_workspace ON transaction_ledger(workspace_id);
CREATE INDEX idx_ledger_type ON transaction_ledger(transaction_type);

GRANT CONNECT ON DATABASE postgres TO migration_app_user;
GRANT USAGE ON SCHEMA public TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA PUBLIC TO migration_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA PUBLIC TO migration_app_user