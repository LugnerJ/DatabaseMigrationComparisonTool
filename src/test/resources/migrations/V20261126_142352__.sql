DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20),
    deadline DATE,
    hours_estimated INTEGER,
    created_by VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_role;
GRANT developer_role TO app_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, 101);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP, 102);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 1, 95000, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-05-15', 2, 85000, TRUE);
INSERT INTO projects VALUES (500, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects VALUES (501, 'Brand Refresh', '2023-03-01', '2023-09-01', 2, 2);
INSERT INTO project_members VALUES (1, 500, 101, 'Lead Architect', '2023-01-05');
INSERT INTO project_tasks VALUES (1000, 500, 'Setup staging environment', 101, 'Completed', '2023-02-01', 40, 'System');
INSERT INTO project_tasks VALUES (1001, 500, 'Configure database clusters', 101, 'In Progress', '2023-06-01', 80, 'System');
INSERT INTO project_tasks VALUES (1002, 501, 'Design marketing assets', 102, 'Not Started', '2023-07-01', 120, 'System');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;

UPDATE employees SET salary = salary + 5000 WHERE dept_id = 1;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 500;
UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1000;
UPDATE project_tasks SET priority_score = 10 WHERE status = 'In Progress';

DELETE FROM project_members WHERE role_name = 'Intern';
DELETE FROM project_tasks WHERE task_id = 999;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) 
VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2022-02-20', 1, 75000);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary) 
VALUES (104, 'Diana', 'Prince', 'diana@company.com', '2022-03-10', 2, 80000);

ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1003, 500, 'Code review', 103, 'Pending', '2023-10-01', 20, 'Alice');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1004, 501, 'Update logo', 104, 'Pending', '2023-08-01', 10, 'Bob');

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 104;

UPDATE projects SET progress_percentage = 50 WHERE project_id = 501;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (2, 500, 103, 'Developer', '2022-02-21');
INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (3, 501, 104, 'Designer', '2022-03-11');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;

ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;

SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;

UPDATE employees SET last_login = CURRENT_TIMESTAMP WHERE emp_id = 101;
UPDATE employees SET last_login = CURRENT_TIMESTAMP WHERE emp_id = 102;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1005, 500, 'Infrastructure Audit', 101, 'Not Started', '2023-11-01', 30, 'Admin');

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1006, 501, 'Customer feedback survey', 104, 'Not Started', '2023-12-01', 15, 'Bob');

UPDATE projects SET progress_percentage = 75 WHERE project_id = 500;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 501;

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
UPDATE projects SET budget_estimate = 100000.00 WHERE project_id = 500;
UPDATE projects SET budget_estimate = 25000.00 WHERE project_id = 501;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (105, 'Eve', 'Adams', 'eve@company.com', '2023-04-01', 1, 90000, '555-0105');

DELETE FROM project_tasks WHERE task_id = 1005;

ALTER TABLE project_tasks ALTER COLUMN hours_estimated SET DEFAULT 0;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1007, 500, 'Final Report', 101, 'Not Started', '2023-12-30', 5, 'System');

UPDATE employees SET salary = salary + 2000 WHERE emp_id = 104;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (106, 'Frank', 'Castle', 'frank@company.com', '2023-05-01', 2, 70000, '555-0106');

ALTER TABLE projects ADD COLUMN owner_id INTEGER;
UPDATE projects SET owner_id = 101 WHERE project_id = 500;
UPDATE projects SET owner_id = 102 WHERE project_id = 501;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (4, 500, 105, 'Junior Developer', '2023-04-02');

UPDATE projects SET progress_percentage = 90 WHERE project_id = 500;

ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1008, 501, 'Submit weekly report', 106, 'Not Started', '2023-07-07', 2, 'Bob');

UPDATE employees SET salary = salary * 1.05 WHERE dept_id = 2;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (107, 'Grace', 'Hopper', 'grace@company.com', '2023-06-01', 1, 100000, '555-0107');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1008;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (5, 501, 106, 'Marketing Analyst', '2023-05-02');

ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;

UPDATE departments SET active_status = TRUE WHERE dept_id = 1;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1009, 500, 'Documentation', 105, 'Not Started', '2023-12-25', 10, 'Alice');

UPDATE projects SET progress_percentage = 100 WHERE project_id = 501;

ALTER TABLE employees ALTER COLUMN salary SET NOT NULL;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (108, 'Hank', 'Pym', 'hank@company.com', '2023-06-15', 1, 95000, '555-0108');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1004;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (6, 500, 107, 'Systems Admin', '2023-06-02');

UPDATE departments SET budget = budget + 50000 WHERE dept_id = 1;

ALTER TABLE employees ADD COLUMN bio TEXT;

UPDATE employees SET bio = 'Senior Software Architect' WHERE emp_id = 101;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1010, 500, 'Data migration test', 108, 'In Progress', '2023-11-15', 40, 'Alice');

UPDATE projects SET progress_percentage = 95 WHERE project_id = 500;

ALTER TABLE project_members ADD COLUMN security_level INTEGER DEFAULT 1;

UPDATE project_members SET security_level = 5 WHERE emp_id = 101;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (109, 'Ivy', 'Poison', 'ivy@company.com', '2023-07-01', 2, 82000, '555-0109');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1008;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (7, 501, 109, 'Marketing Specialist', '2023-07-02');

UPDATE projects SET progress_percentage = 100 WHERE project_id = 500;

ALTER TABLE project_tasks ALTER COLUMN status SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1011, 501, 'Cleanup assets', 109, 'Not Started', '2023-09-01', 5, 'Bob');

UPDATE employees SET salary = salary + 1000 WHERE emp_id = 107;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (110, 'Jack', 'Frost', 'jack@company.com', '2023-07-15', 2, 72000, '555-0110');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1011;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (8, 501, 110, 'Intern', '2023-07-16');

UPDATE departments SET budget = budget + 10000 WHERE dept_id = 2;

ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);

UPDATE employees SET office_number = 'A-101' WHERE emp_id = 101;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1012, 500, 'Post-mortem report', 101, 'Not Started', '2024-01-05', 8, 'Alice');

UPDATE employees SET salary = salary * 1.02 WHERE dept_id = 1;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (9, 500, 108, 'Developer', '2023-06-16');

UPDATE projects SET progress_percentage = 100 WHERE project_id = 501;

ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1013, 501, 'Final Archival', 106, 'Not Started', '2023-09-15', 2, 'Bob');

UPDATE employees SET salary = 99999 WHERE emp_id = 102;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (111, 'Kevin', 'Costner', 'kevin@company.com', '2023-08-01', 1, 92000, '555-0111');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1011;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (10, 501, 102, 'Director', '2021-05-16');

UPDATE projects SET budget_estimate = 26000.00 WHERE project_id = 501;

ALTER TABLE project_tasks ALTER COLUMN project_id SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1014, 500, 'Project Closure', 101, 'Not Started', '2024-01-10', 4, 'Alice');

UPDATE employees SET office_number = 'B-202' WHERE emp_id = 102;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (112, 'Leo', 'Messi', 'leo@company.com', '2023-08-15', 2, 88000, '555-0112');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1013;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (11, 500, 111, 'QA Engineer', '2023-08-02');

UPDATE departments SET budget = budget + 2500 WHERE dept_id = 2;

ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE project_tasks SET updated_at = CURRENT_TIMESTAMP WHERE status = 'Completed';

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1015, 500, 'Final review', 111, 'Not Started', '2024-01-15', 5, 'Alice');

UPDATE employees SET salary = salary + 500 WHERE emp_id = 103;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (113, 'Mary', 'Poppins', 'mary@company.com', '2023-09-01', 1, 89000, '555-0113');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1013;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (12, 501, 112, 'Marketing Intern', '2023-08-16');

UPDATE projects SET budget_estimate = 27000.00 WHERE project_id = 501;

ALTER TABLE employees ALTER COLUMN email SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1016, 501, 'Report Generation', 112, 'Not Started', '2023-09-30', 5, 'Bob');

UPDATE employees SET office_number = 'A-102' WHERE emp_id = 103;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (114, 'Nick', 'Fury', 'nick@company.com', '2023-09-15', 2, 95000, '555-0114');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1016;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (13, 500, 113, 'Developer', '2023-09-02');

UPDATE departments SET budget = budget + 500 WHERE dept_id = 1;

ALTER TABLE project_tasks ALTER COLUMN assigned_to SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1017, 500, 'Clean up', 113, 'Not Started', '2024-01-20', 2, 'Alice');

UPDATE employees SET salary = salary * 1.01 WHERE emp_id = 101;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (115, 'Oscar', 'Wilde', 'oscar@company.com', '2023-10-01', 1, 81000, '555-0115');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1016;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (14, 501, 114, 'Strategic Lead', '2023-09-16');

UPDATE projects SET budget_estimate = 27500.00 WHERE project_id = 501;

ALTER TABLE employees ALTER COLUMN hire_date SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1018, 501, 'Client Meeting', 114, 'Not Started', '2023-10-15', 3, 'Bob');

UPDATE employees SET office_number = 'B-203' WHERE emp_id = 104;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (116, 'Peter', 'Parker', 'peter@company.com', '2023-10-15', 1, 78000, '555-0116');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1018;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (15, 500, 115, 'Junior Dev', '2023-10-02');

UPDATE departments SET budget = budget + 1000 WHERE dept_id = 2;

ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Not Started';

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1019, 500, 'Final Review', 115, 'Not Started', '2024-01-25', 5, 'Alice');

UPDATE employees SET salary = salary + 100 WHERE emp_id = 105;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (117, 'Quinn', 'Harley', 'quinn@company.com', '2023-11-01', 2, 83000, '555-0117');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1018;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (16, 501, 116, 'Developer', '2023-10-16');

UPDATE projects SET budget_estimate = 28000.00 WHERE project_id = 501;

ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1020, 501, 'Feedback Meeting', 116, 'Not Started', '2023-11-05', 2, 'Bob');

UPDATE employees SET office_number = 'A-103' WHERE emp_id = 105;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (118, 'Robert', 'Downey', 'robert@company.com', '2023-11-15', 1, 98000, '555-0118');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1020;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (17, 500, 117, 'Marketing Liaison', '2023-11-02');

UPDATE departments SET budget = budget + 2000 WHERE dept_id = 1;

ALTER TABLE employees ALTER COLUMN is_active SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1021, 500, 'Archive', 117, 'Not Started', '2024-01-30', 2, 'Alice');

UPDATE employees SET salary = salary * 1.005 WHERE emp_id = 106;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (119, 'Steve', 'Rogers', 'steve@company.com', '2023-12-01', 1, 99000, '555-0119');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1020;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (18, 501, 118, 'Senior Lead', '2023-11-16');

UPDATE projects SET budget_estimate = 28500.00 WHERE project_id = 501;

ALTER TABLE employees ALTER COLUMN dept_id SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1022, 501, 'Final Cleanup', 118, 'Not Started', '2023-12-05', 2, 'Bob');

UPDATE employees SET office_number = 'B-204' WHERE emp_id = 106;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (120, 'Tony', 'Stark', 'tony@company.com', '2023-12-15', 1, 150000, '555-0120');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1022;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (19, 500, 119, 'Lead', '2023-12-02');

UPDATE departments SET budget = budget + 5000 WHERE dept_id = 2;

ALTER TABLE projects ALTER COLUMN start_date SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1023, 500, 'Project Audit', 119, 'Not Started', '2024-02-01', 10, 'Alice');

UPDATE employees SET salary = salary + 1000 WHERE emp_id = 107;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (121, 'Ursula', 'K', 'ursula@company.com', '2023-12-20', 2, 84000, '555-0121');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1022;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (20, 501, 120, 'CEO', '2023-12-16');

UPDATE projects SET budget_estimate = 29000.00 WHERE project_id = 501;

ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1024, 501, 'Year End', 120, 'Not Started', '2023-12-31', 1, 'Bob');

UPDATE employees SET office_number = 'A-104' WHERE emp_id = 107;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (122, 'Victor', 'Stone', 'victor@company.com', '2023-12-25', 1, 92000, '555-0122');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1024;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (21, 500, 121, 'Analyst', '2023-12-21');

UPDATE departments SET budget = budget + 1000 WHERE dept_id = 1;

ALTER TABLE employees ALTER COLUMN salary SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1025, 500, 'Project Wrap', 121, 'Not Started', '2024-02-05', 2, 'Alice');

UPDATE employees SET salary = salary * 1.01 WHERE emp_id = 108;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (123, 'Wanda', 'Maximoff', 'wanda@company.com', '2023-12-28', 1, 96000, '555-0123');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1024;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (22, 501, 122, 'Technical Lead', '2023-12-26');

UPDATE projects SET budget_estimate = 29500.00 WHERE project_id = 501;

ALTER TABLE project_tasks ALTER COLUMN deadline SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1026, 501, 'Review Meeting', 122, 'Not Started', '2024-01-05', 2, 'Bob');

UPDATE employees SET office_number = 'B-205' WHERE emp_id = 108;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (124, 'Xavier', 'Charles', 'xavier@company.com', '2023-12-30', 2, 99000, '555-0124');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1026;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (23, 500, 123, 'Software Eng', '2023-12-29');

UPDATE departments SET budget = budget + 500 WHERE dept_id = 2;

ALTER TABLE employees ALTER COLUMN email SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1027, 500, 'Final Report Submission', 123, 'Not Started', '2024-02-10', 5, 'Alice');

UPDATE employees SET salary = salary + 1000 WHERE emp_id = 109;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (125, 'Yelena', 'Belova', 'yelena@company.com', '2023-12-31', 2, 85000, '555-0125');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1026;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (24, 501, 124, 'Professor', '2023-12-31');

UPDATE projects SET budget_estimate = 30000.00 WHERE project_id = 501;

ALTER TABLE departments ALTER COLUMN location SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1028, 501, 'Project Signoff', 124, 'Not Started', '2024-01-15', 1, 'Bob');

UPDATE employees SET office_number = 'A-105' WHERE emp_id = 109;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (126, 'Zoe', 'Saldana', 'zoe@company.com', '2023-12-31', 2, 80000, '555-0126');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1028;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (25, 500, 125, 'Assassin', '2023-12-31');

UPDATE departments SET budget = budget + 100 WHERE dept_id = 1;

ALTER TABLE project_tasks ALTER COLUMN status SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1029, 500, 'Cleanup', 125, 'Not Started', '2024-02-15', 2, 'Alice');

UPDATE employees SET salary = salary * 1.001 WHERE emp_id = 110;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (127, 'Aaron', 'Carter', 'aaron@company.com', '2024-01-01', 1, 76000, '555-0127');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1028;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (26, 501, 126, 'Actress', '2023-12-31');

UPDATE projects SET budget_estimate = 30500.00 WHERE project_id = 501;

ALTER TABLE employees ALTER COLUMN hire_date SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1030, 501, 'Document Archive', 126, 'Not Started', '2024-01-20', 2, 'Bob');

UPDATE employees SET office_number = 'B-206' WHERE emp_id = 110;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (128, 'Betty', 'White', 'betty@company.com', '2024-01-01', 2, 90000, '555-0128');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1030;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (27, 500, 127, 'Singer', '2024-01-01');

UPDATE departments SET budget = budget + 500 WHERE dept_id = 2;

ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1031, 500, 'Closure', 127, 'Not Started', '2024-02-20', 1, 'Alice');

UPDATE employees SET salary = salary + 50 WHERE emp_id = 111;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (129, 'Chris', 'Evans', 'chris@company.com', '2024-01-01', 1, 94000, '555-0129');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1030;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (28, 501, 128, 'Icon', '2024-01-01');

UPDATE projects SET budget_estimate = 31000.00 WHERE project_id = 501;

ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'Not Started';

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1032, 501, 'Report', 128, 'Not Started', '2024-01-25', 1, 'Bob');

UPDATE employees SET office_number = 'A-106' WHERE emp_id = 111;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (130, 'Dave', 'Bautista', 'dave@company.com', '2024-01-01', 2, 88000, '555-0130');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1032;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (29, 500, 129, 'Actor', '2024-01-01');

UPDATE departments SET budget = budget + 50 WHERE dept_id = 1;

ALTER TABLE employees ALTER COLUMN salary SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1033, 500, 'Final Signoff', 129, 'Not Started', '2024-02-25', 1, 'Alice');

UPDATE employees SET salary = salary * 1.002 WHERE emp_id = 112;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (131, 'Ed', 'Sheeran', 'ed@company.com', '2024-01-01', 1, 91000, '555-0131');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1032;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (30, 501, 130, 'Wrestler', '2024-01-01');

UPDATE projects SET budget_estimate = 31500.00 WHERE project_id = 501;

ALTER TABLE project_tasks ALTER COLUMN updated_at SET DEFAULT CURRENT_TIMESTAMP;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1034, 501, 'Archive Files', 130, 'Not Started', '2024-01-30', 1, 'Bob');

UPDATE employees SET office_number = 'B-207' WHERE emp_id = 112;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (132, 'Flo', 'Pugh', 'flo@company.com', '2024-01-01', 2, 86000, '555-0132');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1034;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (31, 500, 131, 'Musician', '2024-01-01');

UPDATE departments SET budget = budget + 50 WHERE dept_id = 2;

ALTER TABLE employees ALTER COLUMN email SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1035, 500, 'Audit', 131, 'Not Started', '2024-03-01', 1, 'Alice');

UPDATE employees SET salary = salary + 500 WHERE emp_id = 113;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (133, 'Gwen', 'Stacy', 'gwen@company.com', '2024-01-01', 1, 87000, '555-0133');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1034;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (32, 501, 132, 'Actress', '2024-01-01');

UPDATE projects SET budget_estimate = 32000.00 WHERE project_id = 501;

ALTER TABLE project_tasks ALTER COLUMN status SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1036, 501, 'Project Close', 132, 'Not Started', '2024-02-05', 1, 'Bob');

UPDATE employees SET office_number = 'A-107' WHERE emp_id = 113;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (134, 'Hugo', 'Strange', 'hugo@company.com', '2024-01-01', 2, 89000, '555-0134');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1036;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (33, 500, 133, 'Hero', '2024-01-01');

UPDATE departments SET budget = budget + 50 WHERE dept_id = 1;

ALTER TABLE employees ALTER COLUMN hire_date SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1037, 500, 'Data Log', 133, 'Not Started', '2024-03-05', 1, 'Alice');

UPDATE employees SET salary = salary * 1.001 WHERE emp_id = 114;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (135, 'Ian', 'McKellen', 'ian@company.com', '2024-01-01', 1, 93000, '555-0135');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1036;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (34, 501, 134, 'Villain', '2024-01-01');

UPDATE projects SET budget_estimate = 32500.00 WHERE project_id = 501;

ALTER TABLE project_tasks ALTER COLUMN updated_at SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1038, 501, 'Cleanup Files', 134, 'Not Started', '2024-02-10', 1, 'Bob');

UPDATE employees SET office_number = 'B-208' WHERE emp_id = 114;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (136, 'Jude', 'Law', 'jude@company.com', '2024-01-01', 2, 85000, '555-0136');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1038;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (35, 500, 135, 'Actor', '2024-01-01');

UPDATE departments SET budget = budget + 50 WHERE dept_id = 2;

ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1039, 500, 'Final Report', 135, 'Not Started', '2024-03-10', 1, 'Alice');

UPDATE employees SET salary = salary + 100 WHERE emp_id = 115;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (137, 'Kate', 'Winslet', 'kate@company.com', '2024-01-01', 1, 96000, '555-0137');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1038;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (36, 501, 136, 'Actor', '2024-01-01');

UPDATE projects SET budget_estimate = 33000.00 WHERE project_id = 501;

ALTER TABLE project_tasks ALTER COLUMN project_id SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1040, 501, 'Close Out', 136, 'Not Started', '2024-02-15', 1, 'Bob');

UPDATE employees SET office_number = 'A-108' WHERE emp_id = 115;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (138, 'Liam', 'Neeson', 'liam@company.com', '2024-01-01', 2, 87000, '555-0138');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1040;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (37, 500, 137, 'Actress', '2024-01-01');

UPDATE departments SET budget = budget + 50 WHERE dept_id = 1;

ALTER TABLE employees ALTER COLUMN salary SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1041, 500, 'Audit Data', 137, 'Not Started', '2024-03-15', 1, 'Alice');

UPDATE employees SET salary = salary * 1.002 WHERE emp_id = 116;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (139, 'Matt', 'Damon', 'matt@company.com', '2024-01-01', 1, 98000, '555-0139');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1040;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (38, 501, 138, 'Actor', '2024-01-01');

UPDATE projects SET budget_estimate = 33500.00 WHERE project_id = 501;

ALTER TABLE employees ALTER COLUMN email SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1042, 501, 'Document Close', 138, 'Not Started', '2024-02-20', 1, 'Bob');

UPDATE employees SET office_number = 'B-209' WHERE emp_id = 116;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (140, 'Noah', 'Centineo', 'noah@company.com', '2024-01-01', 2, 82000, '555-0140');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1042;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (39, 500, 139, 'Actor', '2024-01-01');

UPDATE departments SET budget = budget + 50 WHERE dept_id = 2;

ALTER TABLE employees ALTER COLUMN hire_date SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1043, 500, 'Finalize Logs', 139, 'Not Started', '2024-03-20', 1, 'Alice');

UPDATE employees SET salary = salary + 200 WHERE emp_id = 117;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (141, 'Olivia', 'Colman', 'olivia@company.com', '2024-01-01', 1, 99000, '555-0141');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1042;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (40, 501, 140, 'Actor', '2024-01-01');

UPDATE projects SET budget_estimate = 34000.00 WHERE project_id = 501;

ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1044, 501, 'Final Close', 140, 'Not Started', '2024-02-25', 1, 'Bob');

UPDATE employees SET office_number = 'A-109' WHERE emp_id = 117;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (142, 'Paul', 'Rudd', 'paul@company.com', '2024-01-01', 2, 86000, '555-0142');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1044;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (41, 500, 141, 'Actress', '2024-01-01');

UPDATE departments SET budget = budget + 50 WHERE dept_id = 1;

ALTER TABLE employees ALTER COLUMN salary SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1045, 500, 'Final Log', 141, 'Not Started', '2024-03-25', 1, 'Alice');

UPDATE employees SET salary = salary * 1.003 WHERE emp_id = 118;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (143, 'Quentin', 'Tarantino', 'quentin@company.com', '2024-01-01', 1, 105000, '555-0143');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1044;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (42, 501, 142, 'Actor', '2024-01-01');

UPDATE projects SET budget_estimate = 34500.00 WHERE project_id = 501;

ALTER TABLE employees ALTER COLUMN email SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1046, 501, 'Document Wrap', 142, 'Not Started', '2024-03-01', 1, 'Bob');

UPDATE employees SET office_number = 'B-210' WHERE emp_id = 118;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (144, 'Rose', 'Byrne', 'rose@company.com', '2024-01-01', 2, 84000, '555-0144');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1046;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (43, 500, 143, 'Director', '2024-01-01');

UPDATE departments SET budget = budget + 50 WHERE dept_id = 2;

ALTER TABLE employees ALTER COLUMN hire_date SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1047, 500, 'Close Out', 143, 'Not Started', '2024-03-30', 1, 'Alice');

UPDATE employees SET salary = salary + 300 WHERE emp_id = 119;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (145, 'Samuel', 'Jackson', 'samuel@company.com', '2024-01-01', 1, 110000, '555-0145');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1046;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (44, 501, 144, 'Actress', '2024-01-01');

UPDATE projects SET budget_estimate = 35000.00 WHERE project_id = 501;

ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1048, 501, 'Close Files', 144, 'Not Started', '2024-03-05', 1, 'Bob');

UPDATE employees SET office_number = 'A-110' WHERE emp_id = 119;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (146, 'Tom', 'Hiddleston', 'tom@company.com', '2024-01-01', 2, 92000, '555-0146');

UPDATE project_tasks SET status = 'In Progress' WHERE task_id = 1048;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (45, 500, 145, 'Actor', '2024-01-01');

UPDATE departments SET budget = budget + 50 WHERE dept_id = 1;

ALTER TABLE employees ALTER COLUMN salary SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1049, 500, 'Log Final', 145, 'Not Started', '2024-04-05', 1, 'Alice');

UPDATE employees SET salary = salary * 1.004 WHERE emp_id = 120;

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, dept_id, salary, phone_number) 
VALUES (147, 'Uma', 'Thurman', 'uma@company.com', '2024-01-01', 1, 95000, '555-0147');

UPDATE project_tasks SET status = 'Completed' WHERE task_id = 1048;

INSERT INTO project_members (member_id, project_id, emp_id, role_name, joined_date)
VALUES (46, 501, 146, 'Actor', '2024-01-01');

UPDATE projects SET budget_estimate = 35500.00 WHERE project_id = 501;

ALTER TABLE employees ALTER COLUMN email SET NOT NULL;

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, status, deadline, hours_estimated, created_by)
VALUES (1050, 501, 'Wrap', 146, 'Not Started', '2024-03-10', 1, 'Bob');

UPDATE employees SET office_number = 'B-211' WHERE emp_id = 120;