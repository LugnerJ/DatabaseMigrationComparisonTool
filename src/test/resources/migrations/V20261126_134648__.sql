DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS junior_developer_user;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    department_code VARCHAR(10)
);

CREATE TABLE company_departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location_city VARCHAR(100),
    budget NUMERIC(20, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    deadline DATE,
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(255)
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255),
    assigned_to INT REFERENCES employees(employee_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;

GRANT SELECT ON employees TO junior_developer_user;
GRANT SELECT ON projects TO junior_developer_user;
GRANT SELECT, UPDATE ON project_tasks TO junior_developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN internal_rank INT DEFAULT 1;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);

ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 3;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN external_client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN project_notes TEXT;
ALTER TABLE projects ADD COLUMN estimated_total_cost NUMERIC(15, 2);

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN quality_score INT DEFAULT 0;

ALTER TABLE company_departments ADD COLUMN manager_employee_id INT;
ALTER TABLE company_departments ADD COLUMN building_floor INT;
ALTER TABLE company_departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN department_group VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (2, 'Jane', 'Smith', 'jane.smith@corp.com', 92000.00);
INSERT INTO company_departments (dept_id, dept_name, location_city, budget) VALUES (101, 'Engineering', 'New York', 5000000.00);
INSERT INTO projects (project_id, project_name, manager_id) VALUES (1001, 'System Migration', 2);
INSERT INTO project_tasks (task_id, project_id, task_title, assigned_to) VALUES (5001, 1001, 'Database Schema Setup', 1);

UPDATE employees SET salary = salary * 1.05 WHERE salary < 90000;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 5001;
UPDATE projects SET project_notes = 'High priority initiative' WHERE project_id = 1001;
UPDATE company_departments SET budget = budget + 100000 WHERE dept_id = 101;
UPDATE project_members SET role_description = 'Lead Architect' WHERE member_id = 1;

INSERT INTO project_tasks (task_id, project_id, task_title, assigned_to) VALUES (5002, 1001, 'Security Review', 2);
INSERT INTO project_tasks (task_id, project_id, task_title, assigned_to) VALUES (5003, 1001, 'Documentation', 1);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (3, 'Alice', 'Brown', 'alice.b@corp.com', 78000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, salary) VALUES (4, 'Bob', 'White', 'bob.w@corp.com', 72000.00);
INSERT INTO company_departments (dept_id, dept_name, location_city, budget) VALUES (102, 'HR', 'London', 2000000.00);
INSERT INTO projects (project_id, project_name, manager_id) VALUES (1002, 'Employee Onboarding', 1);
INSERT INTO project_tasks (task_id, project_id, task_title, assigned_to) VALUES (5004, 1002, 'Interview Scheduling', 3);
INSERT INTO project_tasks (task_id, project_id, task_title, assigned_to) VALUES (5005, 1002, 'Contract Drafting', 4);

ALTER TABLE employees RENAME COLUMN internal_rank TO corporate_grade;
ALTER TABLE projects RENAME COLUMN external_client_name TO client_org;
ALTER TABLE project_tasks RENAME COLUMN quality_score TO verification_score;

UPDATE employees SET corporate_grade = 2 WHERE salary > 80000;
UPDATE project_tasks SET priority_label = 'URGENT' WHERE task_id = 5001;
UPDATE projects SET estimated_total_cost = 250000.00 WHERE project_id = 1001;
UPDATE company_departments SET contact_email = 'hr@corp.com' WHERE dept_id = 102;
UPDATE employees SET office_building = 'Main-A' WHERE employee_id < 3;