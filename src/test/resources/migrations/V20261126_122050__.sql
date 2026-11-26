DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS dev_user_01;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    manager_id INTEGER REFERENCES employees(emp_id),
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    status VARCHAR(20),
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    complexity_score INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_members TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

GRANT developer_role TO dev_user_01;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'London', 2000000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'San Francisco', 1000000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00, 1, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 72000.00, 1, 'Active');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, status) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-10', 95000.00, 2, 'Active');

INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, manager_id, priority, description) VALUES (501, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 101, 1, 'Migrating on-prem to AWS');
INSERT INTO projects (project_id, project_name, start_date, end_date, dept_id, manager_id, priority, description) VALUES (502, 'Brand Refresh', '2023-02-01', '2023-08-01', 2, 103, 2, 'Updating company logo and site');

INSERT INTO project_members (project_id, emp_id, role_assigned, is_lead) VALUES (501, 101, 'Lead', TRUE);
INSERT INTO project_members (project_id, emp_id, role_assigned, is_lead) VALUES (501, 102, 'Backend Developer', FALSE);
INSERT INTO project_members (project_id, emp_id, role_assigned, is_lead) VALUES (502, 103, 'Project Coordinator', TRUE);

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, status, estimated_hours, actual_hours, complexity_score) VALUES (501, 'Infrastructure Setup', 101, '2023-02-15', 'Completed', 40.0, 38.5, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, status, estimated_hours, actual_hours, complexity_score) VALUES (501, 'Database Schema Design', 102, '2023-03-01', 'In Progress', 60.0, 20.0, 8);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, status, estimated_hours, actual_hours, complexity_score) VALUES (502, 'Logo Design', 103, '2023-03-15', 'Pending', 20.0, 0.0, 3);

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN vacation_days_left INTEGER DEFAULT 20;
ALTER TABLE employees ADD COLUMN department_head_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE departments ADD COLUMN remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE project_members ADD COLUMN hours_logged_total NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN peer_reviewed_by INTEGER;
ALTER TABLE employees ADD COLUMN remote_worker BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN phase VARCHAR(20);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN feedback_text TEXT;
ALTER TABLE employees ADD COLUMN personal_bio TEXT;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE projects ADD COLUMN objective VARCHAR(255);
ALTER TABLE project_members ADD COLUMN skill_tags TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN address_line1 VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN supervisor_emp_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id_masked VARCHAR(20);
ALTER TABLE departments ADD COLUMN city VARCHAR(50);
ALTER TABLE projects ADD COLUMN market_segment VARCHAR(50);
ALTER TABLE project_members ADD COLUMN project_role_desc TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_graph_nodes TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN country_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN final_output_format VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE projects ADD COLUMN regional_lead_id INTEGER;
ALTER TABLE project_members ADD COLUMN emergency_contact_access BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN error_count INTEGER DEFAULT 0;