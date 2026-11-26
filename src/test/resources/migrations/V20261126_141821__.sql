DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified',
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assigned VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    permission_level VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    severity VARCHAR(50) DEFAULT 'medium',
    complexity_score INTEGER DEFAULT 0,
    tags VARCHAR(255),
    audit_log TEXT
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON user_profiles TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT developer_role TO app_user;

INSERT INTO user_profiles (username, full_name, email) VALUES ('admin', 'System Admin', 'admin@company.com');
INSERT INTO user_profiles (username, full_name, email) VALUES ('dev_one', 'Developer One', 'dev1@company.com');
INSERT INTO projects (project_name, description, budget, manager_id) VALUES ('Infrastructure Migration', 'Moving servers to cloud', 50000.00, 1);
INSERT INTO projects (project_name, description, budget, manager_id) VALUES ('Internal Portal', 'Developing HR portal', 25000.00, 1);
INSERT INTO project_members (project_id, user_id, role_assigned, permission_level) VALUES (1, 2, 'Lead Developer', 'write');
INSERT INTO project_tasks (project_id, assigned_to, title, description, estimated_hours, severity, complexity_score) VALUES (1, 2, 'Database Setup', 'Initialize DB tables', 10, 'high', 5);
INSERT INTO project_tasks (project_id, assigned_to, title, description, estimated_hours, severity, complexity_score) VALUES (2, 2, 'UI Layout', 'Draft UI prototypes', 20, 'low', 3);

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN region VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN address TEXT;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(255);
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN legacy_system_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_tasks_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blockers VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN deployment_ticket VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN original_estimate INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN impact_analysis TEXT;
ALTER TABLE project_tasks ADD COLUMN peer_reviewed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN build_version VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN release_date DATE;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE project_members ADD COLUMN access_expiry_date DATE;
ALTER TABLE project_members ADD COLUMN contact_method VARCHAR(50);
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE project_members ADD COLUMN project_mentor_id INTEGER;
ALTER TABLE project_members ADD COLUMN training_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN badge_number VARCHAR(50);