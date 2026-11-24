DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS department_config;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE department_config (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    max_capacity INTEGER DEFAULT 100,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hashed_password VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES department_config(dept_id),
    status VARCHAR(50) DEFAULT 'active',
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE,
    preferences TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES application_users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES application_users(user_id),
    task_name VARCHAR(255),
    is_completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP,
    difficulty_score INTEGER DEFAULT 0
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    entity_table VARCHAR(100),
    entity_id INTEGER,
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    metadata_info TEXT
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON application_users, project_tasks, projects, user_profiles TO app_user;

INSERT INTO department_config (dept_id, dept_name, max_capacity) VALUES (1, 'Engineering', 500);
INSERT INTO department_config (dept_id, dept_name, max_capacity) VALUES (2, 'Operations', 200);
INSERT INTO department_config (dept_id, dept_name, max_capacity) VALUES (3, 'HR', 50);

INSERT INTO application_users (username, email, hashed_password, dept_id) VALUES ('admin_user', 'admin@org.com', 'iAmAHighlySecure!Password!1', 1);
INSERT INTO application_users (username, email, hashed_password, dept_id) VALUES ('jdoe', 'jdoe@org.com', 'iAmAHighlySecure!Password!1', 2);
INSERT INTO application_users (username, email, hashed_password, dept_id) VALUES ('asmith', 'asmith@org.com', 'iAmAHighlySecure!Password!1', 2);

INSERT INTO projects (project_name, owner_id, budget, start_date, end_date, priority_level) VALUES ('Alpha Deployment', 1, 50000.00, '2023-01-01', '2023-12-31', 5);
INSERT INTO projects (project_name, owner_id, budget, start_date, end_date, priority_level) VALUES ('Beta Refactor', 2, 25000.00, '2023-06-01', '2023-09-01', 3);

INSERT INTO project_tasks (project_id, assignee_id, task_name, due_date, difficulty_score) VALUES (1, 2, 'Setup Server', '2023-02-01', 8);
INSERT INTO project_tasks (project_id, assignee_id, task_name, due_date, difficulty_score) VALUES (1, 3, 'Define DB Schema', '2023-02-15', 7);
INSERT INTO project_tasks (project_id, assignee_id, task_name, due_date, difficulty_score) VALUES (2, 3, 'Refactor Legacy Code', '2023-07-01', 9);

ALTER TABLE application_users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE audit_logs ADD COLUMN severity_level VARCHAR(20) DEFAULT 'INFO';
ALTER TABLE user_profiles ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE department_config ADD COLUMN location_code VARCHAR(10);
ALTER TABLE application_users ADD COLUMN temp_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE audit_logs ADD COLUMN request_ip VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE department_config ADD COLUMN head_of_dept_id INTEGER REFERENCES application_users(user_id);
ALTER TABLE application_users ADD COLUMN timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE audit_logs ADD COLUMN session_id VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE department_config ADD COLUMN budget_code VARCHAR(20);
ALTER TABLE application_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);