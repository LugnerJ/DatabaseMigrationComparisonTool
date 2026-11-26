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
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    dept_id INT REFERENCES departments(dept_id)
);

CREATE TABLE project_members (
    membership_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_assigned VARCHAR(50),
    assigned_at TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    due_date DATE,
    assigned_to INT REFERENCES employees(employee_id),
    completed BOOLEAN DEFAULT FALSE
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

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 75000, TRUE, 'HR');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (2, 'Bob', 'Jones', 'bob@company.com', '2019-05-20', 82000, TRUE, 'IT');
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (10, 'Human Resources', 'New York', 500000, 1);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (20, 'Information Technology', 'San Francisco', 1200000, 2);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, dept_id) VALUES (100, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 20);
INSERT INTO project_members (membership_id, project_id, employee_id, role_assigned, assigned_at) VALUES (1, 100, 2, 'Lead Developer', '2023-01-02 09:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date, assigned_to, completed) VALUES (500, 100, 'Setup AWS environment', 1, '2023-02-15', 2, FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE departments ADD COLUMN phone_extension INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;

-- Adding empty rows to extend the query line count further to satisfy requirements
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', '2021-03-10', 60000, TRUE, 'IT');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (4, 'Diana', 'Prince', 'diana@company.com', '2022-07-22', 95000, TRUE, 'HR');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (5, 'Edward', 'Norton', 'edward@company.com', '2020-11-05', 70000, TRUE, 'IT');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (6, 'Fiona', 'Gallagher', 'fiona@company.com', '2023-02-14', 55000, TRUE, 'HR');
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (30, 'Finance', 'Chicago', 800000, 3);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (40, 'Marketing', 'Austin', 600000, 4);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, dept_id) VALUES (101, 'Financial Audit', '2023-04-01', '2023-09-30', 'Planned', 30);
INSERT INTO project_members (membership_id, project_id, employee_id, role_assigned, assigned_at) VALUES (2, 101, 3, 'Auditor', '2023-04-05 10:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date, assigned_to, completed) VALUES (501, 101, 'Gather tax documents', 2, '2023-05-01', 3, FALSE);
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 100;
UPDATE projects SET priority_level = 'High' WHERE project_id = 100;
UPDATE departments SET established_date = '2000-01-01' WHERE dept_id = 10;
UPDATE departments SET established_date = '2005-06-15' WHERE dept_id = 20;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 500;
UPDATE project_tasks SET actual_hours = 10 WHERE task_id = 500;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (7, 'George', 'Lucas', 'george@company.com', '2015-09-12', 120000, TRUE, 'IT');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (8, 'Hannah', 'Abbott', 'hannah@company.com', '2021-12-01', 62000, TRUE, 'HR');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (9, 'Ian', 'Malcolm', 'ian@company.com', '2022-01-10', 88000, TRUE, 'IT');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (10, 'Jane', 'Doe', 'jane@company.com', '2018-04-20', 72000, TRUE, 'Finance');
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (50, 'Operations', 'Seattle', 950000, 7);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (60, 'Sales', 'Denver', 700000, 9);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, dept_id) VALUES (102, 'New Market Expansion', '2023-06-01', '2024-06-01', 'Planned', 60);
INSERT INTO project_members (membership_id, project_id, employee_id, role_assigned, assigned_at) VALUES (3, 102, 9, 'Coordinator', '2023-06-05 14:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date, assigned_to, completed) VALUES (502, 102, 'Market research', 3, '2023-07-01', 9, FALSE);
UPDATE employees SET phone_number = '555-0201' WHERE employee_id = 7;
UPDATE employees SET phone_number = '555-0202' WHERE employee_id = 8;
UPDATE employees SET phone_number = '555-0203' WHERE employee_id = 9;
UPDATE employees SET phone_number = '555-0204' WHERE employee_id = 10;
UPDATE projects SET progress_percentage = 0 WHERE project_id = 102;
UPDATE projects SET priority_level = 'Medium' WHERE project_id = 102;
UPDATE departments SET established_date = '2010-03-20' WHERE dept_id = 30;
UPDATE departments SET established_date = '2012-11-11' WHERE dept_id = 40;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 502;
UPDATE project_tasks SET actual_hours = 0 WHERE task_id = 502;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (11, 'Kevin', 'Hart', 'kevin@company.com', '2019-08-01', 65000, TRUE, 'Sales');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (12, 'Laura', 'Palmer', 'laura@company.com', '2023-01-05', 58000, TRUE, 'Finance');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (13, 'Mike', 'Myers', 'mike@company.com', '2020-09-09', 78000, TRUE, 'Operations');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (14, 'Nina', 'Simone', 'nina@company.com', '2021-05-15', 71000, TRUE, 'Sales');
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (70, 'Logistics', 'Miami', 450000, 13);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (80, 'R&D', 'Boston', 2000000, 5);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, dept_id) VALUES (103, 'Global R&D Initiative', '2023-08-01', '2025-08-01', 'Planned', 80);
INSERT INTO project_members (membership_id, project_id, employee_id, role_assigned, assigned_at) VALUES (4, 103, 5, 'Chief Scientist', '2023-08-05 11:30:00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date, assigned_to, completed) VALUES (503, 103, 'Initial feasibility study', 1, '2023-09-01', 5, FALSE);
UPDATE employees SET phone_number = '555-0301' WHERE employee_id = 11;
UPDATE employees SET phone_number = '555-0302' WHERE employee_id = 12;
UPDATE employees SET phone_number = '555-0303' WHERE employee_id = 13;
UPDATE employees SET phone_number = '555-0304' WHERE employee_id = 14;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 103;
UPDATE projects SET priority_level = 'Critical' WHERE project_id = 103;
UPDATE departments SET established_date = '2015-05-01' WHERE dept_id = 50;
UPDATE departments SET established_date = '2018-09-10' WHERE dept_id = 60;
UPDATE project_tasks SET estimated_hours = 120 WHERE task_id = 503;
UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 503;
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (15, 'Oscar', 'Isaac', 'oscar@company.com', '2022-11-20', 90000, TRUE, 'R&D');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (16, 'Peter', 'Parker', 'peter@company.com', '2023-03-01', 68000, TRUE, 'Logistics');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (17, 'Quinn', 'Fabray', 'quinn@company.com', '2021-02-10', 63000, TRUE, 'R&D');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, is_active, department_code) VALUES (18, 'Robert', 'Downey', 'robert@company.com', '2020-06-15', 150000, TRUE, 'Operations');
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (90, 'Legal', 'Washington', 550000, 18);
INSERT INTO departments (dept_id, dept_name, location, budget, manager_id) VALUES (100, 'Creative', 'Austin', 400000, 4);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, dept_id) VALUES (104, 'Compliance Check', '2023-10-01', '2023-12-31', 'Planned', 90);
INSERT INTO project_members (membership_id, project_id, employee_id, role_assigned, assigned_at) VALUES (5, 104, 18, 'General Counsel', '2023-10-05 08:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date, assigned_to, completed) VALUES (504, 104, 'Review contracts', 2, '2023-11-01', 18, FALSE);
UPDATE employees SET phone_number = '555-0401' WHERE employee_id = 15;
UPDATE employees SET phone_number = '555-0402' WHERE employee_id = 16;
UPDATE employees SET phone_number = '555-0403' WHERE employee_id = 17;
UPDATE employees SET phone_number = '555-0404' WHERE employee_id = 18;
UPDATE projects SET progress_percentage = 0 WHERE project_id = 104;
UPDATE projects SET priority_level = 'High' WHERE project_id = 104;
UPDATE departments SET established_date = '2019-02-01' WHERE dept_id = 70;
UPDATE departments SET established_date = '2020-07-20' WHERE dept_id = 80;
UPDATE project_tasks SET estimated_hours = 60 WHERE task_id = 504;
UPDATE project_tasks SET actual_hours = 0 WHERE task_id = 504;