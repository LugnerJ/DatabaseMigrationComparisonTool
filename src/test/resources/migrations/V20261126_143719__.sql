DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(5),
    timezone VARCHAR(50),
    department VARCHAR(100),
    employee_level INTEGER,
    office_location VARCHAR(100),
    emergency_contact VARCHAR(255)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    description TEXT,
    priority INTEGER,
    manager_id INTEGER REFERENCES users(user_id),
    department_head VARCHAR(100),
    client_name VARCHAR(255),
    contract_value NUMERIC(15, 2),
    is_internal BOOLEAN DEFAULT FALSE,
    project_type VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    created_by INTEGER REFERENCES users(user_id),
    difficulty_score INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_status VARCHAR(50),
    is_blocked BOOLEAN DEFAULT FALSE,
    blocker_reason TEXT,
    tags VARCHAR(255),
    attachment_path VARCHAR(500),
    version_number VARCHAR(20)
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    assignment_type VARCHAR(50),
    role_description TEXT,
    completion_percentage INTEGER DEFAULT 0,
    review_status VARCHAR(50),
    notes TEXT,
    external_reference VARCHAR(255),
    audit_log_id INTEGER,
    is_deleted BOOLEAN DEFAULT FALSE,
    last_modified TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    access_level VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active_role BOOLEAN DEFAULT TRUE,
    daily_capacity_percentage INTEGER,
    reporting_line_id INTEGER,
    department_access VARCHAR(100),
    security_clearance_level INTEGER,
    is_remote BOOLEAN,
    workspace_id VARCHAR(50),
    manager_approval_status VARCHAR(50),
    last_review_date DATE,
    termination_date DATE
);
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_memberships TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO developer_user;
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN identity_provider VARCHAR(50);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN regression_tested BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN patch_version VARCHAR(20);
ALTER TABLE task_assignments ADD COLUMN skill_tag VARCHAR(100);
ALTER TABLE task_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE task_assignments ADD COLUMN feedback_comment TEXT;
ALTER TABLE task_assignments ADD COLUMN total_overtime_hours INTEGER;
ALTER TABLE task_assignments ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE project_memberships ADD COLUMN project_role_title VARCHAR(100);
ALTER TABLE project_memberships ADD COLUMN total_contribution_score INTEGER;
ALTER TABLE project_memberships ADD COLUMN access_token_id VARCHAR(255);
ALTER TABLE project_memberships ADD COLUMN last_access_ip VARCHAR(50);
ALTER TABLE project_memberships ADD COLUMN region_code VARCHAR(10)