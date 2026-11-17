DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS report_viewer;
DROP ROLE IF EXISTS data_editor;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    active BOOLEAN DEFAULT TRUE,
    dept_code VARCHAR(10) UNIQUE,
    description TEXT
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    phone_number VARCHAR(20),
    address TEXT,
    city VARCHAR(100),
    country VARCHAR(100),
    postal_code VARCHAR(20),
    birth_date DATE,
    emergency_contact_name VARCHAR(255),
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_allocated INTEGER,
    status VARCHAR(50),
    priority INTEGER,
    lead_employee_id INTEGER REFERENCES employees(id),
    department_id INTEGER REFERENCES departments(id),
    is_confidential BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(50) UNIQUE,
    notes TEXT
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    effort_hours INTEGER,
    complexity_level INTEGER,
    tags TEXT[],
    is_milestone BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES employees(id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    sentiment_score NUMERIC(3, 2)
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_primary_assignment BOOLEAN DEFAULT FALSE
);
CREATE ROLE report_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE data_editor WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON employees TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON tasks TO report_viewer;
GRANT SELECT ON task_comments TO report_viewer;
GRANT SELECT ON project_assignments TO report_viewer;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO data_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO data_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO data_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO data_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO data_editor;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO data_editor;
ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_rating INTEGER;
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN budget_allocated SET DEFAULT 0;
ALTER TABLE tasks ALTER COLUMN effort_hours SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN active SET DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE tasks ADD COLUMN archived_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN job_title VARCHAR(150);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN hourly_rate INTEGER;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN deadline_extension_count INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_factor NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN estimated_cost INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN establishment_date DATE;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE departments ADD COLUMN headquarters_address TEXT;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(5, 4);
ALTER TABLE tasks ADD COLUMN priority_order INTEGER;
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN travel_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN timezone VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN environmental_impact_rating INTEGER;
ALTER TABLE tasks ADD COLUMN is_delegated BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN flagged_as_spam BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN legal_compliance_check_date DATE;
ALTER TABLE tasks ADD COLUMN reference_link TEXT;
ALTER TABLE task_comments ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_assignments ADD COLUMN over_time_eligible BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE employees ADD COLUMN hardware_provisioned BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN anonymous_post BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN team_lead_id INTEGER;
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_role_level INTEGER;