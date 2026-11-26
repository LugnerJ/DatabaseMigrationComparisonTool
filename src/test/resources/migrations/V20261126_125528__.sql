DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(employee_id),
    deadline TIMESTAMP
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
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000, TRUE);
INSERT INTO employees VALUES (102, 'Bob', 'Johnson', 'bob@company.com', 1, '2021-03-22', 78000, TRUE);
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-06-01', '2024-06-01', 1, 'In Progress');
INSERT INTO project_tasks VALUES (501, 1, 'Setup Kubernetes Cluster', 1, 101, '2023-12-31 23:59:59');
INSERT INTO project_tasks VALUES (502, 1, 'Database Schema Design', 2, 102, '2023-11-30 23:59:59');
INSERT INTO project_tasks VALUES (503, 1, 'Load Balancing Configuration', 3, 101, '2024-01-15 12:00:00');
INSERT INTO project_tasks VALUES (504, 1, 'Security Hardening', 1, 102, '2024-02-01 09:00:00');
INSERT INTO project_tasks VALUES (505, 1, 'API Gateway Integration', 2, 101, '2024-02-15 17:00:00');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 102;
UPDATE employees SET internal_code = 'ENG-001' WHERE employee_id = 101;
UPDATE employees SET internal_code = 'ENG-002' WHERE employee_id = 102;
UPDATE departments SET manager_id = 101 WHERE department_id = 1;
UPDATE projects SET priority_level = 5 WHERE project_id = 1;

INSERT INTO project_members VALUES (1, 1, 101, 'Lead', '2023-06-01');
INSERT INTO project_members VALUES (2, 1, 102, 'Support', '2023-06-01');

SELECT count(*) FROM employees WHERE salary > 50000;
SELECT project_name, status FROM projects WHERE status = 'In Progress';
SELECT * FROM project_tasks ORDER BY deadline ASC;
SELECT department_name, office_location FROM departments;
SELECT first_name, last_name, email FROM employees;

ALTER TABLE employees RENAME COLUMN email TO contact_email;
ALTER TABLE projects RENAME COLUMN project_name TO title;
ALTER TABLE project_tasks RENAME COLUMN task_name TO summary;

SELECT count(*) FROM project_tasks WHERE priority < 3;
SELECT count(*) FROM project_members WHERE role = 'Lead';
SELECT sum(salary) FROM employees;
SELECT avg(salary) FROM employees;

INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 3, '2022-07-10', 60000, TRUE);
INSERT INTO projects VALUES (2, 'Recruitment Drive', '2024-01-01', '2024-12-31', 3, 'Pending');
INSERT INTO project_tasks VALUES (601, 2, 'Candidate Sourcing', 1, 103, '2024-06-30 18:00:00');

SELECT e.first_name, e.last_name, d.department_name FROM employees e JOIN departments d ON e.department_id = d.department_id;
SELECT p.title, t.summary FROM projects p LEFT JOIN project_tasks t ON p.project_id = t.project_id;

ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
UPDATE employees SET remote_worker = TRUE WHERE employee_id = 101;
UPDATE employees SET remote_worker = FALSE WHERE employee_id = 102;
UPDATE employees SET remote_worker = TRUE WHERE employee_id = 103;

SELECT count(*) FROM employees WHERE remote_worker = TRUE;
SELECT count(*) FROM employees WHERE remote_worker = FALSE;

ALTER TABLE departments RENAME TO company_departments;
ALTER TABLE employees RENAME TO company_employees;
ALTER TABLE projects RENAME TO company_projects;
ALTER TABLE project_tasks RENAME TO company_tasks;
ALTER TABLE project_members RENAME TO company_project_members;