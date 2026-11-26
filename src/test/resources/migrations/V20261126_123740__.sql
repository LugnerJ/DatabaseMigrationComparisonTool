DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS admin_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    budget_allocated NUMERIC(15, 2),
    owner_dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT, UPDATE ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('HR', 'London', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Tokyo', 300000.00);

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 1, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', '2019-05-20', 95000.00, 1, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', '2021-03-10', 70000.00, 2, 'HR Specialist');

INSERT INTO projects (project_name, start_date, end_date, status, budget_allocated, owner_dept_id) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 200000.00, 1);
INSERT INTO projects (project_name, start_date, end_date, status, budget_allocated, owner_dept_id) VALUES ('Employee Portal', '2023-06-01', '2023-11-30', 'Planning', 50000.00, 2);

INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to, due_date) VALUES (1, 'Setup VPC', 1, 40, 1, '2023-02-15');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to, due_date) VALUES (1, 'Migrate DB', 1, 80, 2, '2023-03-15');
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours, assigned_to, due_date) VALUES (2, 'Design UI', 2, 20, 3, '2023-07-01');

INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 1, 'Infrastructure Lead');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (1, 2, 'Backend Architect');
INSERT INTO project_assignments (project_id, emp_id, role_description) VALUES (2, 3, 'Project Coordinator');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN status_label VARCHAR(50);

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;

UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;

UPDATE project_tasks SET status_label = 'Pending' WHERE task_id = 1;
UPDATE project_tasks SET status_label = 'Pending' WHERE task_id = 2;
UPDATE project_tasks SET status_label = 'Planned' WHERE task_id = 3;

CREATE VIEW active_projects AS SELECT project_name, status FROM projects WHERE status = 'In Progress';
CREATE VIEW high_salary_employees AS SELECT first_name, last_name, salary FROM employees WHERE salary > 80000;

ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'New';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 3;

INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Paris', 250000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Support', 'Berlin', 100000.00);

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 1;
UPDATE projects SET budget_allocated = budget_allocated * 1.10 WHERE status = 'Planning';

INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', '2022-11-01', 60000.00, 3, 'Sales Rep');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, dept_id, job_title) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', '2023-01-05', 55000.00, 3, 'Sales Rep');

UPDATE project_tasks SET status_label = 'In Progress' WHERE task_id = 1;
UPDATE project_tasks SET status_label = 'In Progress' WHERE task_id = 2;

CREATE INDEX idx_emp_dept ON employees(dept_id);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);

ALTER TABLE employees ADD COLUMN internal_id VARCHAR(20) UNIQUE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10) UNIQUE;

UPDATE departments SET internal_code = 'ENG' WHERE dept_name = 'Engineering';
UPDATE departments SET internal_code = 'HR' WHERE dept_name = 'HR';
UPDATE departments SET internal_code = 'SAL' WHERE dept_name = 'Sales';
UPDATE departments SET internal_code = 'MKT' WHERE dept_name = 'Marketing';
UPDATE departments SET internal_code = 'SUP' WHERE dept_name = 'Support';

INSERT INTO projects (project_name, start_date, status, budget_allocated) VALUES ('Annual Audit', '2024-01-01', 'Planning', 20000.00);
INSERT INTO project_tasks (project_id, task_name, priority, estimated_hours) VALUES (3, 'Collect Logs', 1, 10);

GRANT USAGE ON SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO developer_role;