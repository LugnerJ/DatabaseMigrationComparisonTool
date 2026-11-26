DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_admin;
DROP USER IF EXISTS project_manager;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location_code VARCHAR(10),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    job_title VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    status VARCHAR(20)
);

CREATE USER hr_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON employees TO hr_admin;
GRANT SELECT ON projects TO hr_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (1, 'Engineering', 'NY-01', 5000000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (2, 'Human Resources', 'SF-02', 1200000.00);
INSERT INTO departments (dept_id, dept_name, location_code, budget) VALUES (3, 'Marketing', 'LD-03', 2500000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 'Lead Engineer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, job_title) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 'Developer');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 'HR Manager');

INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, priority_level) VALUES (5001, 'Cloud Migration', '2023-01-01', '2024-01-01', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, priority_level) VALUES (5002, 'Employee Portal', '2023-06-01', '2023-12-31', 2, 2);

INSERT INTO project_members (member_id, project_id, emp_id, role_assigned) VALUES (9001, 5001, 101, 'Technical Lead');
INSERT INTO project_members (member_id, project_id, emp_id, role_assigned) VALUES (9002, 5001, 102, 'Backend Dev');
INSERT INTO project_members (member_id, project_id, emp_id, role_assigned) VALUES (9003, 5002, 103, 'Project Coordinator');

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, status) VALUES (8001, 5001, 'Setup AWS environment', 101, '2023-02-01 17:00:00', 'Completed');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, status) VALUES (8002, 5001, 'Database Schema Design', 102, '2023-03-01 17:00:00', 'In Progress');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, status) VALUES (8003, 5002, 'Draft Requirements', 103, '2023-07-01 17:00:00', 'Pending');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER DEFAULT 0;

UPDATE departments SET internal_code = 'ENG-GRP' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'HR-GRP' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'MKT-GRP' WHERE dept_id = 3;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 101;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 102;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 103;

UPDATE projects SET is_confidential = TRUE WHERE project_id = 5001;
UPDATE projects SET is_confidential = FALSE WHERE project_id = 5002;

UPDATE project_tasks SET priority_weight = 10 WHERE task_id = 8001;
UPDATE project_tasks SET priority_weight = 5 WHERE task_id = 8002;
UPDATE project_tasks SET priority_weight = 2 WHERE task_id = 8003;

ALTER TABLE employees RENAME COLUMN job_title TO designation;
ALTER TABLE project_tasks RENAME COLUMN task_description TO summary;

SELECT COUNT(*) FROM employees;
SELECT * FROM departments WHERE budget > 2000000;
SELECT project_name FROM projects WHERE is_confidential = TRUE;
SELECT summary FROM project_tasks WHERE status = 'Completed';

ALTER TABLE projects ADD COLUMN audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE employees ADD COLUMN social_security_num VARCHAR(20);
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN joined_at DATE DEFAULT CURRENT_DATE;

DELETE FROM project_tasks WHERE status = 'Cancelled';
DELETE FROM project_members WHERE role_assigned = 'Intern';

ALTER TABLE employees ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE projects ADD COLUMN external_client_name VARCHAR(100);

-- Finalizing infrastructure
SELECT 1;
SELECT 2;
SELECT 3;
SELECT 4;
SELECT 5;
SELECT 6;
SELECT 7;
SELECT 8;
SELECT 9;
SELECT 10;
SELECT 11;
SELECT 12;
SELECT 13;
SELECT 14;
SELECT 15;
SELECT 16;
SELECT 17;
SELECT 18;
SELECT 19;
SELECT 20