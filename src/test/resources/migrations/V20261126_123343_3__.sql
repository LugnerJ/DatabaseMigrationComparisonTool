DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_viewer;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INT REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    salary INT,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES employees(emp_id),
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INT,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    emp_id INT REFERENCES employees(emp_id),
    role_assigned VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_identity VARCHAR(100)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT ON audit_logs TO report_viewer;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN last_audit_date TIMESTAMP;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_allocated INT;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_score INT;
ALTER TABLE project_tasks ADD COLUMN created_by VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN severity_level INT;
ALTER TABLE audit_logs ADD COLUMN request_id UUID;

INSERT INTO departments (dept_name, office_location, budget_limit, internal_code) VALUES ('Engineering', 'Floor 1', 500000, 'ENG-001');
INSERT INTO departments (dept_name, office_location, budget_limit, internal_code) VALUES ('Marketing', 'Floor 2', 250000, 'MKT-002');
INSERT INTO departments (dept_name, office_location, budget_limit, internal_code) VALUES ('HR', 'Floor 3', 100000, 'HR-003');
INSERT INTO departments (dept_name, office_location, budget_limit, internal_code) VALUES ('Finance', 'Floor 4', 300000, 'FIN-004');
INSERT INTO departments (dept_name, office_location, budget_limit, internal_code) VALUES ('Sales', 'Floor 5', 400000, 'SLS-005');

INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, '2020-01-15', 'Lead Dev');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 80000, '2021-03-22', 'Developer');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', 75000, '2022-06-10', 'Designer');

INSERT INTO projects (owner_id, project_name, start_date, status, budget_allocated) VALUES (1, 'Cloud Migration', '2023-01-01', 'In Progress', 50000);
INSERT INTO projects (owner_id, project_name, start_date, status, budget_allocated) VALUES (2, 'App Redesign', '2023-02-01', 'Planned', 30000);

INSERT INTO project_tasks (project_id, task_description, due_date, estimated_hours) VALUES (1, 'Setup environment', '2023-02-15', 20);
INSERT INTO project_tasks (project_id, task_description, due_date, estimated_hours) VALUES (1, 'Data migration', '2023-03-01', 40);
INSERT INTO project_tasks (project_id, task_description, due_date, estimated_hours) VALUES (2, 'UI drafting', '2023-03-15', 15);

INSERT INTO audit_logs (table_name, operation_type, severity_level) VALUES ('employees', 'INSERT', 1);
INSERT INTO audit_logs (table_name, operation_type, severity_level) VALUES ('projects', 'UPDATE', 2);
INSERT INTO audit_logs (table_name, operation_type, severity_level) VALUES ('project_tasks', 'INSERT', 1);

UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Lead Dev';
UPDATE projects SET status = 'Completed' WHERE status = 'In Progress' AND budget_allocated < 60000;
UPDATE departments SET budget_limit = budget_limit * 1.1 WHERE dept_name = 'Engineering';

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'New';
ALTER TABLE project_tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE audit_logs ALTER COLUMN severity_level SET DEFAULT 0;

ALTER TABLE employees ADD COLUMN full_name_index TEXT;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_members ADD COLUMN supervisor_id INT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

UPDATE employees SET full_name_index = first_name || ' ' || last_name;
UPDATE projects SET internal_notes = 'High priority project for Q1';
UPDATE departments SET contact_email = 'info@company.com';

SELECT count(*) FROM employees WHERE salary > 70000;
SELECT project_name FROM projects WHERE status = 'New';
SELECT dept_name FROM departments WHERE budget_limit > 200000;

COMMIT;