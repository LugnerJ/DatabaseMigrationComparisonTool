DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary INT
);
CREATE TABLE projects (
    proj_id INT PRIMARY KEY,
    proj_name VARCHAR(255),
    status VARCHAR(50),
    start_date DATE,
    end_date DATE
);
CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    proj_id INT REFERENCES projects(proj_id),
    title VARCHAR(255),
    priority INT,
    due_date DATE
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    proj_id INT REFERENCES projects(proj_id),
    role_name VARCHAR(100),
    hours_allocated INT
);
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO admin_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE tasks ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN assigned_at TIMESTAMP;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-15', 80000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 2, '2021-03-22', 75000);
INSERT INTO projects (proj_id, proj_name, status, start_date, end_date) VALUES (500, 'Cloud Migration', 'Active', '2023-01-01', '2023-12-31');
INSERT INTO projects (proj_id, proj_name, status, start_date, end_date) VALUES (501, 'Brand Refresh', 'Planned', '2023-06-01', '2023-09-01');
INSERT INTO tasks (task_id, proj_id, title, priority, due_date) VALUES (1000, 500, 'Setup Server', 1, '2023-02-01');
INSERT INTO tasks (task_id, proj_id, title, priority, due_date) VALUES (1001, 500, 'Data Migration', 2, '2023-05-01');
INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role_name, hours_allocated) VALUES (9000, 101, 500, 'Lead Architect', 400);
INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role_name, hours_allocated) VALUES (9001, 102, 501, 'Designer', 200);
UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET status = 'Completed' WHERE proj_id = 500 AND status = 'Active';
UPDATE departments SET budget = budget * 1.1 WHERE dept_name = 'Marketing';
UPDATE tasks SET priority = 3 WHERE priority = 1;
UPDATE project_assignments SET hours_allocated = hours_allocated + 50 WHERE role_name = 'Designer';
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE projects SET client_name = 'Acme Corp' WHERE proj_id = 500;
UPDATE projects SET client_name = 'Globex' WHERE proj_id = 501;
UPDATE tasks SET description = 'Initial server configuration' WHERE task_id = 1000;
UPDATE tasks SET description = 'Migrate database records' WHERE task_id = 1001;
UPDATE departments SET division = 'Operations' WHERE dept_id = 1;
UPDATE departments SET division = 'Sales' WHERE dept_id = 2;
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', 1, '2022-07-10', 85000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'Bob', 'White', 'bwhite@corp.com', 2, '2022-08-15', 70000);
INSERT INTO projects (proj_id, proj_name, status, start_date, end_date) VALUES (502, 'Internal Audit', 'Active', '2023-10-01', '2023-11-01');
INSERT INTO tasks (task_id, proj_id, title, priority, due_date) VALUES (1002, 502, 'Review logs', 1, '2023-10-15');
INSERT INTO project_assignments (assignment_id, emp_id, proj_id, role_name, hours_allocated) VALUES (9002, 103, 502, 'Auditor', 150);
UPDATE employees SET salary = 90000 WHERE emp_id = 103;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 1000;
UPDATE tasks SET estimated_hours = 100 WHERE task_id = 1001;
UPDATE tasks SET estimated_hours = 50 WHERE task_id = 1002;
UPDATE departments SET manager_id = 101 WHERE dept_id = 1;
UPDATE departments SET manager_id = 102 WHERE dept_id = 2;
UPDATE project_assignments SET assigned_at = CURRENT_TIMESTAMP WHERE assignment_id = 9000;
UPDATE project_assignments SET assigned_at = CURRENT_TIMESTAMP WHERE assignment_id = 9001;
UPDATE project_assignments SET assigned_at = CURRENT_TIMESTAMP WHERE assignment_id = 9002;
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Charlie', 'Green', 'cgreen@corp.com', 1, '2023-01-05', 60000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (106, 'Diana', 'Blue', 'dblue@corp.com', 2, '2023-02-10', 65000);
UPDATE employees SET office_room = '101A' WHERE emp_id = 101;
UPDATE employees SET office_room = '101B' WHERE emp_id = 103;
UPDATE employees SET office_room = '202A' WHERE emp_id = 102;
UPDATE employees SET office_room = '202B' WHERE emp_id = 104;
UPDATE employees SET office_room = '105C' WHERE emp_id = 105;
UPDATE employees SET office_room = '206D' WHERE emp_id = 106;
UPDATE projects SET priority_level = 1 WHERE proj_id = 500;
UPDATE projects SET priority_level = 2 WHERE proj_id = 501;
UPDATE projects SET priority_level = 3 WHERE proj_id = 502;
INSERT INTO tasks (task_id, proj_id, title, priority, due_date, description, estimated_hours) VALUES (1003, 501, 'Design Layout', 1, '2023-07-01', 'Create brand mockup', 30);
UPDATE departments SET budget = 600000 WHERE dept_id = 1;
UPDATE departments SET budget = 300000 WHERE dept_id = 2;
UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 2;
UPDATE tasks SET priority = 2 WHERE title = 'Review logs';
UPDATE projects SET status = 'Archived' WHERE proj_name = 'Cloud Migration';
UPDATE project_assignments SET hours_allocated = 500 WHERE assignment_id = 9000;
UPDATE employees SET email = 'j.doe@corp.com' WHERE emp_id = 101;
UPDATE employees SET email = 'j.smith@corp.com' WHERE emp_id = 102;
UPDATE projects SET client_name = 'New Ventures' WHERE proj_id = 501;
UPDATE tasks SET description = 'Update client dashboard' WHERE task_id = 1003;
UPDATE departments SET location = 'Building C' WHERE dept_id = 1;
UPDATE departments SET location = 'Building D' WHERE dept_id = 2;
UPDATE employees SET hire_date = '2020-01-20' WHERE emp_id = 101;
UPDATE employees SET hire_date = '2021-03-25' WHERE emp_id = 102;
UPDATE projects SET start_date = '2023-01-10' WHERE proj_id = 500;
UPDATE tasks SET due_date = '2023-02-15' WHERE task_id = 1000;
UPDATE project_assignments SET role_name = 'Senior Architect' WHERE assignment_id = 9000;
UPDATE employees SET salary = 95000 WHERE emp_id = 103;
UPDATE departments SET budget = 650000 WHERE dept_id = 1;
UPDATE departments SET budget = 350000 WHERE dept_id = 2;
UPDATE projects SET client_name = 'Global Logistics' WHERE proj_id = 502;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1003;
UPDATE employees SET office_room = '102A' WHERE emp_id = 101;
UPDATE employees SET office_room = '203B' WHERE emp_id = 102;
UPDATE projects SET priority_level = 5 WHERE proj_id = 500;
UPDATE projects SET priority_level = 4 WHERE proj_id = 501;
UPDATE projects SET priority_level = 3 WHERE proj_id = 502;
UPDATE tasks SET priority = 4 WHERE task_id = 1000;
UPDATE tasks SET priority = 5 WHERE task_id = 1001;
UPDATE tasks SET priority = 1 WHERE task_id = 1002;
UPDATE project_assignments SET hours_allocated = 550 WHERE assignment_id = 9000;
UPDATE employees SET phone_number = '555-0001' WHERE emp_id = 105;
UPDATE employees SET phone_number = '555-0002' WHERE emp_id = 106;
UPDATE departments SET division = 'Research' WHERE dept_id = 1;
UPDATE departments SET division = 'Public Relations' WHERE dept_id = 2;
UPDATE tasks SET description = 'Refactor legacy code' WHERE task_id = 1000;
UPDATE tasks SET description = 'Optimize SQL queries' WHERE task_id = 1001;
UPDATE tasks SET description = 'Clean up audit trails' WHERE task_id = 1002;
UPDATE employees SET email = 'charlie.green@corp.com' WHERE emp_id = 105;
UPDATE employees SET email = 'diana.blue@corp.com' WHERE emp_id = 106;
UPDATE projects SET status = 'In Progress' WHERE proj_id = 501;
UPDATE projects SET status = 'Completed' WHERE proj_id = 502;
UPDATE departments SET location = 'HQ Wing 1' WHERE dept_id = 1;
UPDATE departments SET location = 'HQ Wing 2' WHERE dept_id = 2;
UPDATE project_assignments SET role_name = 'Associate' WHERE assignment_id = 9002;
UPDATE employees SET salary = 62000 WHERE emp_id = 105;
UPDATE employees SET salary = 68000 WHERE emp_id = 106;
UPDATE projects SET client_name = 'Local Co' WHERE proj_id = 500;
UPDATE projects SET client_name = 'Global Inc' WHERE proj_id = 501;
UPDATE projects SET client_name = 'Federal Org' WHERE proj_id = 502;
UPDATE tasks SET estimated_hours = 60 WHERE task_id = 1000;
UPDATE tasks SET estimated_hours = 80 WHERE task_id = 1001;
UPDATE tasks SET estimated_hours = 30 WHERE task_id = 1002;
UPDATE departments SET budget = 700000 WHERE dept_id = 1;
UPDATE departments SET budget = 400000 WHERE dept_id = 2;
UPDATE employees SET phone_number = '555-1111' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-2222' WHERE emp_id = 102;
UPDATE projects SET priority_level = 1 WHERE proj_id = 500;
UPDATE projects SET priority_level = 1 WHERE proj_id = 501;
UPDATE projects SET priority_level = 1 WHERE proj_id = 502;
UPDATE tasks SET priority = 1 WHERE task_id = 1000;
UPDATE tasks SET priority = 2 WHERE task_id = 1001;
UPDATE tasks SET priority = 3 WHERE task_id = 1002;
UPDATE project_assignments SET role_name = 'Consultant' WHERE assignment_id = 9001;
UPDATE employees SET salary = 92000 WHERE emp_id = 101;
UPDATE employees SET salary = 82000 WHERE emp_id = 102;
UPDATE departments SET manager_id = 103 WHERE dept_id = 1;
UPDATE departments SET manager_id = 104 WHERE dept_id = 2;
UPDATE projects SET start_date = '2023-01-15' WHERE proj_id = 500;
UPDATE projects SET start_date = '2023-06-15' WHERE proj_id = 501;
UPDATE projects SET start_date = '2023-10-15' WHERE proj_id = 502;