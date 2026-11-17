DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS temp_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    hours_worked INTEGER,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER temp_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON project_tasks TO manager_role;
GRANT SELECT ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_role;

GRANT manager_role TO temp_user;

INSERT INTO departments (department_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (department_id, name, location, budget) VALUES (2, 'Marketing', 'London', 250000);
INSERT INTO departments (department_id, name, location, budget) VALUES (3, 'HR', 'Berlin', 150000);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-10', 95000, 'Lead Dev');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-15', 85000, 'Junior Dev');
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-06-20', 70000, 'Marketing Specialist');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, department_id) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, department_id) VALUES (502, 'Brand Refresh', '2023-05-01', '2023-11-01', 'Planned', 2);

INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, estimated_hours) VALUES (1001, 501, 'Setup VPC', 'Configure Virtual Private Cloud infrastructure', 1, 40);
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, estimated_hours) VALUES (1002, 501, 'Data Migration', 'Migrate production databases to AWS', 2, 120);
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, estimated_hours) VALUES (1003, 502, 'Logo Design', 'Update corporate logo and assets', 3, 20);

INSERT INTO project_assignments (assignment_id, employee_id, task_id, hours_worked) VALUES (1, 101, 1001, 35);
INSERT INTO project_assignments (assignment_id, employee_id, task_id, hours_worked) VALUES (2, 102, 1001, 40);
INSERT INTO project_assignments (assignment_id, employee_id, task_id, hours_worked) VALUES (3, 101, 1002, 10);

ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN assigned_manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN approved_by_manager BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN comment TEXT;
ALTER TABLE project_assignments ADD COLUMN submission_date DATE;

UPDATE departments SET internal_code = 'ENG01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT01' WHERE department_id = 2;
UPDATE departments SET internal_code = 'HR01' WHERE department_id = 3;

UPDATE employees SET manager_id = 101 WHERE employee_id = 102;

UPDATE projects SET priority_level = 1, is_confidential = TRUE WHERE project_id = 501;

UPDATE project_tasks SET is_completed = FALSE WHERE task_id = 1001;

UPDATE project_assignments SET approved_by_manager = TRUE WHERE assignment_id = 1;

ALTER TABLE employees RENAME COLUMN salary TO base_salary;
ALTER TABLE projects RENAME COLUMN project_name TO title;

ALTER TABLE departments RENAME COLUMN name TO dept_name;

UPDATE departments SET dept_name = 'Software Engineering' WHERE department_id = 1;

DELETE FROM project_assignments WHERE hours_worked < 5;

SELECT dept_name FROM departments WHERE budget > 200000;

SELECT first_name, last_name FROM employees WHERE department_id = 1;

SELECT title FROM projects WHERE status = 'In Progress';

SELECT task_name FROM project_tasks WHERE priority < 2;

SELECT count(*) FROM employees;

SELECT sum(base_salary) FROM employees;

SELECT avg(hours_worked) FROM project_assignments;

SELECT * FROM departments ORDER BY budget DESC;

SELECT * FROM employees ORDER BY last_name ASC;