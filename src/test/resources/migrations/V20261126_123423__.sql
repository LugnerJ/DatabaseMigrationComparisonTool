DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS analyst_user;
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
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER
);
CREATE USER manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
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
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 150000, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (5, 'Research', 'Building E', 600000, CURRENT_TIMESTAMP, TRUE);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Senior Engineer');
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2019-03-22', 1, 85000, 'Engineer');
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2021-06-10', 2, 75000, 'Marketing Specialist');
INSERT INTO employees VALUES (104, 'David', 'Davis', 'david@company.com', '2018-11-05', 3, 70000, 'HR Manager');
INSERT INTO employees VALUES (105, 'Eve', 'Evans', 'eve@company.com', '2022-02-12', 4, 80000, 'Sales Rep');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 101);
INSERT INTO projects VALUES (2, 'Social Campaign', '2023-03-01', '2023-09-01', 2, 103);
INSERT INTO projects VALUES (3, 'Recruitment Drive', '2023-04-01', '2023-10-01', 3, 104);
INSERT INTO projects VALUES (4, 'Global Sales Expansion', '2023-05-01', '2024-05-01', 1, 105);
INSERT INTO projects VALUES (5, 'R&D Innovation', '2023-06-01', '2025-06-01', 2, 101);
INSERT INTO project_tasks VALUES (1, 1, 'Setup Servers', 101, '2023-02-01', 'Completed');
INSERT INTO project_tasks VALUES (2, 1, 'Data Migration', 102, '2023-03-01', 'In Progress');
INSERT INTO project_tasks VALUES (3, 2, 'Content Creation', 103, '2023-04-01', 'Pending');
INSERT INTO project_tasks VALUES (4, 3, 'Interview Candidates', 104, '2023-05-01', 'In Progress');
INSERT INTO project_tasks VALUES (5, 4, 'Market Research', 105, '2023-06-01', 'Pending');
INSERT INTO project_assignments VALUES (1, 1, 101, 'Lead', 100);
INSERT INTO project_assignments VALUES (2, 1, 102, 'Support', 50);
INSERT INTO project_assignments VALUES (3, 2, 103, 'Lead', 100);
INSERT INTO project_assignments VALUES (4, 3, 104, 'Lead', 100);
INSERT INTO project_assignments VALUES (5, 4, 105, 'Lead', 100);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_per_week INTEGER;
UPDATE departments SET internal_code = 'ENG-01' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-02' WHERE department_id = 2;
UPDATE departments SET internal_code = 'HR-03' WHERE department_id = 3;
UPDATE departments SET internal_code = 'SAL-04' WHERE department_id = 4;
UPDATE departments SET internal_code = 'RND-05' WHERE department_id = 5;
UPDATE employees SET phone_number = '555-0001' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0002' WHERE employee_id = 102;
UPDATE employees SET phone_number = '555-0003' WHERE employee_id = 103;
UPDATE employees SET phone_number = '555-0004' WHERE employee_id = 104;
UPDATE employees SET phone_number = '555-0005' WHERE employee_id = 105;
UPDATE projects SET budget_estimate = 100000 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 50000 WHERE project_id = 2;
UPDATE projects SET budget_estimate = 20000 WHERE project_id = 3;
UPDATE projects SET budget_estimate = 200000 WHERE project_id = 4;
UPDATE projects SET budget_estimate = 500000 WHERE project_id = 5;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 1;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 2;
UPDATE project_tasks SET priority_level = 3 WHERE task_id = 3;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 4;
UPDATE project_tasks SET priority_level = 1 WHERE task_id = 5;
UPDATE project_assignments SET hours_per_week = 40 WHERE assignment_id = 1;
UPDATE project_assignments SET hours_per_week = 20 WHERE assignment_id = 2;
UPDATE project_assignments SET hours_per_week = 40 WHERE assignment_id = 3;
UPDATE project_assignments SET hours_per_week = 40 WHERE assignment_id = 4;
UPDATE project_assignments SET hours_per_week = 40 WHERE assignment_id = 5;
SELECT * FROM departments;
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM project_assignments;
COMMIT;