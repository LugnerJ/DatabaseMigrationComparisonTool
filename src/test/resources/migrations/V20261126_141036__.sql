DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    commented_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    hours_allocated INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT, INSERT ON projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO analyst_user;
GRANT SELECT, INSERT ON task_comments TO analyst_user;

INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (2, 'Marketing', 'London', 250000);
INSERT INTO departments (department_id, department_name, location_city, budget) VALUES (3, 'Human Resources', 'Tokyo', 150000);

INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (101, 1, 'John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000, 'Senior Developer');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 92000, 'Tech Lead');
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (103, 2, 'Alice', 'Brown', 'alice.brown@company.com', '2019-11-10', 70000, 'Designer');

INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, department_id, priority_level) VALUES (2, 'Brand Overhaul', '2023-06-01', '2024-06-01', 2, 2);

INSERT INTO tasks (task_id, project_id, title, description, assigned_to, status, due_date) VALUES (5001, 1, 'Setup VPC', 'Configure network infrastructure', 101, 'Completed', '2023-02-01');
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, status, due_date) VALUES (5002, 1, 'Data Migration', 'Move data to RDS', 102, 'In Progress', '2023-11-30');
INSERT INTO tasks (task_id, project_id, title, description, assigned_to, status, due_date) VALUES (5003, 2, 'Design Homepage', 'Create mockup for UI', 103, 'Pending', '2023-07-15');

INSERT INTO task_comments (comment_id, task_id, comment_text, commented_by, created_at) VALUES (1, 5001, 'VPC set up successfully.', 101, '2023-02-02 10:00:00');
INSERT INTO task_comments (comment_id, task_id, comment_text, commented_by, created_at) VALUES (2, 5002, 'Waiting for permissions.', 102, '2023-10-10 14:30:00');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (1, 1, 101, 'Backend Lead', 500);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (2, 1, 102, 'Architect', 400);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, hours_allocated) VALUES (3, 2, 103, 'Lead Designer', 300);

ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_urgent BOOLEAN;
ALTER TABLE departments ADD COLUMN tax_id_code VARCHAR(50);

UPDATE employees SET manager_id = 102 WHERE employee_id = 101;
UPDATE employees SET active_status = TRUE WHERE employee_id IN (101, 102, 103);
UPDATE projects SET is_confidential = FALSE WHERE project_id = 1;
UPDATE tasks SET severity_score = 5 WHERE task_id = 5001;
UPDATE task_comments SET is_urgent = FALSE WHERE comment_id = 1;
UPDATE departments SET tax_id_code = 'TX-1001' WHERE department_id = 1;

ALTER TABLE employees ADD COLUMN office_building_number INTEGER;
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_contact_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN complexity_factor FLOAT;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);

UPDATE employees SET office_building_number = 4;
UPDATE departments SET head_of_department = 'Dr. Smith' WHERE department_id = 1;
UPDATE projects SET client_contact_name = 'External Corp' WHERE project_id = 1;
UPDATE tasks SET complexity_factor = 1.5 WHERE task_id = 5001;
UPDATE task_comments SET edit_count = 0;
UPDATE project_assignments SET phase_name = 'Initial';

ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN verification_hash TEXT;
ALTER TABLE task_comments ADD COLUMN encryption_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN billable_rate NUMERIC(10,2);

UPDATE employees SET pension_fund_id = 'PF-999';
UPDATE departments SET region_code = 'US-EAST';
UPDATE projects SET external_reference_id = 'REF-777';
UPDATE tasks SET verification_hash = 'sha256-abc12345';
UPDATE task_comments SET encryption_level = 1;
UPDATE project_assignments SET billable_rate = 150.00;

ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN archived_status BOOLEAN;
ALTER TABLE task_comments ADD COLUMN read_receipt BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN weekly_capacity INTEGER;

UPDATE employees SET last_login_time = CURRENT_TIMESTAMP;
UPDATE departments SET floor_number = 2;
UPDATE projects SET budget_estimate = 100000.00;
UPDATE tasks SET archived_status = FALSE;
UPDATE task_comments SET read_receipt = TRUE;
UPDATE project_assignments SET weekly_capacity = 40;

ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN secondary_department_id INTEGER;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN session_id VARCHAR(64);
ALTER TABLE project_assignments ADD COLUMN mentor_id INTEGER;

UPDATE employees SET remote_work_eligibility = TRUE;
UPDATE departments SET internal_mail_code = 'MAIL-01';
UPDATE projects SET secondary_department_id = 2;
UPDATE tasks SET priority_label = 'HIGH';
UPDATE task_comments SET session_id = 'SESSION-ABC';
UPDATE project_assignments SET mentor_id = 102;