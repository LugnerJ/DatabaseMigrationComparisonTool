DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_data;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_data (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(250) NOT NULL,
    priority INTEGER DEFAULT 1,
    status_code VARCHAR(20),
    estimated_hours INTEGER,
    created_by INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES task_data(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    workload_percentage INTEGER DEFAULT 100,
    active_flag BOOLEAN DEFAULT TRUE
);
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO system_users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO projects (project_name, description, budget) VALUES ('Migration Project', 'Database schema update', 5000.00);
INSERT INTO task_data (project_id, task_title, status_code) VALUES (1, 'Initial Setup', 'OPEN');
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE task_data ADD COLUMN deadline DATE;
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN department VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE task_data ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN severity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE task_data ADD COLUMN complexity_level INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE system_users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE task_data ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE system_users ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE task_data ADD COLUMN internal_notes TEXT;
ALTER TABLE task_comments ADD COLUMN hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE system_users ADD COLUMN language_pref VARCHAR(10);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE task_data ADD COLUMN verified BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN system_log TEXT;
ALTER TABLE project_assignments ADD COLUMN skill_set TEXT;
ALTER TABLE system_users ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE task_data ADD COLUMN reference_id VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE system_users ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN folder_path TEXT;
ALTER TABLE task_data ADD COLUMN dependency_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN status_update VARCHAR(50);
ALTER TABLE projects ADD COLUMN timezone VARCHAR(50);
ALTER TABLE task_data ADD COLUMN audit_trail TEXT;
ALTER TABLE task_comments ADD COLUMN view_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(20);