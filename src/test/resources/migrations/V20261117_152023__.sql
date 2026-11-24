DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS db_user_01;

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER db_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code CHAR(5) UNIQUE,
    location VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    budget NUMERIC(15, 2),
    min_salary INTEGER,
    max_salary INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(50),
    performance_rating SMALLINT,
    is_manager BOOLEAN DEFAULT FALSE,
    office_room VARCHAR(20)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    manager_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    priority_level SMALLINT,
    description TEXT,
    is_confidential BOOLEAN DEFAULT FALSE,
    project_type VARCHAR(30)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER REFERENCES projects(proj_id),
    task_name VARCHAR(100),
    status VARCHAR(20),
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(emp_id),
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    notes TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    proj_id INTEGER REFERENCES projects(proj_id),
    role_description VARCHAR(100),
    allocation_percentage NUMERIC(5, 2),
    assigned_date DATE
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT manager_role TO db_user_01;

INSERT INTO departments VALUES (1, 'Engineering', 'ENG01', 'Floor 1', CURRENT_TIMESTAMP, TRUE, 500000.00, 40000, 150000);
INSERT INTO departments VALUES (2, 'Marketing', 'MKT01', 'Floor 2', CURRENT_TIMESTAMP, TRUE, 250000.00, 35000, 120000);
INSERT INTO employees VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000, 'Lead Engineer', 5, TRUE, '101A');
INSERT INTO employees VALUES (102, 1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 80000, 'Developer', 4, FALSE, '102B');
INSERT INTO employees VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-10', 75000, 'Analyst', 4, FALSE, '201A');
INSERT INTO projects VALUES (501, 101, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 'Move infrastructure to cloud', FALSE, 'Infrastructure');
INSERT INTO project_tasks VALUES (1001, 501, 'Review Current State', 'Done', '2023-02-01', 102, 40.0, 38.5, 'Complete review');
INSERT INTO project_tasks VALUES (1002, 501, 'Setup Sandbox', 'In Progress', '2023-03-01', 102, 20.0, 10.0, 'Initial phase');
INSERT INTO project_assignments VALUES (1, 102, 501, 'Lead Dev', 100.00, '2023-01-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_order INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN country_code CHAR(2);
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN completion_date DATE;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN accounting_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN building_number INTEGER;
ALTER TABLE departments ADD COLUMN site_manager VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_visibility BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days NUMERIC(5, 1);
ALTER TABLE departments ADD COLUMN floor_plan_reference VARCHAR(50);
ALTER TABLE departments ADD COLUMN union_represented BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN shift_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contractual_hours NUMERIC(5, 2);