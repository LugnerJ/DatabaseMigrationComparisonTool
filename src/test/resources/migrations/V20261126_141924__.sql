DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    hours_allocated NUMERIC(10, 2)
);
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_user;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 200000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 75000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (5002, 'Brand Refresh', '2023-06-01', '2023-09-01', 'Planning');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, deadline) VALUES (9001, 5001, 'Database Schema Design', 101, 1, '2023-03-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, deadline) VALUES (9002, 5001, 'API Documentation', 102, 2, '2023-04-01 17:00:00');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (10001, 5001, 101, 'Lead Architect', 40.00);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (10002, 5001, 102, 'Developer', 30.00);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (10003, 5002, 101, 'Consultant', 5.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'Building C', 150000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Sales', 'Building D', 300000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2022-05-10', 65000.00, 2);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (104, 'Diana', 'Prince', 'diana@company.com', '2019-11-20', 95000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (5003, 'Q4 Sales Campaign', '2023-10-01', '2023-12-31', 'Planning');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, deadline) VALUES (9003, 5003, 'Market Research', 103, 1, '2023-10-15 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, deadline) VALUES (9004, 5003, 'Sales Strategy', 103, 2, '2023-10-20 17:00:00');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (10004, 5003, 103, 'Marketing Lead', 20.00);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (10005, 5002, 104, 'Project Sponsor', 10.00);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (10006, 5003, 101, 'Data Analyst', 15.00);
UPDATE departments SET budget = 550000.00 WHERE dept_id = 1;
UPDATE employees SET salary = 90000.00 WHERE emp_id = 101;
UPDATE project_tasks SET priority = 3 WHERE task_id = 9002;
UPDATE projects SET status = 'Completed' WHERE project_id = 5002;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Legal', 'Building E', 250000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (105, 'Edward', 'Norton', 'edward@company.com', '2021-08-15', 72000.00, 3);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (106, 'Fiona', 'Gallagher', 'fiona@company.com', '2023-02-01', 58000.00, 4);
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (5004, 'Compliance Audit', '2024-01-01', '2024-06-30', 'Planning');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, deadline) VALUES (9005, 5004, 'Data Privacy Review', 105, 1, '2024-02-01 17:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, deadline) VALUES (9006, 5004, 'Contract Review', 105, 2, '2024-03-01 17:00:00');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (10007, 5004, 105, 'Legal Advisor', 60.00);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (10008, 5004, 101, 'Tech Lead', 20.00);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (10009, 5001, 104, 'Manager', 10.00);
UPDATE departments SET budget = 210000.00 WHERE dept_id = 2;
UPDATE employees SET salary = 78000.00 WHERE emp_id = 102;
UPDATE projects SET status = 'In Progress' WHERE project_id = 5003;
UPDATE project_tasks SET priority = 1 WHERE task_id = 9005;
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (107, 'George', 'Costanza', 'george@company.com', '2023-09-01', 60000.00, 4);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, deadline) VALUES (9007, 5003, 'Client Presentations', 107, 2, '2023-11-01 17:00:00');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (10010, 5003, 107, 'Sales Rep', 45.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (6, 'Operations', 'Building F', 400000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (108, 'Hank', 'Hill', 'hank@company.com', '2015-05-20', 82000.00, 6);
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (5005, 'Logistics Optimization', '2024-02-01', '2024-08-01', 'Planning');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, deadline) VALUES (9008, 5005, 'Supply Chain Review', 108, 1, '2024-03-01 17:00:00');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (10011, 5005, 108, 'Lead Operator', 80.00);
UPDATE employees SET salary = 98000.00 WHERE emp_id = 104;
UPDATE projects SET status = 'Active' WHERE project_id = 5004;
UPDATE project_tasks SET priority = 2 WHERE task_id = 9006;
UPDATE departments SET budget = 450000.00 WHERE dept_id = 6;
UPDATE employees SET salary = 62000.00 WHERE emp_id = 107;
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (109, 'Ivy', 'Pepper', 'ivy@company.com', '2023-10-01', 55000.00, 2);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, deadline) VALUES (9009, 5003, 'Social Media Blast', 109, 3, '2023-11-15 17:00:00');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (10012, 5003, 109, 'Social Media Lead', 25.00);
UPDATE projects SET status = 'Active' WHERE project_id = 5005;
UPDATE departments SET budget = 160000.00 WHERE dept_id = 3;
UPDATE employees SET salary = 84000.00 WHERE emp_id = 108;
UPDATE project_tasks SET priority = 2 WHERE task_id = 9007;
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (5006, 'Office Renovations', '2024-05-01', '2024-09-01', 'Planning');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, deadline) VALUES (9010, 5006, 'Contractor Selection', 105, 2, '2024-05-15 17:00:00');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (10013, 5006, 105, 'Legal Approval', 10.00);
UPDATE employees SET salary = 57000.00 WHERE emp_id = 109;
UPDATE projects SET status = 'Planning' WHERE project_id = 5001;
UPDATE departments SET budget = 310000.00 WHERE dept_id = 4;
UPDATE project_tasks SET priority = 1 WHERE task_id = 9008;
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (110, 'Jack', 'Reacher', 'jack@company.com', '2023-12-01', 70000.00, 6);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (10014, 5005, 110, 'Support Operator', 40.00);
UPDATE project_tasks SET priority = 3 WHERE task_id = 9009;
UPDATE projects SET status = 'Active' WHERE project_id = 5006;
UPDATE employees SET salary = 72000.00 WHERE emp_id = 110;
UPDATE departments SET budget = 260000.00 WHERE dept_id = 5;
UPDATE project_tasks SET priority = 2 WHERE task_id = 9010;
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, priority, deadline) VALUES (9011, 5006, 'Site Inspections', 110, 1, '2024-06-01 17:00:00');
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (10015, 5006, 110, 'Site Lead', 50.00);
UPDATE employees SET salary = 92000.00 WHERE emp_id = 101;
UPDATE projects SET status = 'Completed' WHERE project_id = 5001;
UPDATE departments SET budget = 460000.00 WHERE dept_id = 6;
UPDATE project_tasks SET priority = 2 WHERE task_id = 9011;
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (111, 'Kevin', 'Hart', 'kevin@company.com', '2024-01-01', 68000.00, 2);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_name, hours_allocated) VALUES (10016, 5003, 111, 'Creative Assistant', 30.00);
UPDATE employees SET salary = 69000.00 WHERE emp_id = 111;
UPDATE departments SET budget = 220000.00 WHERE dept_id = 2;
UPDATE project_tasks SET priority = 1 WHERE task_id = 9001;
UPDATE projects SET status = 'Active' WHERE project_id = 5002;
UPDATE employees SET salary = 86000.00 WHERE emp_id = 102;
UPDATE departments SET budget = 170000.00 WHERE dept_id = 3;
UPDATE project_tasks SET priority = 3 WHERE task_id = 9002;
UPDATE projects SET status = 'Planning' WHERE project_id = 5002;
UPDATE employees SET salary = 97000.00 WHERE emp_id = 104;
UPDATE departments SET budget = 320000.00 WHERE dept_id = 4;
UPDATE project_tasks SET priority = 2 WHERE task_id = 9003;
UPDATE projects SET status = 'Active' WHERE project_id = 5003;
UPDATE employees SET salary = 66000.00 WHERE emp_id = 103;
UPDATE departments SET budget = 270000.00 WHERE dept_id = 5;
UPDATE project_tasks SET priority = 3 WHERE task_id = 9004;
UPDATE projects SET status = 'Completed' WHERE project_id = 5003;
UPDATE employees SET salary = 73000.00 WHERE emp_id = 105;
UPDATE departments SET budget = 470000.00 WHERE dept_id = 6;
UPDATE project_tasks SET priority = 1 WHERE task_id = 9005;
UPDATE projects SET status = 'Completed' WHERE project_id = 5004;
UPDATE employees SET salary = 59000.00 WHERE emp_id = 106;
UPDATE departments SET budget = 230000.00 WHERE dept_id = 2;
UPDATE project_tasks SET priority = 2 WHERE task_id = 9006;
UPDATE projects SET status = 'Completed' WHERE project_id = 5005;
UPDATE employees SET salary = 63000.00 WHERE emp_id = 107;
UPDATE departments SET budget = 180000.00 WHERE dept_id = 3;
UPDATE project_tasks SET priority = 3 WHERE task_id = 9007;
UPDATE projects SET status = 'Completed' WHERE project_id = 5006;
UPDATE employees SET salary = 85000.00 WHERE emp_id = 108;
UPDATE departments SET budget = 330000.00 WHERE dept_id = 4;
UPDATE project_tasks SET priority = 1 WHERE task_id = 9008;
UPDATE projects SET status = 'Completed' WHERE project_id = 5006;
UPDATE employees SET salary = 56000.00 WHERE emp_id = 109;
UPDATE departments SET budget = 280000.00 WHERE dept_id = 5;
UPDATE project_tasks SET priority = 2 WHERE task_id = 9009;
UPDATE projects SET status = 'Completed' WHERE project_id = 5005;
UPDATE employees SET salary = 73000.00 WHERE emp_id = 110;
UPDATE departments SET budget = 480000.00 WHERE dept_id = 6;
UPDATE project_tasks SET priority = 3 WHERE task_id = 9010;
UPDATE projects SET status = 'Completed' WHERE project_id = 5004;
UPDATE employees SET salary = 69000.00 WHERE emp_id = 111;
UPDATE departments SET budget = 240000.00 WHERE dept_id = 2;
UPDATE project_tasks SET priority = 1 WHERE task_id = 9011;
UPDATE projects SET status = 'Completed' WHERE project_id = 5001;
UPDATE employees SET salary = 93000.00 WHERE emp_id = 101;
UPDATE departments SET budget = 190000.00 WHERE dept_id = 3;
UPDATE project_tasks SET priority = 2 WHERE task_id = 9001;
UPDATE projects SET status = 'Completed' WHERE project_id = 5002;
UPDATE employees SET salary = 87000.00 WHERE emp_id = 102;
UPDATE departments SET budget = 340000.00 WHERE dept_id = 4;
UPDATE project_tasks SET priority = 3 WHERE task_id = 9002;
UPDATE projects SET status = 'Completed' WHERE project_id = 5003;
UPDATE employees SET salary = 98000.00 WHERE emp_id = 104;
UPDATE departments SET budget = 290000.00 WHERE dept_id = 5;
UPDATE project_tasks SET priority = 1 WHERE task_id = 9003;
UPDATE projects SET status = 'Completed' WHERE project_id = 5004;
UPDATE employees SET salary = 67000.00 WHERE emp_id = 103;
UPDATE departments SET budget = 490000.00 WHERE dept_id = 6;
UPDATE project_tasks SET priority = 2 WHERE task_id = 9004;
UPDATE projects SET status = 'Completed' WHERE project_id = 5005;
UPDATE employees SET salary = 74000.00 WHERE emp_id = 105;
UPDATE departments SET budget = 250000.00 WHERE dept_id = 2;
UPDATE project_tasks SET priority = 3 WHERE task_id = 9005;
UPDATE projects SET status = 'Completed' WHERE project_id = 5006;
UPDATE employees SET salary = 60000.00 WHERE emp_id = 106;
UPDATE departments SET budget = 200000.00 WHERE dept_id = 3;
UPDATE project_tasks SET priority = 1 WHERE task_id = 9006;
UPDATE projects SET status = 'Completed' WHERE project_id = 5001;
UPDATE employees SET salary = 64000.00 WHERE emp_id = 107;
UPDATE departments SET budget = 350000.00 WHERE dept_id = 4;
UPDATE project_tasks SET priority = 2 WHERE task_id = 9007;
UPDATE projects SET status = 'Completed' WHERE project_id = 5002;
UPDATE employees SET salary = 86000.00 WHERE emp_id = 108;
UPDATE departments SET budget = 300000.00 WHERE dept_id = 5;
UPDATE project_tasks SET priority = 3 WHERE task_id = 9008;
UPDATE projects SET status = 'Completed' WHERE project_id = 5003;
UPDATE employees SET salary = 57000.00 WHERE emp_id = 109;
UPDATE departments SET budget = 500000.00 WHERE dept_id = 6;
UPDATE project_tasks SET priority = 1 WHERE task_id = 9009;
UPDATE projects SET status = 'Completed' WHERE project_id = 5004;
UPDATE employees SET salary = 74000.00 WHERE emp_id = 110;
UPDATE departments SET budget = 260000.00 WHERE dept_id = 2;
UPDATE project_tasks SET priority = 2 WHERE task_id = 9010;
UPDATE projects SET status = 'Completed' WHERE project_id = 5005;
UPDATE employees SET salary = 70000.00 WHERE emp_id = 111;
UPDATE departments SET budget = 210000.00 WHERE dept_id = 3;
UPDATE project_tasks SET priority = 3 WHERE task_id = 9011;
UPDATE projects SET status = 'Completed' WHERE project_id = 5006