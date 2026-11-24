DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    department VARCHAR(50),
    role_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users_system(user_id),
    description TEXT
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    assigned_role VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority SMALLINT DEFAULT 1,
    estimated_hours INTEGER,
    created_by INTEGER REFERENCES users_system(user_id)
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    change_type VARCHAR(50),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    previous_value TEXT,
    new_value TEXT
);
CREATE TABLE time_entries (
    entry_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_system(user_id),
    duration_minutes INTEGER,
    work_date DATE DEFAULT CURRENT_DATE,
    description VARCHAR(500)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
GRANT SELECT, INSERT, UPDATE ON users_system TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT ON task_history TO project_manager;
GRANT SELECT ON time_entries TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;
GRANT SELECT ON users_system TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_history TO developer_user;
GRANT SELECT, INSERT ON time_entries TO developer_user;
GRANT SELECT, INSERT ON project_assignments TO developer_user;
INSERT INTO users_system (username, email, department, role_level) VALUES ('admin_user', 'admin@corp.com', 'IT', 10);
INSERT INTO users_system (username, email, department, role_level) VALUES ('dev_one', 'dev1@corp.com', 'Dev', 5);
INSERT INTO projects (project_name, budget, start_date, status, manager_id) VALUES ('Migration Project', 50000.00, '2024-01-01', 'active', 1);
INSERT INTO tasks (project_id, title, priority, estimated_hours, created_by) VALUES (1, 'Setup DB', 1, 10, 1);
INSERT INTO tasks (project_id, title, priority, estimated_hours, created_by) VALUES (1, 'Write Schemas', 2, 20, 2);
INSERT INTO time_entries (task_id, user_id, duration_minutes, description) VALUES (1, 2, 120, 'Initial setup');
INSERT INTO task_history (task_id, change_type, previous_value, new_value) VALUES (1, 'STATUS_CHANGE', 'todo', 'in_progress');
INSERT INTO project_members (project_id, user_id, assigned_role) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, assigned_to) VALUES (1, 2);
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE projects ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE time_entries ADD COLUMN approved_by INTEGER REFERENCES users_system(user_id);
ALTER TABLE project_members ADD COLUMN working_hours_per_week INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE users_system ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE task_history ADD COLUMN performed_by INTEGER REFERENCES users_system(user_id);
ALTER TABLE time_entries ADD COLUMN billing_status VARCHAR(20) DEFAULT 'unbilled';
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE users_system ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN currency VARCHAR(5) DEFAULT 'USD';
ALTER TABLE project_assignments ADD COLUMN note TEXT;
ALTER TABLE time_entries ADD COLUMN location_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE users_system ADD COLUMN remote_work_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN deadline_extension_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE time_entries ADD COLUMN activity_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE users_system ADD COLUMN hire_date DATE;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE time_entries ADD COLUMN remote_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN assigned_priority_rank INTEGER;
ALTER TABLE task_history ADD COLUMN comment_text TEXT;
ALTER TABLE projects ADD COLUMN budget_currency_code VARCHAR(3);
ALTER TABLE tasks ADD COLUMN automated_test_coverage_percent INTEGER;
ALTER TABLE users_system ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE time_entries ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_id_code VARCHAR(20);
ALTER TABLE users_system ADD COLUMN emergency_contact_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN verification_user_id INTEGER REFERENCES users_system(user_id);
ALTER TABLE projects ADD COLUMN reporting_group VARCHAR(50);
ALTER TABLE time_entries ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN implementation_date DATE;
ALTER TABLE projects ADD COLUMN owner_division VARCHAR(50);
ALTER TABLE users_system ADD COLUMN language_preference VARCHAR(10) DEFAULT 'en';
ALTER TABLE tasks ADD COLUMN quality_assurance_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE time_entries ADD COLUMN break_duration_minutes INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN effort_estimate_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_number INTEGER DEFAULT 1;
ALTER TABLE users_system ADD COLUMN password_last_reset TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN source_code_repository VARCHAR(255);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE time_entries ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER REFERENCES tasks(task_id)