DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(20)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON employees TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON tasks TO analyst_role;
GRANT SELECT ON tasks TO intern_user;

INSERT INTO departments (department_id, department_name, budget, location) VALUES (1, 'Engineering', 500000, 'Building A');
INSERT INTO departments (department_id, department_name, budget, location) VALUES (2, 'HR', 100000, 'Building B');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (1, 'John', 'Doe', 'john@company.com', '2020-01-01', 1, 80000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary) VALUES (2, 'Jane', 'Smith', 'jane@company.com', '2021-05-15', 1, 85000);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status) VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO tasks (task_id, project_id, assigned_to, title, priority, due_date) VALUES (1, 1, 1, 'Schema Design', 1, '2023-06-01');
INSERT INTO tasks (task_id, project_id, assigned_to, title, priority, due_date) VALUES (2, 1, 2, 'Data Extraction', 2, '2023-07-01');
INSERT INTO task_comments (comment_id, task_id, author_id, content, created_at) VALUES (1, 1, 2, 'Reviewing the ERD', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (1, 1, 1, 'Lead Architect');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description) VALUES (2, 1, 2, 'Data Analyst');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

INSERT INTO departments (department_id, department_name, budget, location, internal_code, manager_name) VALUES (3, 'Finance', 200000, 'Building C', 'FIN-01', 'Bob');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, phone_number, address) VALUES (3, 'Alice', 'Brown', 'alice@company.com', '2022-03-01', 2, 70000, '555-0101', '123 Maple St');
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, status, project_manager_id) VALUES (2, 'Audit Report', '2023-08-01', '2023-09-01', 3, 'Planned', 3);
INSERT INTO tasks (task_id, project_id, assigned_to, title, priority, due_date, estimated_hours, actual_hours) VALUES (3, 2, 3, 'Compliance check', 3, '2023-08-15', 40, 10);
INSERT INTO task_comments (comment_id, task_id, author_id, content, created_at, is_flagged) VALUES (2, 3, 3, 'Initial audit pass', CURRENT_TIMESTAMP, FALSE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, start_date, end_date) VALUES (3, 2, 3, 'Auditor', '2023-08-01', '2023-09-01');

ALTER TABLE departments RENAME COLUMN manager_name TO lead_person;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects RENAME TO corporate_projects;
ALTER TABLE tasks RENAME TO project_tasks;
ALTER TABLE task_comments RENAME TO activity_log;
ALTER TABLE project_assignments RENAME TO assignment_records;

UPDATE departments SET location = 'Building D' WHERE department_id = 1;
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE corporate_projects SET status = 'Completed' WHERE status = 'In Progress' AND end_date < CURRENT_DATE;
UPDATE project_tasks SET actual_hours = 50 WHERE actual_hours IS NULL;
UPDATE activity_log SET is_flagged = TRUE WHERE content LIKE '%critical%';
UPDATE assignment_records SET end_date = CURRENT_DATE WHERE end_date IS NULL;

INSERT INTO departments (department_id, department_name, budget, location, internal_code, lead_person) VALUES (4, 'IT Support', 150000, 'Building E', 'IT-01', 'Charlie');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, salary, phone_number, address) VALUES (4, 'David', 'Wilson', 'david@company.com', '2023-01-01', 4, 60000, '555-0202', '456 Oak St');
INSERT INTO corporate_projects (project_id, project_name, start_date, end_date, department_id, status, project_manager_id) VALUES (3, 'System Upgrade', '2023-10-01', '2023-11-01', 4, 'Planned', 4);
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, priority, due_date, estimated_hours, actual_hours) VALUES (4, 3, 4, 'Hardware refresh', 2, '2023-10-15', 20, 0);
INSERT INTO activity_log (comment_id, task_id, author_id, content, created_at, is_flagged) VALUES (3, 4, 4, 'Need to order cables', CURRENT_TIMESTAMP, FALSE);
INSERT INTO assignment_records (assignment_id, project_id, employee_id, role_description, start_date, end_date) VALUES (4, 3, 4, 'Technician', '2023-10-01', '2023-11-01');

ALTER TABLE activity_log ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE corporate_projects ALTER COLUMN status SET NOT NULL;
ALTER TABLE assignment_records ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE corporate_projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE assignment_records ALTER COLUMN employee_id SET NOT NULL;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE corporate_projects ADD COLUMN total_budget NUMERIC(15,2);
ALTER TABLE project_tasks ADD COLUMN description_text TEXT;
ALTER TABLE activity_log ADD COLUMN update_notes TEXT;
ALTER TABLE assignment_records ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE departments RENAME COLUMN internal_code TO code_ref;
ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;
ALTER TABLE corporate_projects RENAME COLUMN project_manager_id TO owner_id;
ALTER TABLE project_tasks RENAME COLUMN priority TO task_priority;
ALTER TABLE activity_log RENAME COLUMN content TO log_body;
ALTER TABLE assignment_records RENAME COLUMN role_description TO job_title;
ALTER TABLE departments ALTER COLUMN lead_person SET DATA TYPE VARCHAR(150);
ALTER TABLE employees ALTER COLUMN email SET DATA TYPE VARCHAR(150);
ALTER TABLE corporate_projects ALTER COLUMN project_name SET DATA TYPE VARCHAR(250);
ALTER TABLE project_tasks ALTER COLUMN title SET DATA TYPE VARCHAR(300);
ALTER TABLE activity_log ALTER COLUMN log_body SET DATA TYPE VARCHAR(1000);
ALTER TABLE assignment_records ALTER COLUMN job_title SET DATA TYPE VARCHAR(150);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE corporate_projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE activity_log ADD COLUMN editor_id INTEGER;
ALTER TABLE assignment_records ADD COLUMN work_load_percent INTEGER;