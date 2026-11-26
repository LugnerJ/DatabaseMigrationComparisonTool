DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'pending',
    last_login TIMESTAMP,
    preferences_theme VARCHAR(20) DEFAULT 'light',
    notification_email BOOLEAN DEFAULT TRUE,
    profile_bio TEXT,
    phone_number VARCHAR(20)
);
CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50) NOT NULL,
    joined_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER DEFAULT 1,
    performance_rating NUMERIC(3, 2),
    is_team_lead BOOLEAN DEFAULT FALSE,
    department_id INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    client_name VARCHAR(200),
    project_status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    manager_id INTEGER REFERENCES users(user_id),
    documentation_url TEXT,
    internal_code VARCHAR(50)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    severity_level VARCHAR(20) DEFAULT 'medium',
    dependency_task_id INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    member_id INTEGER REFERENCES team_members(member_id),
    assignment_role VARCHAR(100),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON team_members TO project_manager;
GRANT SELECT, INSERT ON task_comments TO project_manager;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE users ADD COLUMN last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50) DEFAULT 'initial';
ALTER TABLE tasks ADD COLUMN verifier_id INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50) DEFAULT 'none';
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE users ADD COLUMN temp_token VARCHAR(255);
ALTER TABLE users ADD COLUMN password_reset_sent TIMESTAMP;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE team_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE projects ADD COLUMN stakeholders_count INTEGER;
ALTER TABLE users ADD COLUMN authentication_type VARCHAR(20) DEFAULT 'native';
ALTER TABLE team_members ADD COLUMN external_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE tasks ADD COLUMN last_status_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE users ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN exit_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN force_password_change BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE team_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN geo_location_zone VARCHAR(50);
ALTER TABLE tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE users ADD COLUMN marketing_consent BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN execution_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(255);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE tasks ADD COLUMN log_retention_days INTEGER;
ALTER TABLE projects ADD COLUMN owner_department VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE tasks ADD COLUMN resource_requirements TEXT;
ALTER TABLE projects ADD COLUMN regulatory_compliance VARCHAR(20);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN template_id VARCHAR(50);
ALTER TABLE users ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE tasks ADD COLUMN worker_node_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE users ADD COLUMN web_session_timeout INTEGER;
ALTER TABLE tasks ADD COLUMN workspace_id VARCHAR(50)