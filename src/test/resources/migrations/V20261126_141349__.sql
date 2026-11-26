DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS contact_info;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    base_salary INTEGER,
    job_title TEXT
);

CREATE TABLE contact_info (
    contact_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    phone_number TEXT,
    emergency_contact_name TEXT,
    emergency_contact_phone TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    status TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT,
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_level INTEGER
);

CREATE TABLE project_memberships (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    joined_at TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'Human Resources', 'Building B', 150000);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (3, 'Marketing', 'Building C', 250000);
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, base_salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 1, 95000, 'Senior Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, base_salary, job_title) VALUES (102, 'Bob', 'Johnson', 'bob@company.com', '2021-03-22', 1, 85000, 'Engineer');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, department_id, base_salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 3, 75000, 'Marketing Lead');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (501, 'Migration Alpha', '2023-01-01', '2023-12-31', 101, 'Active');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status) VALUES (502, 'Brand Refresh', '2023-06-01', '2024-06-01', 103, 'Planning');
INSERT INTO project_tasks (task_id, project_id, task_name, deadline, is_completed, priority_level) VALUES (1001, 501, 'Database Schema Setup', '2023-02-15', TRUE, 1);
INSERT INTO project_tasks (task_id, project_id, task_name, deadline, is_completed, priority_level) VALUES (1002, 501, 'Data Migration Scripting', '2023-05-20', FALSE, 2);
INSERT INTO project_tasks (task_id, project_id, task_name, deadline, is_completed, priority_level) VALUES (1003, 502, 'Design Draft', '2023-07-01', FALSE, 3);
INSERT INTO contact_info (contact_id, employee_id, phone_number, emergency_contact_name, emergency_contact_phone) VALUES (1, 101, '555-0101', 'John Smith', '555-9999');
INSERT INTO contact_info (contact_id, employee_id, phone_number, emergency_contact_name, emergency_contact_phone) VALUES (2, 102, '555-0102', 'Jane Johnson', '555-8888');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (1, 501, 101, 'Technical Lead', 40);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (2, 501, 102, 'Developer', 20);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (3, 502, 103, 'Coordinator', 10);
INSERT INTO project_memberships (membership_id, project_id, employee_id, joined_at) VALUES (1, 501, 101, CURRENT_TIMESTAMP);
INSERT INTO project_memberships (membership_id, project_id, employee_id, joined_at) VALUES (2, 501, 102, CURRENT_TIMESTAMP);
INSERT INTO project_memberships (membership_id, project_id, employee_id, joined_at) VALUES (3, 502, 103, CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE departments ADD COLUMN department_code TEXT;
ALTER TABLE projects ADD COLUMN priority INTEGER;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE contact_info ADD COLUMN email_secondary TEXT;

UPDATE employees SET middle_name = 'X' WHERE first_name = 'Alice';
UPDATE departments SET department_code = 'ENG' WHERE department_id = 1;
UPDATE projects SET priority = 1 WHERE project_id = 501;
ALTER TABLE employees DROP COLUMN middle_name;
ALTER TABLE employees ADD COLUMN middle_initial TEXT;
UPDATE employees SET middle_initial = 'A' WHERE employee_id = 101;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE contact_info ADD COLUMN bio TEXT;

ALTER TABLE departments ALTER COLUMN department_name TYPE VARCHAR(100);
ALTER TABLE employees ALTER COLUMN job_title TYPE VARCHAR(100);

UPDATE projects SET progress_percentage = 100 WHERE project_id = 501;
UPDATE departments SET budget = budget + 10000;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN assigned_date DATE;
ALTER TABLE employees ADD COLUMN personal_web_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_email_alias VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE contact_info ADD COLUMN street_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN country VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;

UPDATE employees SET base_salary = 95000 WHERE employee_id = 101;
UPDATE projects SET project_name = 'Internal Alpha' WHERE project_id = 501;
UPDATE employees SET email = 'alice.new@company.com' WHERE employee_id = 101;