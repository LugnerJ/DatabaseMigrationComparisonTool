DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(20) DEFAULT 'user',
    last_login TIMESTAMP,
    bio TEXT,
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    department VARCHAR(50),
    tags TEXT,
    version VARCHAR(10)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    status VARCHAR(20) DEFAULT 'open',
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(10),
    complexity INTEGER,
    label VARCHAR(50),
    notes TEXT
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE,
    permissions VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE,
    comments TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON users TO developer;
GRANT SELECT, UPDATE ON tasks TO developer;
GRANT SELECT ON projects TO developer;
INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@company.com', 'admin');
INSERT INTO projects (name, description, budget, status) VALUES ('Migration Project', 'Database schema migration', 50000.00, 'in_progress');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Initialize DB', 'open');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO users (username, email, role) VALUES ('dev_1', 'dev1@company.com', 'developer');
INSERT INTO users (username, email, role) VALUES ('dev_2', 'dev2@company.com', 'developer');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Schema Design', 'in_progress');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Auth Setup', 'open');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'API Documentation', 'backlog');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Testing', 'backlog');
INSERT INTO tasks (project_id, title, status) VALUES (1, 'Deployment', 'backlog');
INSERT INTO projects (name, description, budget, status) VALUES ('Legacy Cleanup', 'Refactoring old code', 10000.00, 'planning');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Remove Tables', 'open');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Clear Logs', 'open');
INSERT INTO tasks (project_id, title, status) VALUES (2, 'Data Archive', 'planned');
INSERT INTO users (username, email, role) VALUES ('manager_1', 'manager1@company.com', 'manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Manager');
UPDATE users SET bio = 'Senior Database Admin' WHERE username = 'admin_user';
UPDATE projects SET priority = 10 WHERE name = 'Migration Project';
UPDATE tasks SET priority = 'high' WHERE title = 'Initialize DB';
UPDATE tasks SET complexity = 5 WHERE status = 'in_progress';
ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(30);
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE users ADD COLUMN office_location VARCHAR(50);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE tasks ADD COLUMN resolution_details TEXT;
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE tasks ADD COLUMN dependency_ids TEXT;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE users ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(10);
ALTER TABLE users ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE users ADD COLUMN salary_grade VARCHAR(5);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN owner_id INTEGER;
ALTER TABLE users ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN version_target VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE tasks ADD COLUMN sub_project_id INTEGER;
ALTER TABLE users ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE users ADD COLUMN training_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN workflow_id INTEGER;
ALTER TABLE tasks ADD COLUMN sequence_number INTEGER;
ALTER TABLE users ADD COLUMN work_hours_per_week INTEGER;
ALTER TABLE projects ADD COLUMN legal_hold BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN reference_link VARCHAR(255);
ALTER TABLE users ADD COLUMN photo_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN support_channel VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_gate VARCHAR(50);
ALTER TABLE users ADD COLUMN internal_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE tasks ADD COLUMN automation_status VARCHAR(20);
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE tasks ADD COLUMN time_spent_total INTEGER;
ALTER TABLE users ADD COLUMN ip_restriction_list TEXT;
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN validation_required BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN session_timeout_minutes INTEGER;
ALTER TABLE projects ADD COLUMN resource_group_id INTEGER;
ALTER TABLE tasks ADD COLUMN team_owner_id INTEGER;
ALTER TABLE users ADD COLUMN password_reset_token VARCHAR(100);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN effort_estimate_type VARCHAR(20);
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN tenant_id INTEGER;
ALTER TABLE tasks ADD COLUMN sub_task_sequence_id INTEGER;
ALTER TABLE users ADD COLUMN lockout_until TIMESTAMP;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE tasks ADD COLUMN escalation_path VARCHAR(100);
ALTER TABLE users ADD COLUMN notification_preferences TEXT;
ALTER TABLE projects ADD COLUMN automated_reporting_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN retention_days INTEGER;
ALTER TABLE tasks ADD COLUMN impact_area VARCHAR(50);
ALTER TABLE users ADD COLUMN status_reason TEXT;
ALTER TABLE projects ADD COLUMN active_sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN parent_project_phase VARCHAR(50);
ALTER TABLE users ADD COLUMN custom_theme VARCHAR(50)