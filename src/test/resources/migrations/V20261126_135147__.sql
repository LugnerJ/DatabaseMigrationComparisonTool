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
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    department_id INT REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    task_description TEXT,
    priority INT,
    due_date DATE
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_id, department_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (2, 'Marketing', 'London', 250000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (3, 'Sales', 'Tokyo', 300000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (4, 'HR', 'Berlin', 150000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (5, 'Support', 'Paris', 200000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 95000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (104, 'David', 'Davis', 'david@company.com', 65000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (105, 'Eve', 'Miller', 'eve@company.com', 70000.00);

INSERT INTO projects (project_id, project_name, department_id, status) VALUES (1, 'Alpha', 1, 'Active');
INSERT INTO projects (project_id, project_name, department_id, status) VALUES (2, 'Beta', 2, 'Planning');
INSERT INTO projects (project_id, project_name, department_id, status) VALUES (3, 'Gamma', 1, 'Completed');
INSERT INTO projects (project_id, project_name, department_id, status) VALUES (4, 'Delta', 3, 'Active');
INSERT INTO projects (project_id, project_name, department_id, status) VALUES (5, 'Epsilon', 4, 'On Hold');

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (1, 1, 101, 'Setup DB', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (2, 1, 102, 'Write API', 2);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (3, 2, 103, 'Create Ads', 1);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (4, 4, 104, 'Client Meeting', 3);
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_description, priority) VALUES (5, 5, 105, 'Compliance Audit', 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_score INT;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 105;

UPDATE departments SET manager_name = 'Sarah Johnson' WHERE department_id = 1;
UPDATE departments SET manager_name = 'Mark Wilson' WHERE department_id = 2;
UPDATE departments SET manager_name = 'Ken Tanaka' WHERE department_id = 3;
UPDATE departments SET manager_name = 'Hanna Schmidt' WHERE department_id = 4;
UPDATE departments SET manager_name = 'Pierre Dubois' WHERE department_id = 5;

UPDATE projects SET priority_score = 10 WHERE project_id = 1;
UPDATE projects SET priority_score = 8 WHERE project_id = 2;
UPDATE projects SET priority_score = 5 WHERE project_id = 3;
UPDATE projects SET priority_score = 9 WHERE project_id = 4;
UPDATE projects SET priority_score = 7 WHERE project_id = 5;

UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 3;

ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN department_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;

INSERT INTO project_members (member_id, project_id, employee_id, role, hours_allocated) VALUES (1, 1, 101, 'Lead', 40);
INSERT INTO project_members (member_id, project_id, employee_id, role, hours_allocated) VALUES (2, 1, 102, 'Developer', 30);
INSERT INTO project_members (member_id, project_id, employee_id, role, hours_allocated) VALUES (3, 2, 103, 'Designer', 20);
INSERT INTO project_members (member_id, project_id, employee_id, role, hours_allocated) VALUES (4, 4, 104, 'Sales Rep', 25);
INSERT INTO project_members (member_id, project_id, employee_id, role, hours_allocated) VALUES (5, 5, 105, 'HR Analyst', 15);

ALTER TABLE employees RENAME COLUMN first_name TO given_name;
ALTER TABLE employees RENAME COLUMN last_name TO family_name;
ALTER TABLE departments RENAME COLUMN department_name TO name;
ALTER TABLE projects RENAME COLUMN project_name TO name;
ALTER TABLE project_tasks RENAME COLUMN task_description TO description;