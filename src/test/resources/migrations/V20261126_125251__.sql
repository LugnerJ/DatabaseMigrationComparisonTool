DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS employee_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    proj_id SERIAL PRIMARY KEY,
    proj_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20) DEFAULT 'pending'
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    assignment_date TIMESTAMP WITH TIME ZONE
);

CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO employee_user;
GRANT SELECT ON employees TO employee_user;
GRANT SELECT ON projects TO employee_user;
GRANT SELECT ON project_tasks TO employee_user;
GRANT SELECT ON project_assignments TO employee_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'London', 250000);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'Berlin', 150000);

INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@corp.com', 1, 95000, 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@corp.com', 1, 85000, 'Dev');
INSERT INTO employees (first_name, last_name, email, dept_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@corp.com', 2, 70000, 'Manager');

INSERT INTO projects (proj_name, start_date, end_date, priority_level) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (proj_name, start_date, end_date, priority_level) VALUES ('Website Redesign', '2023-06-01', '2023-09-01', 2);

INSERT INTO project_tasks (proj_id, task_description, assigned_to, status) VALUES (1, 'Setup CI/CD', 1, 'in_progress');
INSERT INTO project_tasks (proj_id, task_description, assigned_to, status) VALUES (1, 'Database Schema', 2, 'completed');
INSERT INTO project_tasks (proj_id, task_description, assigned_to, status) VALUES (2, 'Design UI', 3, 'pending');

INSERT INTO project_assignments (proj_id, emp_id, role_description, assignment_date) VALUES (1, 1, 'Lead Engineer', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (proj_id, emp_id, role_description, assignment_date) VALUES (1, 2, 'Backend Developer', CURRENT_TIMESTAMP);
INSERT INTO project_assignments (proj_id, emp_id, role_description, assignment_date) VALUES (2, 3, 'Marketing Coordinator', CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_level VARCHAR(20);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE project_tasks ALTER COLUMN priority_value SET DEFAULT 3;

UPDATE employees SET middle_name = 'J' WHERE first_name = 'Alice';
UPDATE projects SET client_name = 'Alpha Corp' WHERE proj_name = 'Cloud Migration';
UPDATE departments SET internal_code = 'ENG01' WHERE dept_name = 'Engineering';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_description = 'Setup CI/CD';
UPDATE project_assignments SET skill_level = 'Expert' WHERE role_description = 'Lead Engineer';

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(20),
    executed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (table_name, operation_type) VALUES ('employees', 'INSERT');
INSERT INTO audit_log (table_name, operation_type) VALUES ('projects', 'INSERT');

ALTER TABLE audit_log ADD COLUMN user_executor VARCHAR(50);
ALTER TABLE audit_log ADD COLUMN detail_text TEXT;
ALTER TABLE audit_log ALTER COLUMN operation_type SET DEFAULT 'UPDATE';

UPDATE audit_log SET user_executor = 'admin', detail_text = 'Initial Migration Run';