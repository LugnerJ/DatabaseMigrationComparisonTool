DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    deadline TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    hours_allocated NUMERIC(5, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 200000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'j.doe@company.com', '2020-01-15', 85000.00, 1);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', '2019-03-22', 92000.00, 1);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'a.brown@company.com', '2021-06-10', 75000.00, 2);
INSERT INTO employees VALUES (104, 'Bob', 'White', 'b.white@company.com', '2022-09-01', 60000.00, 3);
INSERT INTO employees VALUES (105, 'Charlie', 'Black', 'c.black@company.com', '2023-01-10', 65000.00, 2);
INSERT INTO employees VALUES (106, 'Dave', 'Green', 'd.green@company.com', '2023-05-01', 70000.00, 4);

INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active', 1);
INSERT INTO projects VALUES (2, 'Brand Refresh', '2023-02-01', '2023-08-01', 'Planning', 2);
INSERT INTO projects VALUES (3, 'HR Portal', '2023-03-01', '2023-10-01', 'Active', 3);
INSERT INTO projects VALUES (4, 'Sales Tracker', '2023-06-01', '2023-12-01', 'Active', 4);

INSERT INTO project_members VALUES (1, 1, 101, 'Lead');
INSERT INTO project_members VALUES (2, 1, 102, 'Developer');
INSERT INTO project_members VALUES (3, 2, 103, 'Designer');
INSERT INTO project_members VALUES (4, 3, 104, 'Manager');
INSERT INTO project_members VALUES (5, 4, 106, 'Sales Lead');

INSERT INTO project_tasks VALUES (1, 1, 'Setup AWS', 'Configure VPC and subnets', 101, 1, '2023-02-01 17:00:00');
INSERT INTO project_tasks VALUES (2, 1, 'Database Migration', 'Move data to RDS', 102, 2, '2023-03-01 17:00:00');
INSERT INTO project_tasks VALUES (3, 2, 'Logo Design', 'Create new company logo', 103, 1, '2023-04-01 17:00:00');
INSERT INTO project_tasks VALUES (4, 3, 'Requirement Gathering', 'Interview HR staff', 104, 2, '2023-04-15 17:00:00');
INSERT INTO project_tasks VALUES (5, 4, 'Sales Meeting', 'Prepare quarterly report', 106, 3, '2023-12-31 17:00:00');

INSERT INTO project_assignments VALUES (1, 1, 101, 40.00, TRUE);
INSERT INTO project_assignments VALUES (2, 2, 102, 80.00, TRUE);
INSERT INTO project_assignments VALUES (3, 3, 103, 20.00, TRUE);
INSERT INTO project_assignments VALUES (4, 4, 104, 10.00, TRUE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);

UPDATE departments SET contact_person = 'Manager 1' WHERE department_id = 1;
UPDATE departments SET contact_person = 'Manager 2' WHERE department_id = 2;
UPDATE departments SET contact_person = 'Manager 3' WHERE department_id = 3;
UPDATE departments SET contact_person = 'Manager 4' WHERE department_id = 4;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 103;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 104;
UPDATE employees SET phone_number = '555-0105' WHERE employee_id = 105;
UPDATE employees SET phone_number = '555-0106' WHERE employee_id = 106;

UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 25000.00 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 15000.00 WHERE project_id = 3;
UPDATE projects SET budget_estimate = 40000.00 WHERE project_id = 4;

GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_role;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_members TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_role;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_role;
GRANT manager_role TO analyst_user;

UPDATE projects SET status = 'Completed' WHERE project_id = 2;
UPDATE departments SET budget = budget + 10000.00 WHERE department_id = 1;
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;

SELECT count(*) FROM departments;
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM project_assignments;
SELECT * FROM employees WHERE salary > 70000;
SELECT * FROM projects WHERE status = 'Active';
SELECT * FROM project_tasks ORDER BY priority ASC;
SELECT * FROM employees INNER JOIN departments ON employees.department_id = departments.department_id;
SELECT * FROM projects LEFT JOIN project_members ON projects.project_id = project_members.project_id;
SELECT * FROM employees WHERE last_name LIKE 'S%';
SELECT * FROM projects WHERE end_date > CURRENT_DATE;