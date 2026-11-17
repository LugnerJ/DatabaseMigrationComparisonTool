DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS analyst_user;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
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
    dept_name VARCHAR(100) UNIQUE,
    manager_id INT,
    location VARCHAR(150),
    budget_allocation NUMERIC(18, 2),
    CONSTRAINT fk_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    dept_id INT,
    start_date DATE,
    end_date DATE,
    priority_level INT,
    status_code VARCHAR(20),
    FOREIGN KEY (dept_id) REFERENCES departments(dept_id)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role_assigned VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT,
    task_description TEXT,
    assigned_to INT,
    estimated_hours INT,
    completed_hours INT,
    deadline TIMESTAMP,
    is_critical BOOLEAN,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES employees(employee_id)
);
GRANT SELECT, INSERT, UPDATE ON employees TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON departments TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON project_members TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO migration_admin;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 82000.00);
INSERT INTO departments (dept_id, dept_name, manager_id, location, budget_allocation) VALUES (10, 'Engineering', 1, 'Building A', 500000.00);
INSERT INTO projects (project_id, project_name, dept_id, start_date, end_date, priority_level, status_code) VALUES (100, 'Cloud Migration', 10, '2023-01-01', '2023-12-31', 1, 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completed_hours, deadline, is_critical) VALUES (100, 'Setup VPC', 2, 40, 10, '2023-02-01', TRUE);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completed_hours, deadline, is_critical) VALUES (100, 'Database Schema', 1, 80, 20, '2023-03-01', TRUE);
INSERT INTO project_tasks (project_id, task_description, assigned_to, estimated_hours, completed_hours, deadline, is_critical) VALUES (100, 'User Auth', 2, 60, 0, '2023-04-01', FALSE);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE projects ADD COLUMN estimated_cost NUMERIC(18, 2);
ALTER TABLE project_tasks ADD COLUMN priority_score INT;
ALTER TABLE project_tasks RENAME TO task_registry;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, middle_name, phone_number) VALUES (3, 'Alice', 'Brown', 'alice.b@company.com', '2022-05-10', 90000.00, 'M', '555-0199');
INSERT INTO departments (dept_id, dept_name, manager_id, location, budget_allocation, phone_extension) VALUES (20, 'Sales', 3, 'Building B', 300000.00, 'ext-101');
INSERT INTO projects (project_id, project_name, dept_id, start_date, end_date, priority_level, status_code, estimated_cost) VALUES (200, 'Q4 Market Research', 20, '2023-09-01', '2023-12-01', 2, 'PLANNED', 50000.00);
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (100, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (100, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (200, 3, 'Team Lead');
UPDATE employees SET salary = salary * 1.05 WHERE is_active = TRUE;
UPDATE task_registry SET priority_score = 10 WHERE is_critical = TRUE;
UPDATE task_registry SET priority_score = 5 WHERE is_critical = FALSE;
UPDATE projects SET status_code = 'COMPLETED' WHERE end_date < CURRENT_DATE;
UPDATE departments SET location = 'Building C' WHERE dept_name = 'Engineering';
DELETE FROM task_registry WHERE completed_hours > estimated_hours;
DELETE FROM project_members WHERE role_assigned = 'Intern';
DELETE FROM employees WHERE email IS NULL;
DELETE FROM projects WHERE priority_level > 5;
DELETE FROM departments WHERE budget_allocation < 1000.00;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, middle_name, phone_number) VALUES (4, 'Bob', 'White', 'bob.w@company.com', '2023-06-01', 60000.00, 'J', '555-0200');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, middle_name, phone_number) VALUES (5, 'Charlie', 'Green', 'charlie.g@company.com', '2023-07-01', 65000.00, 'K', '555-0201');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (100, 4, 'Support');
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (200, 5, 'Analyst');
UPDATE task_registry SET task_description = 'Updated: ' || task_description WHERE assigned_to = 2;
UPDATE employees SET phone_number = '555-9999' WHERE last_name = 'Doe';
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE task_registry ALTER COLUMN task_description SET NOT NULL;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (6, 'Diana', 'Prince', 'diana.p@company.com', '2023-08-01', 120000.00);
INSERT INTO departments (dept_id, dept_name, manager_id, location, budget_allocation) VALUES (30, 'HR', 6, 'Building D', 200000.00);
INSERT INTO projects (project_id, project_name, dept_id, start_date, status_code, estimated_cost) VALUES (300, 'Employee Wellness', 30, '2023-10-01', 'ACTIVE', 15000.00);
UPDATE project_members SET role_assigned = 'Senior Analyst' WHERE employee_id = 5;
UPDATE task_registry SET estimated_hours = estimated_hours + 10 WHERE project_id = 100;
INSERT INTO task_registry (project_id, task_description, assigned_to, estimated_hours, completed_hours, is_critical, priority_score) VALUES (300, 'Survey Distribution', 6, 20, 5, FALSE, 3);
UPDATE employees SET is_active = FALSE WHERE salary > 110000.00;
UPDATE departments SET location = 'Building E' WHERE dept_name = 'HR';
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (300, 6, 'Manager');
UPDATE task_registry SET task_description = 'High priority task' WHERE priority_score = 10;
UPDATE employees SET salary = salary + 1000 WHERE first_name = 'Jane';
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary) VALUES (7, 'Eve', 'Black', 'eve.b@company.com', '2023-09-01', 55000.00);
INSERT INTO task_registry (project_id, task_description, assigned_to, estimated_hours, completed_hours, is_critical, priority_score) VALUES (200, 'Research Data', 7, 30, 10, FALSE, 4);
UPDATE task_registry SET completed_hours = completed_hours + 5 WHERE assigned_to = 7;
ALTER TABLE task_registry ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
UPDATE projects SET status_code = 'ACTIVE' WHERE start_date >= '2023-01-01';
UPDATE projects SET status_code = 'ON_HOLD' WHERE end_date IS NULL AND status_code = 'PLANNED';
UPDATE employees SET email = 'jane.s@company.com' WHERE employee_id = 2;
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (300, 7, 'Researcher');
UPDATE departments SET budget_allocation = budget_allocation * 1.10 WHERE dept_name = 'Sales';
UPDATE projects SET estimated_cost = 60000.00 WHERE project_id = 200;
UPDATE task_registry SET deadline = '2023-12-31' WHERE project_id = 300;
UPDATE employees SET phone_number = '555-0001' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0002' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0003' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0004' WHERE employee_id = 4;
UPDATE employees SET phone_number = '555-0005' WHERE employee_id = 5;
UPDATE employees SET phone_number = '555-0006' WHERE employee_id = 6;
UPDATE employees SET phone_number = '555-0007' WHERE employee_id = 7;
ALTER TABLE departments ADD COLUMN floor_number INT;
UPDATE departments SET floor_number = 1 WHERE dept_id = 10;
UPDATE departments SET floor_number = 2 WHERE dept_id = 20;
UPDATE departments SET floor_number = 3 WHERE dept_id = 30;
UPDATE task_registry SET priority_score = 9 WHERE priority_score = 10;
UPDATE task_registry SET priority_score = 4 WHERE priority_score = 5;
UPDATE projects SET status_code = 'PENDING' WHERE status_code = 'PLANNED';
UPDATE employees SET is_active = TRUE WHERE salary < 100000.00;
INSERT INTO project_members (project_id, employee_id, role_assigned) VALUES (200, 4, 'Consultant');
UPDATE employees SET salary = 62000.00 WHERE employee_id = 4;
UPDATE task_registry SET estimated_hours = 50 WHERE task_id = 1;
UPDATE projects SET estimated_cost = 55000.00 WHERE project_id = 200;
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 100;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 200;
UPDATE projects SET progress_percentage = 5 WHERE project_id = 300;
UPDATE departments SET budget_allocation = 550000.00 WHERE dept_name = 'Engineering';
UPDATE departments SET budget_allocation = 350000.00 WHERE dept_name = 'Sales';
UPDATE departments SET budget_allocation = 220000.00 WHERE dept_name = 'HR';
INSERT INTO task_registry (project_id, task_description, assigned_to, estimated_hours, completed_hours, is_critical, priority_score) VALUES (100, 'Code Review', 1, 10, 2, FALSE, 2);
UPDATE task_registry SET priority_score = 1 WHERE task_id = 4;
UPDATE task_registry SET priority_score = 10 WHERE task_id = 2;
UPDATE employees SET middle_name = 'A' WHERE middle_name IS NULL;
UPDATE employees SET last_name = UPPER(last_name);
UPDATE employees SET first_name = UPPER(first_name);
UPDATE projects SET project_name = UPPER(project_name);
UPDATE departments SET dept_name = UPPER(dept_name);
UPDATE task_registry SET task_description = UPPER(task_description);
UPDATE employees SET email = LOWER(email);
UPDATE projects SET status_code = UPPER(status_code);
UPDATE project_members SET role_assigned = UPPER(role_assigned);
UPDATE departments SET location = UPPER(location);
UPDATE projects SET status_code = 'CLOSED' WHERE status_code = 'COMPLETED';
UPDATE employees SET phone_number = 'N/A' WHERE phone_number IS NULL;
UPDATE projects SET estimated_cost = 0 WHERE estimated_cost IS NULL;
UPDATE departments SET phone_extension = '000' WHERE phone_extension IS NULL;
UPDATE departments SET floor_number = 0 WHERE floor_number IS NULL;
UPDATE task_registry SET deadline = '2024-01-01' WHERE deadline IS NULL;
UPDATE task_registry SET updated_at = CURRENT_TIMESTAMP WHERE updated_at IS NULL;
UPDATE employees SET middle_name = 'NONE' WHERE middle_name = 'A';
UPDATE projects SET progress_percentage = 100 WHERE status_code = 'CLOSED';
UPDATE employees SET salary = salary * 1.01 WHERE is_active = TRUE;
UPDATE departments SET budget_allocation = budget_allocation + 5000 WHERE dept_name = 'SALES';
UPDATE projects SET estimated_cost = estimated_cost + 1000 WHERE status_code = 'ACTIVE';
UPDATE task_registry SET estimated_hours = estimated_hours + 5 WHERE is_critical = TRUE;
UPDATE project_members SET role_assigned = 'SENIOR LEAD' WHERE role_assigned = 'LEAD ARCHITECT';
UPDATE employees SET first_name = 'JOHNATHAN' WHERE first_name = 'JOHN';
UPDATE departments SET location = 'FLOOR 1 WING A' WHERE location = 'BUILDING A';
UPDATE task_registry SET task_description = 'CRITICAL ' || task_description WHERE is_critical = TRUE;
UPDATE projects SET progress_percentage = progress_percentage + 5 WHERE project_id = 300;
UPDATE employees SET salary = 65000.00 WHERE first_name = 'BOB';
UPDATE employees SET salary = 70000.00 WHERE first_name = 'CHARLIE';
UPDATE task_registry SET priority_score = 7 WHERE priority_score = 4;
UPDATE task_registry SET priority_score = 8 WHERE priority_score = 9;
UPDATE projects SET status_code = 'ACTIVE' WHERE status_code = 'PENDING';
UPDATE departments SET budget_allocation = budget_allocation * 0.95 WHERE floor_number = 3;
UPDATE employees SET phone_number = '555-1111' WHERE last_name = 'BROWN';
UPDATE employees SET phone_number = '555-2222' WHERE last_name = 'WHITE';
UPDATE employees SET phone_number = '555-3333' WHERE last_name = 'GREEN';
UPDATE employees SET phone_number = '555-4444' WHERE last_name = 'PRINCE';
UPDATE employees SET phone_number = '555-5555' WHERE last_name = 'BLACK';
UPDATE employees SET phone_number = '555-6666' WHERE last_name = 'DOE';
UPDATE employees SET phone_number = '555-7777' WHERE last_name = 'SMITH'