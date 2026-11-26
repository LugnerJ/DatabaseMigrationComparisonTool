DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    date_of_birth DATE,
    department_id INTEGER,
    employee_id VARCHAR(50),
    salary_grade INTEGER,
    access_level INTEGER DEFAULT 1,
    preferences_theme VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES user_profiles(id),
    status VARCHAR(50),
    priority VARCHAR(20),
    client_name VARCHAR(255),
    tags TEXT,
    is_internal BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    project_code VARCHAR(20) UNIQUE,
    contract_ref VARCHAR(100),
    storage_path VARCHAR(500),
    is_archived BOOLEAN DEFAULT FALSE,
    meeting_url VARCHAR(500)
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    performance_rating INTEGER,
    notes TEXT,
    contact_email VARCHAR(255),
    emergency_contact VARCHAR(255),
    security_clearance_level INTEGER DEFAULT 0,
    training_completed BOOLEAN DEFAULT FALSE,
    equipment_assigned VARCHAR(255),
    license_key VARCHAR(255),
    department_code VARCHAR(20),
    active_contract BOOLEAN DEFAULT TRUE,
    remote_work_allowed BOOLEAN DEFAULT TRUE,
    weekly_capacity INTEGER,
    shift_preference VARCHAR(50)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES user_profiles(id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    description TEXT,
    complexity_score INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_blocked BOOLEAN DEFAULT FALSE,
    blocked_reason TEXT,
    dependency_task_id INTEGER,
    priority_level VARCHAR(20),
    milestone_name VARCHAR(100),
    is_billable BOOLEAN DEFAULT TRUE,
    cost_center VARCHAR(50),
    quality_score DECIMAL(3,2),
    approval_status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_logs (
    id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_message TEXT,
    severity VARCHAR(50),
    executed_by VARCHAR(100),
    ip_address VARCHAR(45),
    user_agent TEXT,
    table_affected VARCHAR(100),
    affected_row_id INTEGER,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    session_id VARCHAR(100),
    is_error BOOLEAN DEFAULT FALSE,
    error_code VARCHAR(50),
    transaction_id BIGINT,
    query_fragment TEXT,
    execution_time_ms INTEGER,
    host_name VARCHAR(100),
    node_id INTEGER,
    request_id VARCHAR(100),
    category VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON system_logs TO project_manager;

GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON system_logs TO data_analyst;

ALTER TABLE user_profiles ADD COLUMN internal_note TEXT;
ALTER TABLE user_profiles ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN owner_department VARCHAR(100);
ALTER TABLE project_members ADD COLUMN reporting_line_manager VARCHAR(100);
ALTER TABLE project_members ADD COLUMN contract_start_date DATE;
ALTER TABLE project_tasks ADD COLUMN labels TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE system_logs ADD COLUMN raw_payload TEXT;
ALTER TABLE system_logs ADD COLUMN request_headers TEXT;

INSERT INTO user_profiles (username, email, first_name, last_name, bio) VALUES ('admin_user', 'admin@example.com', 'System', 'Admin', 'Primary administrator account');
INSERT INTO projects (name, description, status, priority, project_code) VALUES ('Initial Project', 'Migration Project', 'Active', 'High', 'PROJ-001');
INSERT INTO project_tasks (task_name, status, priority_level) VALUES ('Setup database', 'Complete', 'Critical');
INSERT INTO system_logs (event_type, event_message, severity) VALUES ('INFO', 'Migration sequence initialized', 'LOW');
INSERT INTO user_profiles (username, email, first_name, last_name) SELECT 'user_' || i, 'user' || i || '@test.com', 'Name' || i, 'Surname' || i FROM generate_series(1, 10) i;
INSERT INTO projects (name, description, status) SELECT 'Sub-Project ' || i, 'Description for sub-project ' || i, 'Planning' FROM generate_series(1, 5) i;