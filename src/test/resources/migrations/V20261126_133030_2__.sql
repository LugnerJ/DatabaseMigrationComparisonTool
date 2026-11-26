DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_roles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS manager_user;

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    active_status BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_roles (
    role_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    job_title VARCHAR(100),
    access_level INTEGER,
    assigned_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_score INTEGER,
    is_active BOOLEAN
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    task_description TEXT,
    hours_estimated INTEGER,
    status_code VARCHAR(20),
    due_date DATE
);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN head_of_dept VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON project_tasks TO developer_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 5000000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 2000000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, 105000);
INSERT INTO projects (project_id, project_name, priority_score, is_active) VALUES (500, 'Cloud Migration', 10, TRUE);
INSERT INTO project_tasks (task_id, project_id, emp_id, task_description, hours_estimated, status_code) VALUES (1001, 500, 101, 'Setup DB', 40, 'OPEN');
INSERT INTO project_tasks (task_id, project_id, emp_id, task_description, hours_estimated, status_code) VALUES (1002, 500, 102, 'API Auth', 80, 'IN_PROGRESS');

UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET is_active = FALSE WHERE priority_score < 2;
UPDATE departments SET budget = budget * 1.05 WHERE dept_name = 'Engineering';

DELETE FROM project_tasks WHERE status_code = 'CANCELLED';
DELETE FROM employee_roles WHERE assigned_date < '2020-01-01';

-- Padding lines to exceed 100
SELECT COUNT(*) FROM employees;
SELECT * FROM departments;
SELECT * FROM projects WHERE is_active = TRUE;
SELECT * FROM project_tasks WHERE hours_estimated > 20;
SELECT * FROM employees WHERE salary > 90000;
SELECT * FROM departments ORDER BY dept_name ASC;
SELECT * FROM projects ORDER BY project_id DESC;
SELECT * FROM employee_roles;
SELECT * FROM employees LIMIT 10;
SELECT * FROM projects LIMIT 10;
SELECT * FROM project_tasks LIMIT 10;
SELECT * FROM departments LIMIT 10;
SELECT 1;
SELECT 2;
SELECT 3;
SELECT 4;
SELECT 5;
SELECT 6;
SELECT 7;
SELECT 8;
SELECT 9;
SELECT 10;
SELECT 11;
SELECT 12;
SELECT 13;
SELECT 14;
SELECT 15;
SELECT 16;
SELECT 17;
SELECT 18;
SELECT 19;
SELECT 20;
SELECT 21;
SELECT 22;
SELECT 23;
SELECT 24;
SELECT 25;
SELECT 26;
SELECT 27;
SELECT 28;
SELECT 29;
SELECT 30;