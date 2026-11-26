DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    head_of_dept VARCHAR(255),
    office_location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    role VARCHAR(50),
    hired_date DATE
);
CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    team_name VARCHAR(100),
    joined_date TIMESTAMP,
    skills TEXT[]
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    difficulty_score INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    previous_state TEXT,
    new_state TEXT,
    changed_by INTEGER REFERENCES users(user_id),
    change_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    table_name VARCHAR(100),
    executed_by VARCHAR(100),
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferences_json TEXT;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE projects ADD COLUMN total_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES users(user_id);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN phone_ext VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER;
ALTER TABLE task_comments ADD COLUMN encryption_key VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN metadata_data TEXT;
ALTER TABLE project_assignments ADD COLUMN role_in_project VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN end_assignment DATE;
ALTER TABLE project_assignments ADD COLUMN project_lead_indicator BOOLEAN;
ALTER TABLE team_members ADD COLUMN availability_status VARCHAR(50);
ALTER TABLE team_members ADD COLUMN vacation_days INTEGER;
ALTER TABLE team_members ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE team_members ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE team_members ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE audit_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN user_agent TEXT;
ALTER TABLE audit_logs ADD COLUMN request_path VARCHAR(255);
ALTER TABLE task_history ADD COLUMN change_type VARCHAR(50);
ALTER TABLE task_history ADD COLUMN summary_delta TEXT;
ALTER TABLE task_history ADD COLUMN approved_by INTEGER REFERENCES users(user_id);
ALTER TABLE task_history ADD COLUMN version_number INTEGER;
ALTER TABLE task_history ADD COLUMN archival_status BOOLEAN;
INSERT INTO departments (name, budget, head_of_dept) VALUES ('Engineering', 500000.00, 'Alice Smith');
INSERT INTO departments (name, budget, head_of_dept) VALUES ('Product', 300000.00, 'Bob Jones');
INSERT INTO users (username, email, role) VALUES ('admin', 'admin@corp.com', 'Superuser');
INSERT INTO users (username, email, role) VALUES ('jdoe', 'jdoe@corp.com', 'Developer');
INSERT INTO projects (title, status, priority) VALUES ('Migration Alpha', 'In Progress', 1);
INSERT INTO projects (title, status, priority) VALUES ('System Overhaul', 'Planned', 2);
INSERT INTO tasks (project_id, title, difficulty_score) VALUES (1, 'Setup DB', 5);
INSERT INTO tasks (project_id, title, difficulty_score) VALUES (1, 'Write Schema', 8);