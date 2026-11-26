DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS system_audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hashed_password VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    hire_date DATE,
    years_of_experience INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    assigned_user_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(50)
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON employee_profiles TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
GRANT SELECT ON system_audit_logs TO reporting_user;
INSERT INTO departments (dept_name, budget, location_code) VALUES ('Engineering', 500000.00, 'NYC');
INSERT INTO departments (dept_name, budget, location_code) VALUES ('Marketing', 250000.00, 'SF');
INSERT INTO users (username, email, hashed_password) VALUES ('admin', 'admin@corp.com', 'dummy_hash_1');
INSERT INTO users (username, email, hashed_password) VALUES ('jdoe', 'jdoe@corp.com', 'dummy_hash_2');
INSERT INTO employee_profiles (user_id, dept_id, job_title, hire_date, years_of_experience) VALUES (1, 1, 'CTO', '2020-01-01', 15);
INSERT INTO employee_profiles (user_id, dept_id, job_title, hire_date, years_of_experience) VALUES (2, 1, 'Developer', '2021-05-15', 5);
INSERT INTO projects (project_name, start_date, end_date, status, manager_id) VALUES ('Alpha Phase', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'MVP Launch', '2023-06-01');
INSERT INTO project_tasks (milestone_id, title, description, priority, assigned_user_id) VALUES (1, 'Database Schema', 'Design normalized tables', 1, 2);
INSERT INTO task_comments (task_id, comment_body) VALUES (1, 'Migration complete');
INSERT INTO project_assignments (user_id, project_id, role) VALUES (2, 1, 'Lead Developer');
INSERT INTO system_audit_logs (event_type, details) VALUES ('INIT', 'System initialized successfully');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN manager_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(5, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN author_user_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;
ALTER TABLE system_audit_logs ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE system_audit_logs ADD COLUMN request_ip VARCHAR(45);
ALTER TABLE users RENAME TO system_users;
ALTER TABLE system_users RENAME COLUMN user_id TO id;
ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE company_departments RENAME COLUMN dept_id TO id;
ALTER TABLE projects RENAME COLUMN project_id TO id;
ALTER TABLE project_tasks RENAME COLUMN task_id TO id;
ALTER TABLE project_milestones RENAME COLUMN milestone_id TO id;
ALTER TABLE task_comments RENAME COLUMN comment_id TO id;
ALTER TABLE project_assignments RENAME COLUMN assignment_id TO id;
ALTER TABLE system_audit_logs RENAME COLUMN log_id TO id;
ALTER TABLE employee_profiles RENAME COLUMN profile_id TO id;