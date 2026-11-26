DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS report_generator;
DROP USER IF EXISTS project_manager;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employee_profiles (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    years_experience INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    title VARCHAR(255),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employee_profiles(emp_id),
    role_description TEXT,
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employee_profiles(emp_id),
    due_date TIMESTAMP,
    complexity_score INTEGER,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    table_affected VARCHAR(100),
    record_id INTEGER,
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_identity VARCHAR(100)
);
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO report_generator;
GRANT SELECT ON employee_profiles TO report_generator;
GRANT SELECT ON projects TO report_generator;
GRANT SELECT ON project_tasks TO report_generator;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 400000.00, 'Building E');
INSERT INTO employee_profiles (dept_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, 'Lead Developer');
INSERT INTO employee_profiles (dept_id, first_name, last_name, email, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 85000, 'Backend Dev');
INSERT INTO employee_profiles (dept_id, first_name, last_name, email, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 70000, 'Marketing Lead');
INSERT INTO employee_profiles (dept_id, first_name, last_name, email, salary, job_title) VALUES (3, 'Diana', 'Prince', 'diana@company.com', 75000, 'HR Manager');
INSERT INTO employee_profiles (dept_id, first_name, last_name, email, salary, job_title) VALUES (4, 'Eve', 'Adams', 'eve@company.com', 90000, 'Financial Analyst');
INSERT INTO projects (dept_id, title, description, status, priority_level) VALUES (1, 'System Migration', 'Move to cloud', 'In Progress', 1);
INSERT INTO projects (dept_id, title, description, status, priority_level) VALUES (2, 'Ad Campaign', 'New launch', 'Planned', 2);
INSERT INTO projects (dept_id, title, description, status, priority_level) VALUES (4, 'Fiscal Audit', 'Yearly review', 'Active', 1);
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score, completion_percentage) VALUES (1, 'Setup DB', 1, 5, 100);
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score, completion_percentage) VALUES (1, 'API Design', 2, 8, 50);
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score, completion_percentage) VALUES (2, 'Social Media Post', 3, 3, 10);
INSERT INTO project_tasks (project_id, title, assigned_to, complexity_score, completion_percentage) VALUES (3, 'Report Gen', 5, 7, 0);
INSERT INTO audit_logs (action_type, table_affected, record_id, user_identity) VALUES ('INSERT', 'projects', 1, 'admin');
INSERT INTO audit_logs (action_type, table_affected, record_id, user_identity) VALUES ('INSERT', 'projects', 2, 'admin');
INSERT INTO audit_logs (action_type, table_affected, record_id, user_identity) VALUES ('INSERT', 'projects', 3, 'admin');
INSERT INTO audit_logs (action_type, table_affected, record_id, user_identity) VALUES ('INSERT', 'departments', 1, 'admin');
INSERT INTO audit_logs (action_type, table_affected, record_id, user_identity) VALUES ('INSERT', 'departments', 2, 'admin');
INSERT INTO audit_logs (action_type, table_affected, record_id, user_identity) VALUES ('INSERT', 'departments', 3, 'admin');
INSERT INTO audit_logs (action_type, table_affected, record_id, user_identity) VALUES ('INSERT', 'departments', 4, 'admin');
INSERT INTO audit_logs (action_type, table_affected, record_id, user_identity) VALUES ('INSERT', 'departments', 5, 'admin');
ALTER TABLE employee_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN is_blocking BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE employee_profiles ADD COLUMN office_number VARCHAR(10);
UPDATE departments SET contact_email = 'engineering@company.com' WHERE name = 'Engineering';
UPDATE departments SET contact_email = 'marketing@company.com' WHERE name = 'Marketing';
UPDATE departments SET contact_email = 'hr@company.com' WHERE name = 'Human Resources';
UPDATE departments SET contact_email = 'finance@company.com' WHERE name = 'Finance';
UPDATE departments SET contact_email = 'ops@company.com' WHERE name = 'Operations';
UPDATE projects SET budget_estimate = 50000.00 WHERE title = 'System Migration';
UPDATE projects SET budget_estimate = 20000.00 WHERE title = 'Ad Campaign';
UPDATE projects SET budget_estimate = 10000.00 WHERE title = 'Fiscal Audit';
UPDATE employee_profiles SET internal_id = 'E001' WHERE first_name = 'Alice';
UPDATE employee_profiles SET internal_id = 'E002' WHERE first_name = 'Bob';
UPDATE employee_profiles SET internal_id = 'E003' WHERE first_name = 'Charlie';
UPDATE employee_profiles SET internal_id = 'E004' WHERE first_name = 'Diana';
UPDATE employee_profiles SET internal_id = 'E005' WHERE first_name = 'Eve';
UPDATE project_tasks SET priority_label = 'High' WHERE complexity_score > 6;
UPDATE project_tasks SET priority_label = 'Medium' WHERE complexity_score BETWEEN 4 AND 6;
UPDATE project_tasks SET priority_label = 'Low' WHERE complexity_score < 4;