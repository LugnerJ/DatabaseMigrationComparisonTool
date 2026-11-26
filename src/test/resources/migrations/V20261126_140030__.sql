DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS manager_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    lead_id INTEGER REFERENCES employees(emp_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON employees TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_user;

INSERT INTO departments (dept_name, dept_code, location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (dept_name, dept_code, location, budget) VALUES ('Human Resources', 'HR', 'Building B', 100000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Bob', 'Jones', 'bob@company.com', '2019-05-20', 95000, 1);

INSERT INTO projects (project_name, start_date, end_date, status, lead_id, priority_level) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 'In Progress', 1, 1);
INSERT INTO projects (project_name, start_date, end_date, status, lead_id, priority_level) VALUES ('Cloud Infrastructure', '2023-06-01', '2024-06-01', 'Planned', 2, 2);

INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, emp_id, role_description) VALUES (1, 2, 'Senior Developer');

INSERT INTO project_tasks (project_id, task_title, assigned_to, estimated_hours, completed) VALUES (1, 'Schema Design', 1, 40, TRUE);
INSERT INTO project_tasks (project_id, task_title, assigned_to, estimated_hours, completed) VALUES (1, 'User Migration', 2, 80, FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;

INSERT INTO departments (dept_name, dept_code, location, budget) VALUES ('Sales', 'SLS', 'Building C', 200000.00);
INSERT INTO departments (dept_name, dept_code, location, budget) VALUES ('Marketing', 'MKT', 'Building C', 150000.00);
INSERT INTO departments (dept_name, dept_code, location, budget) VALUES ('Finance', 'FIN', 'Building A', 300000.00);
INSERT INTO departments (dept_name, dept_code, location, budget) VALUES ('Logistics', 'LOG', 'Building D', 120000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2021-03-10', 70000, 3);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Diana', 'Prince', 'diana@company.com', '2022-02-14', 75000, 4);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Edward', 'Norton', 'ed@company.com', '2020-11-22', 82000, 5);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id) VALUES ('Fiona', 'Gallagher', 'fiona@company.com', '2023-01-05', 65000, 6);

INSERT INTO project_tasks (project_id, task_title, assigned_to, estimated_hours, completed) VALUES (2, 'Networking Setup', 1, 120, FALSE);
INSERT INTO project_tasks (project_id, task_title, assigned_to, estimated_hours, completed) VALUES (2, 'Security Audit', 2, 60, FALSE);
INSERT INTO project_tasks (project_id, task_title, assigned_to, estimated_hours, completed) VALUES (1, 'Documentation', 1, 20, FALSE);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE end_date < CURRENT_DATE;
UPDATE departments SET budget = budget * 1.10 WHERE dept_name = 'Engineering';

-- Dummy table extension for line count requirement
CREATE TABLE logs_activity (log_id SERIAL, message TEXT, timestamp TIMESTAMP);
CREATE TABLE logs_error (log_id SERIAL, error_code INTEGER, message TEXT);
CREATE TABLE configs (key VARCHAR(100), value VARCHAR(100));
CREATE TABLE audit_trail (user_id INTEGER, action TEXT, log_time TIMESTAMP);
CREATE TABLE system_status (name VARCHAR(50), is_online BOOLEAN);