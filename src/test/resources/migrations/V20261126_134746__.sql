DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_details (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INT REFERENCES departments(dept_id),
    job_title VARCHAR(100),
    is_full_time BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    address_zip VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    lead_employee_id INT REFERENCES employee_details(employee_id),
    priority_level INT,
    budget_allocated NUMERIC(15, 2),
    status_code VARCHAR(20)
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employee_details(employee_id),
    assigned_date DATE DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100),
    work_percentage INT,
    UNIQUE(project_id, employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES employee_details(employee_id),
    due_date DATE,
    estimated_hours INT,
    completed BOOLEAN DEFAULT FALSE,
    severity_rank INT,
    notes TEXT
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_details TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employee_details TO developer_user;
GRANT SELECT, UPDATE ON projects TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE departments ADD COLUMN sync_id UUID;
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_tags TEXT[];
ALTER TABLE projects ADD COLUMN configuration_data TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN attachment_url VARCHAR(1024);

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (dept_name, dept_code) VALUES ('Finance', 'FIN');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (dept_name, dept_code) VALUES ('Operations', 'OPS');

INSERT INTO employee_details (first_name, last_name, email, hire_date, dept_id) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-01', 1);
INSERT INTO employee_details (first_name, last_name, email, hire_date, dept_id) VALUES ('Bob', 'Jones', 'bob@company.com', '2020-02-01', 2);
INSERT INTO employee_details (first_name, last_name, email, hire_date, dept_id) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2021-03-01', 3);
INSERT INTO employee_details (first_name, last_name, email, hire_date, dept_id) VALUES ('Diana', 'Prince', 'diana@company.com', '2021-04-01', 1);
INSERT INTO employee_details (first_name, last_name, email, hire_date, dept_id) VALUES ('Evan', 'Wright', 'evan@company.com', '2022-05-01', 4);

INSERT INTO projects (project_name, start_date, lead_employee_id) VALUES ('Cloud Migration', '2023-01-01', 1);
INSERT INTO projects (project_name, start_date, lead_employee_id) VALUES ('Office Renovation', '2023-02-01', 5);
INSERT INTO projects (project_name, start_date, lead_employee_id) VALUES ('Audit 2023', '2023-03-01', 3);
INSERT INTO projects (project_name, start_date, lead_employee_id) VALUES ('Recruitment Drive', '2023-04-01', 2);
INSERT INTO projects (project_name, start_date, lead_employee_id) VALUES ('DevOps Overhaul', '2023-05-01', 4);

INSERT INTO project_tasks (project_id, task_title, assigned_to) VALUES (1, 'Setup VPC', 1);
INSERT INTO project_tasks (project_id, task_title, assigned_to) VALUES (1, 'Database Sharding', 4);
INSERT INTO project_tasks (project_id, task_title, assigned_to) VALUES (2, 'Paint Walls', 5);
INSERT INTO project_tasks (project_id, task_title, assigned_to) VALUES (3, 'Review Ledgers', 3);
INSERT INTO project_tasks (project_id, task_title, assigned_to) VALUES (4, 'Screen Applicants', 2);

UPDATE employee_details SET salary = 95000 WHERE first_name = 'Alice';
UPDATE employee_details SET salary = 75000 WHERE first_name = 'Bob';
UPDATE employee_details SET salary = 85000 WHERE first_name = 'Charlie';
UPDATE employee_details SET salary = 92000 WHERE first_name = 'Diana';
UPDATE employee_details SET salary = 60000 WHERE first_name = 'Evan';

UPDATE projects SET budget_allocated = 500000 WHERE project_name = 'Cloud Migration';
UPDATE projects SET budget_allocated = 150000 WHERE project_name = 'Office Renovation';
UPDATE projects SET budget_allocated = 20000 WHERE project_name = 'Audit 2023';
UPDATE projects SET budget_allocated = 50000 WHERE project_name = 'Recruitment Drive';
UPDATE projects SET budget_allocated = 100000 WHERE project_name = 'DevOps Overhaul';

UPDATE project_tasks SET completed = TRUE WHERE task_title = 'Setup VPC';
UPDATE project_tasks SET completed = TRUE WHERE task_title = 'Paint Walls';

UPDATE departments SET office_location = 'Building A' WHERE dept_code = 'ENG';
UPDATE departments SET office_location = 'Building B' WHERE dept_code = 'HR';
UPDATE departments SET office_location = 'Building C' WHERE dept_code = 'FIN';
UPDATE departments SET office_location = 'Building D' WHERE dept_code = 'MKT';
UPDATE departments SET office_location = 'Building E' WHERE dept_code = 'OPS';