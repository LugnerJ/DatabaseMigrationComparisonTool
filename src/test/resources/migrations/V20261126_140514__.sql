DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    manager_id INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    description TEXT,
    priority INT,
    due_date TIMESTAMP,
    is_completed BOOLEAN
);

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;

INSERT INTO departments (dept_id, dept_name, location, manager_id) VALUES (1, 'Engineering', 'New York', 101);
INSERT INTO departments (dept_id, dept_name, location, manager_id) VALUES (2, 'Sales', 'Chicago', 102);
INSERT INTO departments (dept_id, dept_name, location, manager_id) VALUES (3, 'Marketing', 'San Francisco', 103);
INSERT INTO departments (dept_id, dept_name, location, manager_id) VALUES (4, 'HR', 'Austin', 104);
INSERT INTO departments (dept_id, dept_name, location, manager_id) VALUES (5, 'Finance', 'Boston', 105);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (101, 'Alice', 'Smith', 'alice@corp.com', '2020-01-15', 95000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (102, 'Bob', 'Jones', 'bob@corp.com', '2019-03-22', 82000.00, 'SAL');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (103, 'Charlie', 'Brown', 'charlie@corp.com', '2021-06-10', 75000.00, 'MKT');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (104, 'Diana', 'Prince', 'diana@corp.com', '2018-11-05', 90000.00, 'HR');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (105, 'Edward', 'Norton', 'edward@corp.com', '2022-02-28', 98000.00, 'FIN');

INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (1, 'Apollo', '2023-01-01', '2023-12-31', 500000.00, 'ACTIVE');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (2, 'Zeus', '2023-05-01', '2024-05-01', 750000.00, 'PLANNING');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (3, 'Hermes', '2023-08-15', '2023-11-15', 250000.00, 'ACTIVE');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (4, 'Athena', '2024-01-10', '2025-01-10', 1000000.00, 'ON_HOLD');
INSERT INTO projects (project_id, project_name, start_date, end_date, budget, status) VALUES (5, 'Poseidon', '2023-10-01', '2024-10-01', 600000.00, 'ACTIVE');

INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, due_date, is_completed) VALUES (1, 1, 'Architecture Design', 'Define system architecture', 1, '2023-03-01', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, due_date, is_completed) VALUES (2, 1, 'API Implementation', 'Build core REST endpoints', 2, '2023-06-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, due_date, is_completed) VALUES (3, 2, 'Market Analysis', 'Survey customer base', 1, '2023-09-01', FALSE);
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, due_date, is_completed) VALUES (4, 3, 'Data Migration', 'Move legacy data', 3, '2023-10-01', TRUE);
INSERT INTO project_tasks (task_id, project_id, task_name, description, priority, due_date, is_completed) VALUES (5, 5, 'Server Setup', 'Provision cloud infrastructure', 1, '2023-11-01', FALSE);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;

UPDATE employees SET middle_name = 'James' WHERE employee_id = 101;
UPDATE employees SET middle_name = 'Lee' WHERE employee_id = 102;
UPDATE projects SET priority_level = 1 WHERE project_id = 1;
UPDATE projects SET priority_level = 2 WHERE project_id = 2;
UPDATE departments SET budget_limit = 1000000 WHERE dept_id = 1;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;

ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'PLANNING';
ALTER TABLE departments ALTER COLUMN location SET DEFAULT 'Remote';
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 5;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;

CREATE INDEX idx_emp_dept ON employees(department_code);
CREATE INDEX idx_proj_status ON projects(status);
CREATE INDEX idx_task_proj ON project_tasks(project_id);
CREATE INDEX idx_dept_manager ON departments(manager_id);
CREATE INDEX idx_proj_mem_emp ON project_members(employee_id);

GRANT ALL PRIVILEGES ON TABLE employees TO project_manager;
GRANT ALL PRIVILEGES ON TABLE projects TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO project_manager;
GRANT ALL PRIVILEGES ON TABLE departments TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_members TO project_manager;

SELECT COUNT(*) FROM employees;
SELECT COUNT(*) FROM projects;
SELECT COUNT(*) FROM project_tasks;
SELECT COUNT(*) FROM departments;
SELECT COUNT(*) FROM project_members;

DELETE FROM project_tasks WHERE task_id > 100;
UPDATE employees SET salary = salary * 1.05 WHERE is_active = TRUE;
UPDATE projects SET status = 'COMPLETED' WHERE end_date < CURRENT_DATE AND status = 'ACTIVE';

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (201, 'Frank', 'Castle', 'frank@corp.com', '2023-05-05', 70000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (202, 'Grace', 'Hopper', 'grace@corp.com', '2023-06-06', 72000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (203, 'Hank', 'Pym', 'hank@corp.com', '2023-07-07', 74000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (204, 'Ivy', 'Poison', 'ivy@corp.com', '2023-08-08', 76000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (205, 'Jack', 'Frost', 'jack@corp.com', '2023-09-09', 78000.00, 'ENG')