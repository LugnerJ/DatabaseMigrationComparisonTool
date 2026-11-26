DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    dept_code CHAR(5),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    dept_id INTEGER REFERENCES departments(dept_id),
    job_title VARCHAR(50),
    phone_number VARCHAR(20),
    address TEXT,
    is_full_time BOOLEAN,
    performance_rating INTEGER,
    bonus_percentage NUMERIC(5, 2),
    last_login TIMESTAMP,
    termination_date DATE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    budget_allocated NUMERIC(15, 2),
    priority_level INTEGER,
    project_lead INTEGER REFERENCES employees(emp_id),
    status VARCHAR(20),
    notes TEXT,
    is_client_facing BOOLEAN,
    category VARCHAR(50),
    tags TEXT[],
    version_number VARCHAR(10),
    estimated_hours INTEGER,
    actual_hours INTEGER
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(100),
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority VARCHAR(10),
    complexity_score INTEGER,
    dependency_task_id INTEGER,
    task_description TEXT,
    reviewer_id INTEGER REFERENCES employees(emp_id),
    created_on TIMESTAMP,
    started_on TIMESTAMP,
    completed_on TIMESTAMP,
    milestone_id INTEGER
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_in_project VARCHAR(50),
    hours_contributed INTEGER,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level VARCHAR(20),
    comments TEXT,
    joined_date DATE,
    left_date DATE,
    efficiency_ratio NUMERIC(5, 4),
    training_required BOOLEAN,
    is_primary_assignment BOOLEAN,
    record_version INTEGER,
    approval_status VARCHAR(20)
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO departments (dept_id, dept_name, location, budget, dept_code, description) VALUES (1, 'Engineering', 'Building A', 500000.00, 'ENG01', 'Core development team');
INSERT INTO departments (dept_id, dept_name, location, budget, dept_code, description) VALUES (2, 'Marketing', 'Building B', 200000.00, 'MKT01', 'Promotion and outreach');
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title, is_full_time) VALUES (101, 'John', 'Doe', 'jdoe@company.com', '2020-01-15', 85000.00, 1, 'Senior Dev', TRUE);
INSERT INTO employees (emp_id, first_name, last_name, email, hire_date, salary, dept_id, job_title, is_full_time) VALUES (102, 'Jane', 'Smith', 'jsmith@company.com', '2021-03-22', 75000.00, 1, 'Junior Dev', TRUE);
INSERT INTO projects (project_id, project_name, start_date, budget_allocated, project_lead, status) VALUES (5001, 'Cloud Migration', '2023-06-01', 150000.00, 101, 'Active');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority, complexity_score) VALUES (9001, 5001, 'Database Setup', 101, 'High', 8);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to, priority, complexity_score) VALUES (9002, 5001, 'API Design', 102, 'Medium', 6);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_in_project, hours_contributed) VALUES (8001, 5001, 101, 'Lead', 120);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_in_project, hours_contributed) VALUES (8002, 5001, 102, 'Developer', 95);
ALTER TABLE departments ADD COLUMN internal_contact_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE departments ADD COLUMN org_chart_level INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN git_repository_url VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_level_attained VARCHAR(20);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN bug_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN overtime_hours INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days NUMERIC(5, 1);
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN home_office_city VARCHAR(50);
ALTER TABLE projects ADD COLUMN arch_diagram_ref VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN sector VARCHAR(50);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate_override NUMERIC(10, 2);