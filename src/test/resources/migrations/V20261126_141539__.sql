DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    deadline DATE,
    status VARCHAR(20)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200),
    hours_estimated INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    allocation_percent INTEGER
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO admin_user;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00, 1);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 85000.00, 1);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority, manager_id) VALUES (5001, 'Data Migration', '2023-01-01', '2023-12-31', 1, 101);
INSERT INTO project_milestones (milestone_id, project_id, description, deadline, status) VALUES (9001, 5001, 'Phase 1 Complete', '2023-06-01', 'COMPLETED');
INSERT INTO project_tasks (task_id, project_id, task_name, hours_estimated, assigned_to) VALUES (7001, 5001, 'Schema Design', 40, 102);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role, allocation_percent) VALUES (3001, 5001, 102, 'Developer', 100);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_approval_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE project_milestones ADD COLUMN approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE employees ADD COLUMN pension_plan_id INTEGER;
ALTER TABLE projects ADD COLUMN jira_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependencies TEXT;
ALTER TABLE project_milestones ADD COLUMN owner_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN mailing_list VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN cost_estimate NUMERIC(12, 2);
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN language_skills TEXT;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN feedback_text TEXT;
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE employees ADD COLUMN access_level INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN ticket_number VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN sign_off_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_complexity INTEGER;
ALTER TABLE project_milestones ADD COLUMN review_period_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN contractor_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN division_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;