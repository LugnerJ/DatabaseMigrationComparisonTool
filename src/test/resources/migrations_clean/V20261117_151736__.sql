DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    active_status BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    profile_id INT PRIMARY KEY,
    employee_id INT UNIQUE REFERENCES employees(employee_id),
    bio TEXT,
    skills TEXT[],
    last_login TIMESTAMP
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    dept_id INT REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 75000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 82000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (3, 'Alice', 'Johnson', 'alice.j@corp.com', 95000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (10, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (20, 'Marketing', 'Building B', 300000.00);
INSERT INTO projects (project_id, project_name, dept_id, start_date, status) VALUES (100, 'Cloud Migration', 10, '2023-01-01', 'In Progress');
INSERT INTO projects (project_id, project_name, dept_id, start_date, status) VALUES (101, 'Brand Revamp', 20, '2023-03-15', 'Planned');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (500, 100, 'Setup VPC', 1, '2023-02-01');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (501, 100, 'Database Schema', 1, '2023-02-15');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (502, 101, 'Market Research', 2, '2023-04-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN head_count INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;

INSERT INTO employee_profiles (profile_id, employee_id, bio, skills) VALUES (1, 1, 'Senior dev', '{"Java", "SQL", "AWS"}');
INSERT INTO employee_profiles (profile_id, employee_id, bio, skills) VALUES (2, 2, 'Project Lead', '{"Scrum", "Python"}');

INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (1, 100, 1, 'Lead Dev');
INSERT INTO project_members (member_id, project_id, employee_id, role) VALUES (2, 100, 2, 'PM');

UPDATE employees SET salary = salary * 1.05 WHERE employee_id = 1;
UPDATE projects SET status = 'Completed' WHERE project_id = 100;
UPDATE project_tasks SET completed = TRUE WHERE task_id = 500;

ALTER TABLE employees DROP COLUMN passport_number;
ALTER TABLE departments DROP COLUMN floor_number;

INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (4, 'Bob', 'Brown', 'bob.b@corp.com', 60000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (5, 'Charlie', 'Davis', 'charlie.d@corp.com', 62000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (6, 'Eve', 'White', 'eve.w@corp.com', 68000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (7, 'Frank', 'Miller', 'frank.m@corp.com', 71000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (8, 'Grace', 'Wilson', 'grace.w@corp.com', 73000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (9, 'Hank', 'Moore', 'hank.m@corp.com', 59000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (10, 'Ivy', 'Taylor', 'ivy.t@corp.com', 88000.00);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (600, 101, 'Copywriting', 3, '2023-05-01');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (601, 101, 'Design', 2, '2023-05-15');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (602, 101, 'Review', 1, '2023-06-01');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (603, 100, 'Bugfix', 2, '2023-06-15');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (604, 100, 'Security Audit', 1, '2023-07-01');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (605, 100, 'Documentation', 3, '2023-07-15');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (606, 101, 'Budgeting', 2, '2023-08-01');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (607, 101, 'Approval', 1, '2023-08-15');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (608, 100, 'Deploy', 1, '2023-09-01');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (609, 100, 'Training', 2, '2023-09-15');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date) VALUES (610, 101, 'Launch', 1, '2023-10-01')