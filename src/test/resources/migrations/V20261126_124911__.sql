DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    location_code TEXT,
    head_of_department TEXT,
    internal_ref_id INT,
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INT,
    description TEXT
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    salary NUMERIC(12, 2),
    role_title TEXT,
    phone_number TEXT,
    address_line1 TEXT,
    address_line2 TEXT,
    city TEXT,
    postal_code TEXT,
    country_code TEXT,
    is_manager BOOLEAN DEFAULT FALSE,
    employment_status TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    budget_allocated NUMERIC(15, 2),
    status TEXT,
    lead_employee_id INT REFERENCES employees(employee_id),
    milestone_date DATE,
    phase_code TEXT,
    documentation_url TEXT,
    is_archived BOOLEAN DEFAULT FALSE,
    completion_percentage INT,
    priority_index INT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status TEXT,
    effort_hours INT,
    complexity_score INT,
    is_blocked BOOLEAN DEFAULT FALSE,
    dependency_task_id INT,
    created_by TEXT,
    updated_by TEXT,
    tags TEXT[]
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    employee_id INT REFERENCES employees(employee_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    revision_count INT DEFAULT 0,
    sentiment_score NUMERIC(3, 2),
    category_label TEXT,
    platform_origin TEXT
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    assignment_date DATE,
    role_type TEXT,
    weekly_capacity_percentage INT,
    is_primary_assignment BOOLEAN,
    reporting_line_id INT
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, tasks, task_comments TO manager_role;
GRANT manager_role TO analyst_user;
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE employees ADD COLUMN office_building_id INT;
ALTER TABLE employees ADD COLUMN parking_spot_number TEXT;
ALTER TABLE employees ADD COLUMN preferred_language TEXT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN project_manager_email TEXT;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN client_representative_name TEXT;
ALTER TABLE projects ADD COLUMN contract_type TEXT;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN quality_assurance_status TEXT;
ALTER TABLE tasks ADD COLUMN automated_testing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN deploy_environment TEXT;
ALTER TABLE departments ADD COLUMN regional_manager_id INT;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE departments ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE departments ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN skill_tag TEXT;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN time_entry_required BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code TEXT;
ALTER TABLE task_comments ADD COLUMN hidden_from_client BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN last_edited_by TEXT;