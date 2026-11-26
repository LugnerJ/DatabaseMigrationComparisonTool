DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_grade INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    deadline DATE,
    status VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100)
);
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('dev_user', 'dev@example.com');
INSERT INTO projects (project_name, deadline, status) VALUES ('Database Migration', '2025-12-31', 'In Progress');
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Initial Schema Design', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Data Normalization', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Performance Tuning', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Security Audit', 1);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Backup Strategy', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Query Optimization', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Documentation', 4);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'API Integration', 2);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Logging Implementation', 3);
INSERT INTO project_tasks (project_id, task_description, priority) VALUES (1, 'Metrics Collection', 4);
INSERT INTO employee_profiles (user_id, dept_id, hire_date, salary_grade) VALUES (1, 1, '2023-01-01', 5);
INSERT INTO employee_profiles (user_id, dept_id, hire_date, salary_grade) VALUES (2, 1, '2023-06-01', 3);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Project Manager');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Developer');
CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON users TO app_manager;
GRANT SELECT, INSERT, UPDATE ON employee_profiles TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_manager;
GRANT SELECT ON departments TO app_worker;
GRANT SELECT ON users TO app_worker;
GRANT SELECT ON employee_profiles TO app_worker;
GRANT SELECT ON projects TO app_worker;
GRANT SELECT, UPDATE ON project_tasks TO app_worker;
GRANT SELECT ON project_assignments TO app_worker;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITHOUT TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employee_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE employee_profiles ALTER COLUMN salary_grade SET DEFAULT 1;
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('HR', 'Chicago', 100000.00, 'HR-001');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Sales', 'Austin', 300000.00, 'SL-001');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Operations', 'Seattle', 450000.00, 'OP-001');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Finance', 'New York', 600000.00, 'FN-001');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Legal', 'Washington', 200000.00, 'LG-001');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('IT', 'San Jose', 700000.00, 'IT-001');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('R&D', 'Boston', 800000.00, 'RD-001');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Customer Support', 'Denver', 150000.00, 'CS-001');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Product', 'Austin', 400000.00, 'PR-001');
INSERT INTO departments (dept_name, location, budget, internal_code) VALUES ('Executive', 'New York', 1000000.00, 'EX-001');
INSERT INTO projects (project_name, deadline, status, priority_level) VALUES ('Cloud Migration', '2026-01-01', 'Planned', 1);
INSERT INTO projects (project_name, deadline, status, priority_level) VALUES ('UI Refresh', '2025-06-01', 'Active', 2);
INSERT INTO projects (project_name, deadline, status, priority_level) VALUES ('Data Warehouse', '2025-09-01', 'Planning', 1);
INSERT INTO projects (project_name, deadline, status, priority_level) VALUES ('Compliance Review', '2025-11-01', 'On Hold', 3);
INSERT INTO projects (project_name, deadline, status, priority_level) VALUES ('Infrastructure Upgrade', '2025-12-01', 'Active', 1);
INSERT INTO projects (project_name, deadline, status, priority_level) VALUES ('Security Patching', '2025-05-01', 'Urgent', 1);
INSERT INTO projects (project_name, deadline, status, priority_level) VALUES ('Customer Portal', '2026-03-01', 'Planning', 2);
INSERT INTO projects (project_name, deadline, status, priority_level) VALUES ('Mobile App', '2026-06-01', 'Planning', 3);
INSERT INTO projects (project_name, deadline, status, priority_level) VALUES ('Internal Training', '2025-08-01', 'Active', 4);
INSERT INTO projects (project_name, deadline, status, priority_level) VALUES ('Q3 Reporting', '2025-10-01', 'Active', 2);
UPDATE projects SET status = 'Completed' WHERE project_name = 'Database Migration';
UPDATE users SET active = FALSE WHERE username = 'dev_user';
UPDATE employee_profiles SET salary_grade = 4 WHERE user_id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE project_id = 1;
UPDATE project_tasks SET estimated_hours = 20 WHERE priority = 1;
UPDATE projects SET priority_level = 1 WHERE status = 'Urgent';
UPDATE departments SET budget = budget * 1.1 WHERE dept_name = 'Engineering';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE employee_profiles SET hire_date = '2022-01-01' WHERE user_id = 2;
UPDATE project_assignments SET role_description = 'Senior Developer' WHERE user_id = 2;