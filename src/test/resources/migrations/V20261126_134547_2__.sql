DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS guest_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    bio TEXT,
    last_login TIMESTAMP,
    status VARCHAR(20) DEFAULT 'offline'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES user_profiles(id)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    log_message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    severity_level INTEGER
);

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER guest_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO guest_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');

INSERT INTO user_profiles (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 2);
INSERT INTO user_profiles (username, email, department_id) VALUES ('david', 'david@company.com', 3);
INSERT INTO user_profiles (username, email, department_id) VALUES ('eve', 'eve@company.com', 4);

INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Database Migration', 5000.00, '2023-01-01', 1);
INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Cloud Infra', 15000.50, '2023-02-01', 2);
INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Q1 Audit', 2000.00, '2023-03-01', 4);
INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Branding', 8000.00, '2023-04-01', 5);
INSERT INTO projects (title, budget, start_date, manager_id) VALUES ('Hiring Spree', 1000.00, '2023-05-01', 3);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Architect');
INSERT INTO project_members (project_id, user_id, role) VALUES (3, 4, 'Accountant');
INSERT INTO project_members (project_id, user_id, role) VALUES (4, 5, 'Manager');

INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to) VALUES (1, 'Schema Design', '2023-06-01', 1);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to) VALUES (1, 'Data Import', '2023-06-15', 2);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to) VALUES (2, 'Networking', '2023-07-01', 2);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to) VALUES (3, 'Compliance Check', '2023-08-01', 4);
INSERT INTO project_tasks (project_id, task_name, due_date, assigned_to) VALUES (4, 'Logo Update', '2023-09-01', 5);

INSERT INTO system_logs (event_type, log_message, severity_level) VALUES ('AUTH', 'User login success', 1);
INSERT INTO system_logs (event_type, log_message, severity_level) VALUES ('DATA', 'Batch insert into tasks', 1);
INSERT INTO system_logs (event_type, log_message, severity_level) VALUES ('DB_ERR', 'Deadlock detected', 3);
INSERT INTO system_logs (event_type, log_message, severity_level) VALUES ('AUTH', 'User login failed', 2);
INSERT INTO system_logs (event_type, log_message, severity_level) VALUES ('MIG', 'Migration finished', 0);

ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'draft';
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(18, 2) DEFAULT 0;
ALTER TABLE system_logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10) DEFAULT 'medium';