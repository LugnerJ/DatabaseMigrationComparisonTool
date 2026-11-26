DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS report_viewer;
CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE
);
CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    start_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON system_users TO application_svc;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO application_svc;
GRANT SELECT, INSERT, UPDATE ON company_departments TO application_svc;
GRANT SELECT, INSERT, UPDATE ON projects TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_svc;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_svc;
GRANT SELECT ON system_users TO report_viewer;
GRANT SELECT ON users_profiles TO report_viewer;
GRANT SELECT ON company_departments TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_members TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT ON task_comments TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO company_departments (dept_name, manager_id) VALUES ('Engineering', 1);
INSERT INTO projects (project_name, dept_id, start_date, budget, status) VALUES ('Migration Alpha', 1, '2023-01-01', 50000.00, 'Active');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initial Schema Design', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Started the project migration process');
INSERT INTO system_users (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO users_profiles (user_id, first_name, last_name) VALUES (2, 'John', 'Doe');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 2);
INSERT INTO system_users (username, email) VALUES ('dev_two', 'dev2@example.com');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Tester');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Code Review', 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Reviewing the provided SQL');
INSERT INTO project_assignments (task_id, user_id) VALUES (2, 3);
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN completion_status VARCHAR(20) DEFAULT 'Pending';
ALTER TABLE users_profiles ADD COLUMN address TEXT;
ALTER TABLE company_departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);