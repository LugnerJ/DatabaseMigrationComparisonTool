DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(50),
    PRIMARY KEY (project_id, emp_id)
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments, employees, projects, project_tasks, project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks TO manager_role;
GRANT analyst_user TO manager_role;

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Sales', 'Chicago', 300000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'HR', 'San Francisco', 200000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (4, 'Marketing', 'Austin', 250000);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (5, 'Support', 'Seattle', 150000);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 95000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 88000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', 2, '2019-11-05', 75000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (104, 'David', 'Miller', 'david@company.com', 3, '2022-06-01', 72000);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary) VALUES (105, 'Eve', 'Davis', 'eve@company.com', 2, '2023-01-10', 82000);

INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (501, 'Migration V1', '2024-01-01', '2024-06-30', 'in-progress');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (502, 'Security Audit', '2024-02-01', '2024-04-01', 'completed');
INSERT INTO projects (project_id, project_name, start_date, end_date, status) VALUES (503, 'Cloud Deployment', '2024-07-01', '2024-12-31', 'planned');

INSERT INTO project_tasks (task_id, project_id, title, description, priority, assigned_to) VALUES (1001, 501, 'Setup DB', 'Initialize Postgres schema', 1, 101);
INSERT INTO project_tasks (task_id, project_id, title, description, priority, assigned_to) VALUES (1002, 501, 'Migration Script', 'Write SQL scripts', 2, 102);
INSERT INTO project_tasks (task_id, project_id, title, description, priority, assigned_to) VALUES (1003, 502, 'User Access', 'Review roles', 1, 104);
INSERT INTO project_tasks (task_id, project_id, title, description, priority, assigned_to) VALUES (1004, 503, 'Load Balancer', 'Configure Nginx', 3, 101);

INSERT INTO project_members (project_id, emp_id, role_name) VALUES (501, 101, 'Lead');
INSERT INTO project_members (project_id, emp_id, role_name) VALUES (501, 102, 'Developer');
INSERT INTO project_members (project_id, emp_id, role_name) VALUES (502, 104, 'Auditor');
INSERT INTO project_members (project_id, emp_id, role_name) VALUES (503, 101, 'Architect');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE departments ALTER COLUMN dept_name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN last_name SET NOT NULL;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE departments ADD COLUMN head_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE project_members ADD COLUMN permissions_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN owner_team_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN work_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE departments ADD COLUMN office_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN quality_assurance_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN skill_set TEXT;
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN regulatory_compliance VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN access_key_card_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(5);
ALTER TABLE departments ADD COLUMN parking_spot_id INTEGER;
ALTER TABLE projects ADD COLUMN sunset_date DATE;
ALTER TABLE project_tasks ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN janitor_staff_assigned BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN capacity_max INTEGER;
ALTER TABLE projects ADD COLUMN retention_policy_years INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(50)