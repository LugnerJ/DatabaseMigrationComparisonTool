DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    location VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    role VARCHAR(50),
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50),
    priority INTEGER,
    description TEXT,
    estimated_hours INTEGER
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100),
    contribution_percentage INTEGER
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    task_priority VARCHAR(20),
    comments TEXT,
    audit_log TEXT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget, location, manager_name) VALUES ('Engineering', 500000.00, 'Building A', 'Alice Smith');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Marketing', 250000.00, 'Building B', 'Bob Jones');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Human Resources', 100000.00, 'Building C', 'Charlie Brown');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Sales', 300000.00, 'Building D', 'Diana Prince');
INSERT INTO departments (name, budget, location, manager_name) VALUES ('Support', 150000.00, 'Building A', 'Edward Norton');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, 'Lead Developer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 90000, 'System Architect');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role) VALUES ('Sam', 'Wilson', 'sam.wilson@corp.com', 2, '2019-06-10', 70000, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role) VALUES ('Kelly', 'Brown', 'kelly.brown@corp.com', 2, '2022-09-01', 65000, 'Copywriter');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, role) VALUES ('Mike', 'Ross', 'mike.ross@corp.com', 4, '2021-11-12', 80000, 'Account Executive');

INSERT INTO projects (project_name, start_date, end_date, department_id, status, priority, description) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 'In Progress', 1, 'Migrate on-premise servers to cloud');
INSERT INTO projects (project_name, start_date, end_date, department_id, status, priority, description) VALUES ('New Website', '2023-05-01', '2023-08-01', 2, 'Planned', 2, 'Redesign corporate website');
INSERT INTO projects (project_name, start_date, end_date, department_id, status, priority, description) VALUES ('Annual Review', '2023-10-01', '2023-11-01', 3, 'Pending', 3, 'Execute annual HR employee reviews');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, task_priority) VALUES (1, 'Setup AWS environment', 1, '2023-02-01', 'High');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, task_priority) VALUES (1, 'Data Migration', 2, '2023-05-01', 'Critical');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, task_priority) VALUES (2, 'Draft wireframes', 3, '2023-06-01', 'Medium');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, task_priority) VALUES (3, 'Collect performance data', 4, '2023-10-15', 'Low');

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN estimated_hours SET DEFAULT 40;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE project_members ALTER COLUMN assignment_date SET DEFAULT CURRENT_DATE;

INSERT INTO projects (project_name, status) VALUES ('Internal Audit', 'Review');
INSERT INTO projects (project_name, status) VALUES ('Security Patch', 'Urgent');
INSERT INTO projects (project_name, status) VALUES ('Hardware Refresh', 'Planned');
INSERT INTO projects (project_name, status) VALUES ('Coffee Machine Repair', 'Low');
INSERT INTO projects (project_name, status) VALUES ('Office Expansion', 'Future');

UPDATE projects SET priority = 5 WHERE status = 'Planned';
UPDATE employees SET salary = salary * 1.05 WHERE role = 'Lead Developer';
UPDATE departments SET budget = budget + 10000 WHERE name = 'Engineering';

INSERT INTO project_tasks (task_name, project_id) VALUES ('Task 1', 1);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Task 2', 1);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Task 3', 1);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Task 4', 1);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Task 5', 1);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Task 6', 1);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Task 7', 1);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Task 8', 1);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Task 9', 1);
INSERT INTO project_tasks (task_name, project_id) VALUES ('Task 10', 1);

INSERT INTO project_members (project_id, employee_id, role_in_project) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role_in_project) VALUES (1, 2, 'Engineer');
INSERT INTO project_members (project_id, employee_id, role_in_project) VALUES (2, 3, 'Designer');
INSERT INTO project_members (project_id, employee_id, role_in_project) VALUES (2, 4, 'Writer');
INSERT INTO project_members (project_id, employee_id, role_in_project) VALUES (3, 5, 'Auditor');

SELECT COUNT(*) FROM employees;
SELECT SUM(salary) FROM employees;
SELECT AVG(salary) FROM employees;
SELECT MAX(budget) FROM departments;
SELECT MIN(budget) FROM departments;

INSERT INTO employees (first_name, last_name, email) VALUES ('Temporary', 'Staff', 'temp@corp.com');
DELETE FROM employees WHERE first_name = 'Temporary';
INSERT INTO departments (name) VALUES ('Deleted Dept');
DELETE FROM departments WHERE name = 'Deleted Dept';

SELECT * FROM projects WHERE status IN ('In Progress', 'Planned');
SELECT * FROM departments ORDER BY name ASC;
SELECT * FROM employees WHERE hire_date > '2020-01-01';
SELECT project_name, description FROM projects WHERE priority < 3;
SELECT task_name FROM project_tasks WHERE is_completed = FALSE;

UPDATE project_tasks SET audit_log = 'Processed' WHERE id = 1;
UPDATE project_tasks SET audit_log = 'Processed' WHERE id = 2;
UPDATE project_tasks SET audit_log = 'Processed' WHERE id = 3;
UPDATE project_tasks SET audit_log = 'Processed' WHERE id = 4;
UPDATE project_tasks SET audit_log = 'Processed' WHERE id = 5;

SELECT current_user;
SELECT version();