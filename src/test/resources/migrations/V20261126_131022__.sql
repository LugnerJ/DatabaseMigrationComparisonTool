DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS admin_user;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    manager_id INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    department_id INT REFERENCES departments(id),
    role VARCHAR(50) DEFAULT 'employee',
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_id INT REFERENCES departments(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES users(id),
    due_date TIMESTAMP,
    priority INT DEFAULT 1,
    status VARCHAR(50) DEFAULT 'open',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    user_id INT REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);
CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    entity_name VARCHAR(50),
    entity_id INT,
    performed_by INT REFERENCES users(id),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG'), ('Human Resources', 'HR'), ('Finance', 'FIN'), ('Marketing', 'MKT');
INSERT INTO users (username, email, password_hash, department_id) VALUES ('admin', 'admin@example.com', 'iAmAHighlySecure!Password!1', 1), ('jdoe', 'jdoe@example.com', 'iAmAHighlySecure!Password!1', 1), ('asmith', 'asmith@example.com', 'iAmAHighlySecure!Password!1', 2);
INSERT INTO projects (title, description, budget, department_id) VALUES ('Alpha Project', 'Core infrastructure', 50000.00, 1), ('Beta Project', 'Internal tools', 25000.00, 1);
INSERT INTO tasks (project_id, title, assigned_to, priority) VALUES (1, 'Database Schema Design', 2, 1), (1, 'API Implementation', 2, 2), (2, 'Dashboard Setup', 2, 3);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Design completed'), (1, 1, 'Looks good'), (2, 2, 'Pending review');
INSERT INTO project_members (project_id, user_id) VALUES (1, 2), (2, 2);
INSERT INTO audit_logs (action_type, entity_name, entity_id, performed_by) VALUES ('INSERT', 'tasks', 1, 1), ('INSERT', 'tasks', 2, 1), ('INSERT', 'tasks', 3, 2);
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;
GRANT SELECT ON departments TO PUBLIC;
GRANT SELECT, INSERT, UPDATE ON projects, tasks, task_comments TO PUBLIC;
GRANT ALL ON ALL TABLES IN SCHEMA public TO admin_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE users ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN role_in_project VARCHAR(50);
ALTER TABLE departments ADD COLUMN location VARCHAR(255);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE tasks ADD COLUMN completion_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN module_name VARCHAR(100);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE projects ADD COLUMN risk_factor VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_mail VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE tasks ADD COLUMN label_color VARCHAR(20);
ALTER TABLE projects ADD COLUMN tags VARCHAR(500);
ALTER TABLE departments ADD COLUMN hr_contact VARCHAR(255);
ALTER TABLE audit_logs ADD COLUMN request_id VARCHAR(100);
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN timezone VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN browser_info TEXT;
ALTER TABLE audit_logs ADD COLUMN error_code INT;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN machine_name VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN source_app VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN log_category VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN payload_data TEXT;
ALTER TABLE audit_logs ADD COLUMN retry_count INT DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN processed_by_worker VARCHAR(50);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE tasks ADD COLUMN actual_hours INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN sprint_id INT;
ALTER TABLE projects ADD COLUMN project_owner_id INT;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(20);
ALTER TABLE users ADD COLUMN join_date DATE;
ALTER TABLE users ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE tasks ADD COLUMN test_plan_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(10);
ALTER TABLE projects ADD COLUMN confluence_space_key VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN span_id VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN parent_span_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN flag_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN office_floor INT;
ALTER TABLE users ADD COLUMN office_cubicle VARCHAR(10);
ALTER TABLE tasks ADD COLUMN custom_field_1 VARCHAR(255);
ALTER TABLE tasks ADD COLUMN custom_field_2 VARCHAR(255);
ALTER TABLE projects ADD COLUMN custom_field_1 VARCHAR(255);
ALTER TABLE projects ADD COLUMN custom_field_2 VARCHAR(255);
ALTER TABLE users ADD COLUMN custom_field_1 VARCHAR(255);
ALTER TABLE users ADD COLUMN custom_field_2 VARCHAR(255)