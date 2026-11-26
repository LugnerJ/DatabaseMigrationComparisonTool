DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS readonly_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_code INTEGER,
    office_location VARCHAR(50),
    phone_number VARCHAR(20),
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(user_id),
    priority INTEGER,
    tags TEXT[],
    internal_ref_id UUID,
    client_name VARCHAR(255),
    is_public BOOLEAN DEFAULT FALSE,
    archive_status BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    severity VARCHAR(20),
    blocked_by_task_id INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    environment_target VARCHAR(50),
    category_id INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE,
    access_level INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    notes TEXT,
    weekly_capacity INTEGER,
    performance_score FLOAT
);
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@corp.com', 'System', 'Admin');
INSERT INTO projects (name, description, budget, status) VALUES ('Project Alpha', 'Main Migration Project', 50000.00, 'ACTIVE');
INSERT INTO tasks (title, status, estimated_hours) VALUES ('Initial Setup', 'TODO', 10);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
ALTER TABLE users ADD COLUMN social_security_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN security_level INTEGER;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(255);
ALTER TABLE users ADD COLUMN token_expiry TIMESTAMP;
ALTER TABLE users ADD COLUMN failed_attempts INTEGER;
ALTER TABLE users ADD COLUMN account_locked BOOLEAN;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE users ADD COLUMN signature_data TEXT;
ALTER TABLE projects ADD COLUMN configuration_json TEXT;
ALTER TABLE projects ADD COLUMN audit_log_summary TEXT;
ALTER TABLE projects ADD COLUMN external_provider_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN reporting_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN resource_allocation_notes TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_contact_list TEXT;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE tasks ADD COLUMN developer_comments TEXT;
ALTER TABLE tasks ADD COLUMN qa_reference_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN epic_link_id INTEGER;
ALTER TABLE tasks ADD COLUMN time_spent_summary TEXT;
ALTER TABLE tasks ADD COLUMN artifact_url TEXT;
ALTER TABLE tasks ADD COLUMN deployment_env_config TEXT;
ALTER TABLE tasks ADD COLUMN dependency_graph_data TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN certification_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_members ADD COLUMN secondary_department VARCHAR(100);
ALTER TABLE project_members ADD COLUMN direct_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN appraisal_score FLOAT;
ALTER TABLE project_members ADD COLUMN project_contribution_summary TEXT;
ALTER TABLE project_members ADD COLUMN availability_calendar_ref VARCHAR(100);
ALTER TABLE project_members ADD COLUMN access_revocation_date DATE;