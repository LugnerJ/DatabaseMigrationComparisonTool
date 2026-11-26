DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    start_date DATE,
    deadline DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    is_complete BOOLEAN DEFAULT FALSE,
    hours_estimated INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_date DATE
);
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'HR', 'Building B', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Marketing', 'Building C', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO employees VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, '2020-01-10', 95000, 'Active');
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, '2021-03-15', 92000, 'Active');
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'abrown@corp.com', 2, '2019-11-20', 75000, 'Active');
INSERT INTO projects VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 101);
INSERT INTO projects VALUES (5002, 'Brand Refresh', '2023-06-01', '2023-09-01', 2, 103);
INSERT INTO project_tasks VALUES (1, 5001, 'Setup environment', 101, TRUE, 40);
INSERT INTO project_tasks VALUES (2, 5001, 'Database migration', 102, FALSE, 120);
INSERT INTO project_tasks VALUES (3, 5002, 'Logo design', 103, FALSE, 80);
INSERT INTO project_assignments VALUES (10001, 5001, 101, 'Lead', '2023-01-01');
INSERT INTO project_assignments VALUES (10002, 5001, 102, 'Developer', '2023-01-05');
INSERT INTO project_assignments VALUES (10003, 5002, 103, 'Manager', '2023-06-01');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_head INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN has_parking BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN expected_completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN cost_actual NUMERIC(12, 2);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN skill_required VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN assignment_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
COMMIT;