DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_assets;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_user;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INT REFERENCES employees(employee_id)
);
CREATE TABLE department_assets (
    asset_id INT PRIMARY KEY,
    asset_name VARCHAR(100),
    dept_id INT REFERENCES departments(dept_id),
    purchase_date DATE,
    value NUMERIC(15, 2)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    dept_id INT REFERENCES departments(dept_id)
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_name VARCHAR(50)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    due_date DATE,
    assigned_to INT REFERENCES employees(employee_id)
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE employees TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE department_assets TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;
GRANT SELECT ON TABLE employees TO report_user;
GRANT SELECT ON TABLE departments TO report_user;
GRANT SELECT ON TABLE department_assets TO report_user;
GRANT SELECT ON TABLE projects TO report_user;
GRANT SELECT ON TABLE project_members TO report_user;
GRANT SELECT ON TABLE project_tasks TO report_user;
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 85000.00);
INSERT INTO departments (dept_id, dept_name, budget, manager_id) VALUES (101, 'Engineering', 500000.00, 1);
INSERT INTO projects (project_id, project_name, budget, dept_id) VALUES (1, 'Cloud Migration', 100000.00, 101);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (1001, 1, 'Setup environment', 1, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to) VALUES (1002, 1, 'Database audit', 2, 1);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
UPDATE projects SET status = 'IN_PROGRESS' WHERE project_id = 1;
UPDATE employees SET salary = salary * 1.05 WHERE is_active = TRUE;
DELETE FROM project_tasks WHERE priority > 5;
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (3, 'Alice', 'Johnson', 'alice.j@corp.com', 92000.00);
INSERT INTO departments (dept_id, dept_name, budget, manager_id) VALUES (102, 'Marketing', 200000.00, 3);
INSERT INTO projects (project_id, project_name, budget, dept_id, status) VALUES (2, 'Campaign Alpha', 50000.00, 102, 'PLANNING');
INSERT INTO project_members (member_id, project_id, employee_id, role_name) VALUES (1, 1, 2, 'Lead Developer');
INSERT INTO project_members (member_id, project_id, employee_id, role_name) VALUES (2, 2, 3, 'Project Manager');
INSERT INTO department_assets (asset_id, asset_name, dept_id, value) VALUES (501, 'Workstation-01', 101, 1200.00);
INSERT INTO department_assets (asset_id, asset_name, dept_id, value) VALUES (502, 'Server-Node-A', 101, 5000.00);
INSERT INTO department_assets (asset_id, asset_name, dept_id, value) VALUES (503, 'Office Chair', 102, 250.00);
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 1001;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1002;
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (4, 'Bob', 'Brown', 'bob.b@corp.com', 60000.00);
INSERT INTO project_members (member_id, project_id, employee_id, role_name) VALUES (3, 1, 4, 'Analyst');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, estimated_hours) VALUES (1003, 1, 'Data Cleanup', 3, 4, 15);
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 101;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 102;
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, estimated_hours) VALUES (1004, 2, 'Market Analysis', 1, 3, 30);
UPDATE projects SET status = 'COMPLETED' WHERE project_id = 1 AND budget < 200000;
DELETE FROM department_assets WHERE value < 100;
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (5, 'Charlie', 'Davis', 'charlie.d@corp.com', 71000.00);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, estimated_hours) VALUES (1005, 2, 'Ad Copywriting', 2, 5, 25);
ALTER TABLE employees ALTER COLUMN salary TYPE NUMERIC(18, 2);
ALTER TABLE departments ALTER COLUMN budget TYPE NUMERIC(18, 2);
ALTER TABLE projects ALTER COLUMN budget TYPE NUMERIC(18, 2);
ALTER TABLE department_assets ALTER COLUMN value TYPE NUMERIC(18, 2);
UPDATE employees SET middle_name = 'Middle' WHERE employee_id < 3;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 5;
INSERT INTO project_members (member_id, project_id, employee_id, role_name) VALUES (4, 2, 5, 'Copywriter');
UPDATE projects SET status = 'ACTIVE' WHERE status = 'PLANNING';
INSERT INTO department_assets (asset_id, asset_name, dept_id, value) VALUES (504, 'Monitor 27in', 101, 350.00);
INSERT INTO department_assets (asset_id, asset_name, dept_id, value) VALUES (505, 'Monitor 27in', 101, 350.00);
UPDATE project_tasks SET priority = 1 WHERE priority IS NULL;
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, estimated_hours) VALUES (1006, 1, 'Bug Fixes', 1, 2, 10);
UPDATE employees SET is_active = FALSE WHERE employee_id = 4;
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (6, 'Diana', 'Evans', 'diana.e@corp.com', 95000.00);
INSERT INTO project_members (member_id, project_id, employee_id, role_name) VALUES (5, 1, 6, 'Architect');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, estimated_hours) VALUES (1007, 1, 'Architecture Review', 1, 6, 20);
UPDATE projects SET budget = budget + 5000 WHERE project_id = 2;
INSERT INTO department_assets (asset_id, asset_name, dept_id, value) VALUES (506, 'Laptop Pro', 102, 2200.00);
UPDATE employees SET phone_number = '555-0106' WHERE employee_id = 6;
UPDATE department_assets SET value = value * 1.1 WHERE dept_id = 101;
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, estimated_hours) VALUES (1008, 2, 'Budget Review', 2, 3, 5);
UPDATE employees SET salary = salary + 1000 WHERE salary < 80000;
INSERT INTO project_members (member_id, project_id, employee_id, role_name) VALUES (6, 2, 4, 'Consultant');
UPDATE project_tasks SET priority = 3 WHERE estimated_hours > 25;
UPDATE project_tasks SET priority = 2 WHERE estimated_hours BETWEEN 10 AND 25;
UPDATE project_tasks SET priority = 1 WHERE estimated_hours < 10;
INSERT INTO department_assets (asset_id, asset_name, dept_id, value) VALUES (507, 'Laptop Air', 101, 1500.00);
UPDATE projects SET status = 'ON_HOLD' WHERE project_name = 'Cloud Migration';
UPDATE employees SET middle_name = 'X' WHERE middle_name IS NULL;
DELETE FROM project_members WHERE role_name = 'Consultant';
UPDATE projects SET status = 'ACTIVE' WHERE status = 'ON_HOLD';
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, estimated_hours) VALUES (1009, 2, 'Final Report', 1, 3, 10);
UPDATE departments SET budget = budget - 1000 WHERE dept_name = 'Engineering';
UPDATE employees SET salary = salary * 1.02 WHERE salary > 90000;
INSERT INTO department_assets (asset_id, asset_name, dept_id, value) VALUES (508, 'Mouse', 102, 50.00);
UPDATE projects SET budget = budget - 500 WHERE status = 'COMPLETED';
UPDATE employees SET is_active = TRUE WHERE employee_id = 4;
UPDATE project_tasks SET estimated_hours = estimated_hours + 5 WHERE priority = 1;
UPDATE projects SET status = 'ARCHIVED' WHERE status = 'COMPLETED' AND project_id = 1;
UPDATE department_assets SET value = value * 0.95 WHERE asset_name LIKE 'Monitor%';
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, estimated_hours) VALUES (1010, 2, 'Archive data', 1, 5, 5);
UPDATE employees SET phone_number = '555-0000' WHERE phone_number IS NULL;
INSERT INTO department_assets (asset_id, asset_name, dept_id, value) VALUES (509, 'Keyboard', 102, 75.00);
UPDATE employees SET salary = salary + 500 WHERE last_name = 'Smith';
UPDATE projects SET budget = budget + 10000 WHERE project_name = 'Campaign Alpha';
UPDATE employees SET middle_name = 'Y' WHERE first_name = 'Diana';
UPDATE project_tasks SET task_description = 'Updated: ' || task_description WHERE estimated_hours > 20;
INSERT INTO department_assets (asset_id, asset_name, dept_id, value) VALUES (510, 'Router', 101, 800.00)