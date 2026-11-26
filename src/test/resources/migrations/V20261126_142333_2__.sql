DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_readonly;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    salary_level INTEGER,
    access_level VARCHAR(20) DEFAULT 'basic'
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget_allocated NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_assigned VARCHAR(100),
    join_date DATE
);
CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    target_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users_profiles(user_id),
    task_name VARCHAR(255),
    priority INTEGER,
    difficulty_score INTEGER,
    due_date DATE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    hours_logged INTEGER,
    assignment_status VARCHAR(50)
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_code INTEGER,
    event_timestamp TIMESTAMP,
    actor_id INTEGER,
    details TEXT,
    severity_level VARCHAR(20)
);
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_readonly;
INSERT INTO departments (dept_id, dept_name) VALUES (1, 'Engineering');
INSERT INTO departments (dept_id, dept_name) VALUES (2, 'Marketing');
INSERT INTO departments (dept_id, dept_name) VALUES (3, 'Human Resources');
INSERT INTO users_profiles (user_id, username, email, dept_id, first_name, last_name) VALUES (101, 'admin_user', 'admin@corp.com', 1, 'Admin', 'Root');
INSERT INTO projects (project_id, project_name, budget_allocated, status) VALUES (5001, 'Database Migration', 50000.00, 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (9001, 5001, 'Cleanup schema', 1);
INSERT INTO system_logs (event_code, event_timestamp, actor_id, details, severity_level) VALUES (10, CURRENT_TIMESTAMP, 101, 'Initialize migration', 'INFO');
ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE system_logs ADD COLUMN ip_address VARCHAR(45);
INSERT INTO system_logs (event_code, event_timestamp, actor_id, details, severity_level) VALUES (11, CURRENT_TIMESTAMP, 101, 'Adding extra columns', 'INFO');
INSERT INTO system_logs (event_code, event_timestamp, actor_id, details, severity_level) VALUES (12, CURRENT_TIMESTAMP, 101, 'Migration complete', 'INFO');
INSERT INTO project_milestones (milestone_id, project_id, description, target_date) VALUES (7001, 5001, 'Initial phase', '2024-12-31');
INSERT INTO project_members (member_id, project_id, user_id, role_assigned) VALUES (8001, 5001, 101, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, task_id, user_id, hours_logged) VALUES (3001, 9001, 101, 5);
INSERT INTO users_profiles (user_id, username, email, dept_id, first_name, last_name) VALUES (102, 'dev_user', 'dev@corp.com', 1, 'Developer', 'One');
INSERT INTO projects (project_id, project_name, budget_allocated, status) VALUES (5002, 'Cloud Transition', 120000.00, 'Planning');
INSERT INTO project_tasks (task_id, project_id, task_name, priority) VALUES (9002, 5002, 'Audit access', 2);
INSERT INTO system_logs (event_code, event_timestamp, actor_id, details, severity_level) VALUES (13, CURRENT_TIMESTAMP, 102, 'Audit user access', 'DEBUG');
INSERT INTO project_milestones (milestone_id, project_id, description, target_date) VALUES (7002, 5002, 'Audit phase', '2025-01-15');
INSERT INTO project_members (member_id, project_id, user_id, role_assigned) VALUES (8002, 5002, 102, 'Analyst');
INSERT INTO project_assignments (assignment_id, task_id, user_id, hours_logged) VALUES (3002, 9002, 102, 12);
INSERT INTO system_logs (event_code, event_timestamp, actor_id, details, severity_level) VALUES (14, CURRENT_TIMESTAMP, 102, 'Complete initial setup', 'INFO');