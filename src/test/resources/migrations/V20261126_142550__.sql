DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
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
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    proj_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20)
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    deadline TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-01', 85000, 'Senior Dev');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-15', 75000, 'Dev');
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 101, 'Active');
INSERT INTO projects VALUES (2, 'Brand Campaign', '2023-06-01', '2023-09-01', 102, 'Planning');
INSERT INTO project_tasks VALUES (1, 1, 'Setup CI/CD', 1, 101, '2023-02-01');
INSERT INTO project_tasks VALUES (2, 1, 'Database Refactor', 2, 102, '2023-03-01');
INSERT INTO project_tasks VALUES (3, 2, 'Design Assets', 1, 102, '2023-07-01');
INSERT INTO project_tasks VALUES (4, 1, 'Load Testing', 3, 101, '2023-11-01');
INSERT INTO project_tasks VALUES (5, 2, 'Ad Copywriting', 2, 101, '2023-08-01');
INSERT INTO project_tasks VALUES (6, 1, 'Security Audit', 1, 102, '2023-12-01');
INSERT INTO project_tasks VALUES (7, 2, 'Social Media Blast', 2, 101, '2023-08-15');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE projects SET priority_level = 1 WHERE proj_id = 1;
UPDATE projects SET priority_level = 2 WHERE proj_id = 2;
UPDATE project_tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE project_tasks SET estimated_hours = 80 WHERE task_id = 2;
UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 3;
UPDATE project_tasks SET estimated_hours = 30 WHERE task_id = 4;
UPDATE project_tasks SET estimated_hours = 15 WHERE task_id = 5;
UPDATE project_tasks SET estimated_hours = 60 WHERE task_id = 6;
UPDATE project_tasks SET estimated_hours = 10 WHERE task_id = 7;

INSERT INTO project_members VALUES (1, 1, 101, 'Lead', CURRENT_TIMESTAMP);
INSERT INTO project_members VALUES (2, 1, 102, 'Member', CURRENT_TIMESTAMP);
INSERT INTO project_members VALUES (3, 2, 102, 'Lead', CURRENT_TIMESTAMP);

ALTER TABLE employees RENAME COLUMN job_title TO designation;
ALTER TABLE projects RENAME COLUMN status TO current_phase;
ALTER TABLE project_tasks RENAME COLUMN task_description TO summary;

COMMIT;