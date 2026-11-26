DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    headquarters_location TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    internal_code VARCHAR(50) UNIQUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title TEXT,
    phone_number VARCHAR(20),
    is_manager BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    priority_level INTEGER,
    status TEXT,
    department_id INTEGER REFERENCES departments(department_id),
    client_name TEXT,
    project_description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_employee_id INTEGER REFERENCES employees(employee_id),
    task_name TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_type TEXT,
    notes TEXT
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name TEXT,
    assignment_date DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON departments, employees, projects, tasks TO developer_user;

INSERT INTO departments (name, budget, headquarters_location, internal_code) VALUES ('Engineering', 500000.00, 'New York', 'ENG-001');
INSERT INTO departments (name, budget, headquarters_location, internal_code) VALUES ('Marketing', 250000.00, 'Chicago', 'MKT-001');
INSERT INTO departments (name, budget, headquarters_location, internal_code) VALUES ('Sales', 300000.00, 'Austin', 'SLS-001');

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000, 'Developer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 75000, 'Marketing Lead');

INSERT INTO projects (project_name, budget_allocated, status, department_id) VALUES ('Database Migration', 50000, 'In Progress', 1);
INSERT INTO projects (project_name, budget_allocated, status, department_id) VALUES ('Global Expansion', 150000, 'Planned', 2);

INSERT INTO tasks (project_id, task_name, deadline, estimated_hours, task_type) VALUES (1, 'Schema Design', '2023-12-01 17:00:00', 20, 'Development');
INSERT INTO tasks (project_id, task_name, deadline, estimated_hours, task_type) VALUES (1, 'Performance Tuning', '2023-12-15 17:00:00', 40, 'Maintenance');

INSERT INTO task_comments (task_id, employee_id, comment_text, is_internal) VALUES (1, 1, 'Initial schema looks good.', TRUE);
INSERT INTO task_comments (task_id, employee_id, comment_text, is_internal) VALUES (2, 2, 'Starting performance tests.', FALSE);

INSERT INTO project_assignments (project_id, employee_id, role_name, is_lead) VALUES (1, 1, 'Lead Architect', TRUE);
INSERT INTO project_assignments (project_id, employee_id, role_name, is_lead) VALUES (1, 2, 'Developer', FALSE);

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE tasks ADD COLUMN requires_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN testing_phase_duration INTEGER;
ALTER TABLE departments ADD COLUMN website_url TEXT;
ALTER TABLE employees ADD COLUMN language_spoken TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE tasks ADD COLUMN recurring_pattern TEXT;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(15);
ALTER TABLE projects ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN priority_label TEXT;
ALTER TABLE departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN approval_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN skills_summary TEXT;
ALTER TABLE projects ADD COLUMN primary_tech_stack TEXT;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN validation_status TEXT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 1);
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN operating_region TEXT;
ALTER TABLE employees ADD COLUMN travel_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_tags TEXT[];
ALTER TABLE tasks ADD COLUMN completion_verification_user_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_allocation_code TEXT;
ALTER TABLE employees ADD COLUMN security_clearance_code TEXT;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN pension_fund_id TEXT;
ALTER TABLE projects ADD COLUMN procurement_order_id TEXT;
ALTER TABLE tasks ADD COLUMN sprint_identifier VARCHAR(20)