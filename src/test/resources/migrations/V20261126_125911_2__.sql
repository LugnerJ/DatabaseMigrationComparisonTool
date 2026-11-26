DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(100),
    description TEXT,
    phone_extension INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50),
    department_head_id INTEGER,
    office_room VARCHAR(20),
    is_full_time BOOLEAN,
    years_of_service INTEGER
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(20),
    budget_allocated NUMERIC(15, 2),
    lead_developer_id INTEGER REFERENCES employees(emp_id),
    is_confidential BOOLEAN,
    project_code VARCHAR(10),
    documentation_url VARCHAR(255)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200),
    assigned_to_id INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    status VARCHAR(20),
    complexity_level INTEGER,
    notes TEXT,
    is_milestone BOOLEAN,
    created_by VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(100),
    start_date DATE,
    end_date DATE,
    is_primary BOOLEAN,
    allocation_percentage INTEGER,
    approved_by VARCHAR(50),
    comments TEXT
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A', CURRENT_TIMESTAMP, TRUE, 'Alice Smith', 'Core Product Development', 101);
INSERT INTO departments VALUES (2, 'Marketing', 250000.00, 'Building B', CURRENT_TIMESTAMP, TRUE, 'Bob Jones', 'Brand Management', 102);
INSERT INTO employees VALUES (101, 1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000.00, 'Engineer', NULL, 'A-101', TRUE, 4);
INSERT INTO employees VALUES (102, 2, 'Jane', 'Roe', 'jroe@corp.com', '2021-03-22', 75000.00, 'Manager', NULL, 'B-202', TRUE, 3);
INSERT INTO projects VALUES (500, 1, 'Cloud Migration', '2023-01-01', '2024-01-01', 1, 'Active', 100000.00, 101, FALSE, 'CM01', 'https://wiki.internal/cm');
INSERT INTO project_tasks VALUES (1001, 500, 'Setup Database', 101, '2023-02-01 09:00:00', 40, 'In Progress', 5, 'Initial schema setup', TRUE, 'admin');
INSERT INTO project_assignments VALUES (9001, 500, 101, 'Lead Architect', '2023-01-01', '2024-01-01', TRUE, 100, 'HR_System', 'Primary assignment');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN requires_audit BOOLEAN;
ALTER TABLE projects ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE projects ADD COLUMN archived BOOLEAN;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN reporting_line VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_email_alias VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN external_ticket_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN skill_tags VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN security_clearance_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;

INSERT INTO departments (dept_id, name, budget, location, cost_center_code, floor_number) VALUES (3, 'Human Resources', 150000.00, 'Building C', 'HR-99', 1);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, remote_work_status) VALUES (103, 3, 'Eve', 'User', 'eve@corp.com', 60000.00, TRUE);
INSERT INTO projects (project_id, dept_id, name, version_number, archived) VALUES (501, 2, 'Spring Campaign', 1, FALSE);
INSERT INTO project_tasks (task_id, project_id, title, priority_score, validation_required) VALUES (1002, 501, 'Ad Design', 8, TRUE);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, override_flag, performance_rating) VALUES (9002, 501, 103, FALSE, 5);

GRANT manager_role TO app_user;
GRANT analyst_role TO app_user;