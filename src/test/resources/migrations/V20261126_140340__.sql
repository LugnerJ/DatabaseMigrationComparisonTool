DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@corp.com', 'System', 'Admin');
INSERT INTO projects (name, description, budget, status, owner_id) VALUES ('Alpha', 'Core Infrastructure', 50000.00, 'in_progress', 1);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Database Initialization', 1, 10);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Schema Design', 2, 20);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Security Audit', 3, 5);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Documentation', 1, 8);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'QA Testing', 2, 15);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'CI/CD Pipeline', 3, 12);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'User Management', 1, 7);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Logging Service', 2, 6);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Caching Layer', 3, 9);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'API Gateway', 1, 11);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Owner');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE tasks ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER REFERENCES users(id);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE tasks ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN organization_unit VARCHAR(255);
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN remote_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE tasks ADD COLUMN impact_score NUMERIC(5,2);
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN temporary_access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies VARCHAR(500);
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_hash VARCHAR(100);
ALTER TABLE project_members ADD COLUMN working_hours_start TIME;
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE project_members ADD COLUMN working_hours_end TIME;
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN service_level_agreement TEXT;
ALTER TABLE tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE project_members ADD COLUMN skill_tags VARCHAR(500);
ALTER TABLE users ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN legal_notes TEXT;
ALTER TABLE tasks ADD COLUMN deployment_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN weekly_capacity_hours INTEGER;
ALTER TABLE users ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN maintenance_window_start TIME;
ALTER TABLE tasks ADD COLUMN log_retention_days INTEGER;
ALTER TABLE project_members ADD COLUMN direct_report_id INTEGER;
ALTER TABLE users ADD COLUMN parking_spot_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_window_end TIME;
ALTER TABLE tasks ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE project_members ADD COLUMN team_lead_id INTEGER;
ALTER TABLE users ADD COLUMN dietary_restriction TEXT;
ALTER TABLE projects ADD COLUMN risk_level_index INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_graph_data TEXT;
ALTER TABLE project_members ADD COLUMN project_mentor_id INTEGER;
ALTER TABLE users ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE tasks ADD COLUMN audit_trail_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN preferred_dev_environment VARCHAR(50)