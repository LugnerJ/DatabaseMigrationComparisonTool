DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS editor_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER,
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER,
    due_date TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role_description VARCHAR(255),
    hours_allocated INTEGER
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE editor_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO manager_user;

GRANT SELECT ON departments TO editor_user;
GRANT SELECT ON employees TO editor_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO editor_user;

INSERT INTO departments (department_id, department_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (3, 'HR', 'Building C', 100000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (4, 'Sales', 'Building A', 300000.00);
INSERT INTO departments (department_id, department_name, location, budget) VALUES (5, 'IT Support', 'Building B', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, status) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 85000, 1, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, status) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-15', 72000, 2, 'Active');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_id, status) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-07-22', 65000, 3, 'Active');

INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, priority_level) VALUES (2, 'New Web Portal', '2023-06-01', '2024-06-01', 102, 2);

INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date, status) VALUES (1001, 1, 'Analyze Infrastructure', 'Deep dive into existing servers', 101, '2023-02-01 17:00:00', 'In Progress');
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date, status) VALUES (1002, 1, 'Setup Kubernetes', 'Configure cluster nodes', 101, '2023-03-01 17:00:00', 'Pending');
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, due_date, status) VALUES (1003, 2, 'Design UX', 'Create wireframes', 102, '2023-07-01 17:00:00', 'Completed');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN parent_id INTEGER;
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;
UPDATE projects SET is_confidential = TRUE WHERE project_id = 1;
UPDATE tasks SET severity_level = 5 WHERE task_id = 1001;
UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE department_id = 2;
UPDATE employees SET supervisor_id = 101 WHERE employee_id = 102;
UPDATE employees SET office_number = 'A-101' WHERE employee_id = 101;
UPDATE projects SET category = 'Infrastructure' WHERE project_id = 1;
UPDATE projects SET sponsor_name = 'Executive Board' WHERE project_id = 1;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1001;
UPDATE tasks SET verification_required = TRUE WHERE task_id = 1001;
UPDATE project_assignments SET is_lead = TRUE WHERE assignment_id = 1;
UPDATE project_assignments SET access_level = 'Admin' WHERE assignment_id = 1;
UPDATE departments SET parent_id = 1 WHERE department_id = 5;
UPDATE employees SET personal_email = 'alice.p@gmail.com' WHERE employee_id = 101;
UPDATE employees SET personal_email = 'bob.p@gmail.com' WHERE employee_id = 102;
UPDATE employees SET personal_email = 'charlie.p@gmail.com' WHERE employee_id = 103;
UPDATE projects SET budget_total = 100000.00 WHERE project_id = 1;
UPDATE projects SET budget_total = 50000.00 WHERE project_id = 2;
UPDATE tasks SET dependency_task_id = 1001 WHERE task_id = 1002;
UPDATE employees SET office_number = 'B-202' WHERE employee_id = 102;
UPDATE employees SET office_number = 'C-303' WHERE employee_id = 103;
UPDATE departments SET internal_code = 'HR-01' WHERE department_id = 3;
UPDATE departments SET internal_code = 'SAL-01' WHERE department_id = 4;
UPDATE departments SET internal_code = 'IT-01' WHERE department_id = 5;
UPDATE projects SET category = 'Web' WHERE project_id = 2;
UPDATE projects SET sponsor_name = 'Marketing Lead' WHERE project_id = 2;
UPDATE tasks SET estimated_hours = 80 WHERE task_id = 1002;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 1003;
UPDATE tasks SET verification_required = FALSE WHERE task_id = 1003;
UPDATE project_assignments SET access_level = 'ReadOnly' WHERE assignment_id = 2;
UPDATE employees SET supervisor_id = 101 WHERE employee_id = 103;
UPDATE employees SET salary = salary + 1000 WHERE salary < 70000;
UPDATE projects SET priority_level = 1 WHERE project_id = 2;
UPDATE tasks SET status = 'Completed' WHERE status = 'In Progress' AND due_date < '2023-02-01';
UPDATE departments SET location = 'Building A-Annex' WHERE department_id = 4;
UPDATE departments SET budget = budget * 1.05 WHERE budget < 200000;
UPDATE employees SET status = 'Inactive' WHERE status = 'Terminated';
UPDATE projects SET is_confidential = FALSE WHERE category = 'Web';
UPDATE tasks SET severity_level = 1 WHERE status = 'Completed';
UPDATE employees SET phone_number = '555-0000' WHERE phone_number IS NULL;
UPDATE projects SET sponsor_name = 'General Manager' WHERE sponsor_name IS NULL;
UPDATE tasks SET description = 'Update: ' || description WHERE length(description) < 50;
UPDATE departments SET department_name = UPPER(department_name);
UPDATE employees SET last_name = UPPER(last_name);
UPDATE projects SET project_name = LOWER(project_name);
UPDATE tasks SET title = INITCAP(title);
UPDATE project_assignments SET role_description = 'Junior Developer' WHERE hours_allocated < 10;
UPDATE project_assignments SET role_description = 'Senior Developer' WHERE hours_allocated >= 10;
UPDATE projects SET end_date = end_date + INTERVAL '30 days' WHERE end_date < CURRENT_DATE;
UPDATE tasks SET due_date = due_date + INTERVAL '1 day' WHERE status != 'Completed';
UPDATE employees SET salary = salary * 1.03 WHERE hire_date < '2020-01-01';
UPDATE departments SET budget = budget + 5000 WHERE department_name = 'IT SUPPORT';
UPDATE projects SET budget_total = budget_total * 1.1 WHERE project_name LIKE '%cloud%';
UPDATE tasks SET estimated_hours = estimated_hours + 5 WHERE severity_level > 3;
UPDATE employees SET status = 'Review' WHERE hire_date > '2023-01-01';
UPDATE projects SET priority_level = 3 WHERE priority_level > 3;
UPDATE departments SET location = 'Remote' WHERE department_name = 'HR';
UPDATE tasks SET status = 'Archived' WHERE due_date < '2022-01-01';
UPDATE employees SET office_number = 'N/A' WHERE office_number IS NULL;
UPDATE projects SET is_confidential = TRUE WHERE project_name LIKE '%secret%';
UPDATE tasks SET verification_required = TRUE WHERE severity_level = 5;
UPDATE project_assignments SET is_lead = FALSE WHERE access_level = 'ReadOnly';
UPDATE departments SET parent_id = 1 WHERE parent_id IS NULL AND department_id != 1;
UPDATE employees SET personal_email = 'private@provider.com' WHERE personal_email IS NULL;
UPDATE projects SET category = 'General' WHERE category IS NULL;
UPDATE tasks SET dependency_task_id = 0 WHERE dependency_task_id IS NULL;
UPDATE project_assignments SET access_level = 'Standard' WHERE access_level IS NULL;
UPDATE employees SET status = 'Active' WHERE status IS NULL;
UPDATE projects SET priority_level = 2 WHERE priority_level IS NULL;
UPDATE tasks SET status = 'Open' WHERE status IS NULL;
UPDATE departments SET internal_code = 'GEN' WHERE internal_code IS NULL;
UPDATE employees SET salary = 50000 WHERE salary < 50000;
UPDATE projects SET budget_total = 0 WHERE budget_total < 0;
UPDATE tasks SET estimated_hours = 1 WHERE estimated_hours = 0;
UPDATE project_assignments SET hours_allocated = 0 WHERE hours_allocated IS NULL;
UPDATE projects SET sponsor_name = 'External' WHERE sponsor_name IS NULL;
UPDATE tasks SET description = 'Empty' WHERE description IS NULL;
UPDATE departments SET location = 'HQ' WHERE location IS NULL;
UPDATE employees SET supervisor_id = 0 WHERE supervisor_id IS NULL;
UPDATE projects SET start_date = CURRENT_DATE WHERE start_date IS NULL;
UPDATE tasks SET due_date = CURRENT_DATE + INTERVAL '7 days' WHERE due_date IS NULL;
UPDATE project_assignments SET role_description = 'Assistant' WHERE role_description IS NULL;
UPDATE departments SET budget = 10000 WHERE budget IS NULL;
UPDATE employees SET hire_date = CURRENT_DATE WHERE hire_date IS NULL;
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '1 year' WHERE end_date IS NULL;
UPDATE tasks SET severity_level = 1 WHERE severity_level IS NULL;
UPDATE departments SET is_active = TRUE WHERE is_active IS NULL;
UPDATE projects SET is_confidential = FALSE WHERE is_confidential IS NULL;
UPDATE tasks SET verification_required = FALSE WHERE verification_required IS NULL;
UPDATE project_assignments SET is_lead = FALSE WHERE is_lead IS NULL;
UPDATE employees SET department_id = 1 WHERE department_id IS NULL;
UPDATE projects SET manager_id = 101 WHERE manager_id IS NULL;
UPDATE tasks SET project_id = 1 WHERE project_id IS NULL;
UPDATE project_assignments SET project_id = 1 WHERE project_id IS NULL;
UPDATE project_assignments SET employee_id = 101 WHERE employee_id IS NULL;
UPDATE tasks SET assigned_to = 101 WHERE assigned_to IS NULL;
UPDATE employees SET department_id = 1 WHERE department_id NOT IN (SELECT department_id FROM departments);
UPDATE projects SET manager_id = 101 WHERE manager_id NOT IN (SELECT employee_id FROM employees);
UPDATE tasks SET project_id = 1 WHERE project_id NOT IN (SELECT project_id FROM projects);
UPDATE tasks SET assigned_to = 101 WHERE assigned_to NOT IN (SELECT employee_id FROM employees);
UPDATE project_assignments SET project_id = 1 WHERE project_id NOT IN (SELECT project_id FROM projects);
UPDATE project_assignments SET employee_id = 101 WHERE employee_id NOT IN (SELECT employee_id FROM employees)