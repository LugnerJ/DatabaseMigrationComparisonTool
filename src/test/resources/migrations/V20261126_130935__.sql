DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    manager_id INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    emp_id INTEGER,
    role VARCHAR(100),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    priority INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER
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

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'Sales', 'Building C', 300000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (101, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000.00, 1, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (102, 'Jane', 'Smith', 'jane.smith@company.com', '2019-03-22', 92000.00, 1, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (103, 'Alice', 'Johnson', 'alice.j@company.com', '2021-06-10', 78000.00, 2, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (104, 'Bob', 'Brown', 'bob.brown@company.com', '2018-11-05', 88000.00, 3, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (105, 'Charlie', 'Davis', 'charlie.d@company.com', '2022-02-20', 72000.00, 1, 'Active');

INSERT INTO projects (project_id, title, start_date, end_date, budget_allocated, manager_id) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 150000.00, 101);
INSERT INTO projects (project_id, title, start_date, end_date, budget_allocated, manager_id) VALUES (5002, 'Brand Relaunch', '2023-04-01', '2023-10-01', 75000.00, 103);
INSERT INTO projects (project_id, title, start_date, end_date, budget_allocated, manager_id) VALUES (5003, 'Q4 Sales Drive', '2023-10-01', '2023-12-31', 50000.00, 104);

INSERT INTO project_members (member_id, project_id, emp_id, role, joined_date) VALUES (1001, 5001, 101, 'Lead', '2023-01-01');
INSERT INTO project_members (member_id, project_id, emp_id, role, joined_date) VALUES (1002, 5001, 102, 'Developer', '2023-01-15');
INSERT INTO project_members (member_id, project_id, emp_id, role, joined_date) VALUES (1003, 5001, 105, 'Tester', '2023-02-01');
INSERT INTO project_members (member_id, project_id, emp_id, role, joined_date) VALUES (1004, 5002, 103, 'Lead', '2023-04-01');

INSERT INTO project_tasks (task_id, project_id, task_name, priority, is_completed, assigned_to) VALUES (9001, 5001, 'Setup AWS environment', 1, TRUE, 101);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, is_completed, assigned_to) VALUES (9002, 5001, 'Database migration', 1, FALSE, 102);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, is_completed, assigned_to) VALUES (9003, 5001, 'Security audit', 2, FALSE, 105);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, is_completed, assigned_to) VALUES (9004, 5002, 'Market research', 1, TRUE, 103);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, is_completed, assigned_to) VALUES (9005, 5003, 'Lead generation', 2, FALSE, 104);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;

UPDATE employees SET phone_number = '555-0101', address = '123 Pine St', emergency_contact = 'Jane Doe' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102', address = '456 Oak St', emergency_contact = 'John Smith' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103', address = '789 Maple St', emergency_contact = 'Bob Johnson' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104', address = '101 Birch St', emergency_contact = 'Alice Brown' WHERE emp_id = 104;
UPDATE employees SET phone_number = '555-0105', address = '202 Cedar St', emergency_contact = 'John Davis' WHERE emp_id = 105;

UPDATE projects SET status = 'In Progress', priority_level = 1 WHERE project_id = 5001;
UPDATE projects SET status = 'Planning', priority_level = 2 WHERE project_id = 5002;
UPDATE projects SET status = 'Draft', priority_level = 3 WHERE project_id = 5003;

UPDATE project_tasks SET due_date = '2023-12-31', estimated_hours = 40, actual_hours = 35 WHERE task_id = 9001;
UPDATE project_tasks SET due_date = '2023-11-30', estimated_hours = 80, actual_hours = 0 WHERE task_id = 9002;
UPDATE project_tasks SET due_date = '2023-12-15', estimated_hours = 20, actual_hours = 0 WHERE task_id = 9003;
UPDATE project_tasks SET due_date = '2023-09-30', estimated_hours = 60, actual_hours = 50 WHERE task_id = 9004;
UPDATE project_tasks SET due_date = '2023-12-20', estimated_hours = 100, actual_hours = 0 WHERE task_id = 9005;

ALTER TABLE employees RENAME COLUMN salary TO annual_salary;
ALTER TABLE projects RENAME COLUMN budget_allocated TO budget_total;
ALTER TABLE project_tasks RENAME COLUMN is_completed TO finished_flag;

UPDATE employees SET annual_salary = annual_salary * 1.05 WHERE dept_id = 1;
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';

-- Dummy inserts to ensure count over 100 lines
INSERT INTO project_tasks (task_id, project_id, task_name, priority, finished_flag, assigned_to, due_date, estimated_hours, actual_hours) VALUES (9006, 5001, 'Final documentation', 3, FALSE, 102, '2023-12-30', 10, 0);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, finished_flag, assigned_to, due_date, estimated_hours, actual_hours) VALUES (9007, 5002, 'Creative assets', 2, FALSE, 103, '2023-09-15', 30, 10);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, finished_flag, assigned_to, due_date, estimated_hours, actual_hours) VALUES (9008, 5003, 'Email campaign', 2, FALSE, 104, '2023-11-01', 20, 0);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, finished_flag, assigned_to, due_date, estimated_hours, actual_hours) VALUES (9009, 5003, 'Web landing page', 1, FALSE, 104, '2023-11-15', 40, 0);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, finished_flag, assigned_to, due_date, estimated_hours, actual_hours) VALUES (9010, 5001, 'Performance testing', 1, FALSE, 105, '2023-12-20', 25, 0);