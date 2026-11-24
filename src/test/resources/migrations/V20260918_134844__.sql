DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS analyst_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    dept_code CHAR(5) UNIQUE,
    org_level SMALLINT
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    termination_date DATE,
    years_of_service SMALLINT,
    bonus_eligible BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    dept_id INTEGER REFERENCES departments(dept_id),
    budget_allocated INTEGER,
    priority SMALLINT,
    description TEXT,
    deadline DATE,
    client_name VARCHAR(255),
    completion_percentage SMALLINT
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_date DATE,
    hours_per_week SMALLINT,
    is_lead BOOLEAN DEFAULT FALSE,
    notes TEXT
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    due_date DATE,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(emp_id),
    complexity_level SMALLINT,
    estimated_hours SMALLINT,
    actual_hours SMALLINT,
    dependency_task_id INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE,
    category VARCHAR(50),
    archived_at TIMESTAMP
);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN task_color VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(500);
ALTER TABLE employees ALTER COLUMN job_title SET DATA TYPE VARCHAR(200);
ALTER TABLE departments ALTER COLUMN dept_name SET DATA TYPE VARCHAR(300);
ALTER TABLE project_members ALTER COLUMN role_name SET DATA TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN task_name SET DATA TYPE VARCHAR(500);
INSERT INTO departments (dept_id, dept_name, location, budget, dept_code) VALUES (1, 'Engineering', 'New York', 500000.00, 'ENG01');
INSERT INTO departments (dept_id, dept_name, location, budget, dept_code) VALUES (2, 'Marketing', 'San Francisco', 300000.00, 'MKT01');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (101, 'John', 'Doe', 'john.doe@corp.com', '2020-01-01', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-05-15', 2, 85000);
INSERT INTO projects (project_id, project_name, start_date, status, dept_id) VALUES (5001, 'Cloud Migration', '2023-01-01', 'Active', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, status) VALUES (9001, 5001, 'Database Audit', 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_name, status) VALUES (9002, 5001, 'Schema Refactoring', 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_name, status) VALUES (9003, 5001, 'Load Testing', 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_name, status) VALUES (9004, 5001, 'Security Hardening', 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_name, status) VALUES (9005, 5001, 'Compliance Check', 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_name, status) VALUES (9006, 5001, 'Documentation', 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_name, status) VALUES (9007, 5001, 'Stakeholder Review', 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_name, status) VALUES (9008, 5001, 'Final Deployment', 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_name, status) VALUES (9009, 5001, 'Post-Launch Monitor', 'Pending');
INSERT INTO project_tasks (task_id, project_id, task_name, status) VALUES (9010, 5001, 'User Training', 'Pending');
UPDATE employees SET bonus_eligible = TRUE WHERE salary > 90000;
UPDATE projects SET completion_percentage = 25 WHERE status = 'Active';
UPDATE departments SET org_level = 1 WHERE dept_id = 1;
UPDATE departments SET org_level = 2 WHERE dept_id = 2;
UPDATE project_tasks SET is_milestone = TRUE WHERE task_id = 9008;
UPDATE projects SET priority = 1 WHERE project_id = 5001;
UPDATE employees SET is_manager = TRUE WHERE emp_id = 101;
UPDATE projects SET deadline = '2024-12-31' WHERE project_id = 5001;
UPDATE departments SET is_active = TRUE WHERE dept_id IN (1, 2);
UPDATE employees SET job_title = 'Senior Developer' WHERE emp_id = 101;
UPDATE employees SET job_title = 'Marketing Specialist' WHERE emp_id = 102;
UPDATE project_tasks SET category = 'Technical' WHERE project_id = 5001;
UPDATE project_tasks SET priority_label = 'High' WHERE status = 'In Progress';
UPDATE project_tasks SET priority_label = 'Medium' WHERE status = 'Pending';
UPDATE project_tasks SET is_flagged = TRUE WHERE task_id = 9002;
UPDATE projects SET client_name = 'Global Logistics' WHERE project_id = 5001;
UPDATE departments SET location = 'Austin' WHERE dept_id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET date_of_birth = '1985-06-15' WHERE emp_id = 101;
UPDATE employees SET date_of_birth = '1990-03-22' WHERE emp_id = 102;
UPDATE projects SET tags = 'infrastructure, cloud' WHERE project_id = 5001;
UPDATE departments SET building_number = 10 WHERE dept_id = 1;
UPDATE departments SET building_number = 5 WHERE dept_id = 2;
UPDATE project_tasks SET task_color = '#FF5733' WHERE task_id = 9001;
UPDATE project_tasks SET task_color = '#33FF57' WHERE task_id = 9002;
UPDATE project_tasks SET task_color = '#3357FF' WHERE task_id = 9003;
UPDATE project_tasks SET task_color = '#F333FF' WHERE task_id = 9004;
UPDATE project_tasks SET task_color = '#FFFF33' WHERE task_id = 9005;
UPDATE project_tasks SET task_color = '#33FFFF' WHERE task_id = 9006;
UPDATE project_tasks SET task_color = '#FF8C33' WHERE task_id = 9007;
UPDATE project_tasks SET task_color = '#8C33FF' WHERE task_id = 9008;
UPDATE project_tasks SET task_color = '#33FF8C' WHERE task_id = 9009;
UPDATE project_tasks SET task_color = '#FF338C' WHERE task_id = 9010;
COMMIT;