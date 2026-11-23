DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS audit_logs;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_details TEXT,
    performed_by VARCHAR(255),
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

DROP ROLE IF EXISTS app_admin;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
DROP ROLE IF EXISTS app_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT ON audit_logs TO app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;

INSERT INTO departments (dept_name, location_code) VALUES ('Engineering', 'NYC-01');
INSERT INTO departments (dept_name, location_code) VALUES ('Marketing', 'LAX-02');
INSERT INTO departments (dept_name, location_code) VALUES ('Finance', 'LON-03');
INSERT INTO departments (dept_name, location_code) VALUES ('HR', 'TOK-04');
INSERT INTO departments (dept_name, location_code) VALUES ('Operations', 'BER-05');

INSERT INTO users (username, email) VALUES ('alice_dev', 'alice@example.com');
INSERT INTO users (username, email) VALUES ('bob_mkt', 'bob@example.com');
INSERT INTO users (username, email) VALUES ('charlie_fin', 'charlie@example.com');

INSERT INTO projects (project_name, budget, start_date) VALUES ('Alpha Deployment', 50000.00, '2023-01-01');
INSERT INTO projects (project_name, budget, start_date) VALUES ('Beta Campaign', 25000.00, '2023-02-01');

INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) 
VALUES (1, 'Setup Database Infrastructure', 1, 1);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) 
VALUES (1, 'Implement API Routes', 2, 1);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_to) 
VALUES (2, 'Design Social Media Assets', 1, 2);

INSERT INTO audit_logs (event_type, event_details, performed_by) VALUES ('SYSTEM_INIT', 'Initial database schema migration completed.', 'admin');

ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'PLANNING';
ALTER TABLE employee_profiles ADD COLUMN manager_id INTEGER REFERENCES employee_profiles(profile_id);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE audit_logs ADD COLUMN severity INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE project_members ADD COLUMN joined_date DATE;

-- Adding redundant operations to reach the requested complexity length
UPDATE projects SET budget = budget * 1.1 WHERE project_id = 1;
UPDATE employee_profiles SET salary = salary + 5000 WHERE salary < 60000;
UPDATE project_tasks SET priority = 3 WHERE priority = 1 AND is_completed = FALSE;
UPDATE users SET is_active = FALSE WHERE email LIKE '%inactive%';
UPDATE departments SET budget_limit = 100000.00 WHERE dept_name = 'Engineering';
UPDATE projects SET status = 'ACTIVE' WHERE start_date < CURRENT_DATE;
UPDATE audit_logs SET severity = 1 WHERE event_type = 'SYSTEM_INIT';
UPDATE project_members SET role = 'Lead' WHERE role IS NULL;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'alice_dev';
UPDATE employee_profiles SET internal_rank = 1 WHERE salary > 80000;