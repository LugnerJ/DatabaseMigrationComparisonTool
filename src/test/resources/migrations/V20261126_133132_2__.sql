DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE department_members (
    member_id INT PRIMARY KEY,
    dept_id INT,
    employee_id INT,
    role_description TEXT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INT,
    manager_id INT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT,
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    author_id INT
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    allocation_percentage INT
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON department_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Finance', 'Building C', 300000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, salary, job_title) VALUES (101, 'Alice', 'Smith', 'alice.smith@example.com', 95000.00, 'Lead Developer');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, job_title) VALUES (102, 'Bob', 'Jones', 'bob.jones@example.com', 85000.00, 'Marketing Specialist');
INSERT INTO employees (employee_id, first_name, last_name, email, salary, job_title) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@example.com', 75000.00, 'Financial Analyst');

INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (1, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (2, 'Ad Campaign', '2023-03-01', '2023-06-01', 2, 102);

INSERT INTO project_tasks (task_id, project_id, task_name, description, due_date, status) VALUES (5001, 1, 'Architecture Design', 'Define system layout', '2023-02-01 12:00:00', 'COMPLETED');
INSERT INTO project_tasks (task_id, project_id, task_name, description, due_date, status) VALUES (5002, 1, 'Infrastructure Provisioning', 'Setup AWS env', '2023-03-15 17:00:00', 'IN_PROGRESS');
INSERT INTO project_tasks (task_id, project_id, task_name, description, due_date, status) VALUES (5003, 2, 'Creative Review', 'Review ad copy', '2023-04-01 09:00:00', 'PENDING');

INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9001, 5001, 'Approved by stakeholders', 101);
INSERT INTO task_comments (comment_id, task_id, comment_text, author_id) VALUES (9002, 5002, 'Delayed by 2 days', 101);

INSERT INTO department_members (member_id, dept_id, employee_id, role_description) VALUES (1, 1, 101, 'Manager');
INSERT INTO department_members (member_id, dept_id, employee_id, role_description) VALUES (2, 2, 102, 'Specialist');
INSERT INTO department_members (member_id, dept_id, employee_id, role_description) VALUES (3, 3, 103, 'Analyst');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, allocation_percentage) VALUES (1, 1, 101, 100);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, allocation_percentage) VALUES (2, 2, 102, 50);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_employee_id INT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN assignee_id INT;
ALTER TABLE project_assignments ADD COLUMN role_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE projects ADD COLUMN budget_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approved_by INT;
ALTER TABLE employees ADD COLUMN social_security_number_mask VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_id INT;
ALTER TABLE departments ADD COLUMN sector_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN recurrence_rule TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(1000);
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INT;