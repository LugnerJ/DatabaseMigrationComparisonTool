DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    office_location TEXT,
    budget_code VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12,2),
    job_title TEXT,
    is_manager BOOLEAN DEFAULT FALSE,
    emergency_contact_phone TEXT,
    years_of_experience INTEGER,
    status TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    budget_allocated NUMERIC(15,2),
    priority_level INTEGER,
    client_name TEXT,
    project_manager_id INTEGER REFERENCES employees(id),
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    complexity_score INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_status TEXT,
    is_blocking BOOLEAN DEFAULT FALSE,
    task_category TEXT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_in_project TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    allocation_percentage INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER junior_dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT INSERT, UPDATE ON tasks, task_comments TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT developer_role TO junior_dev_user;

ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE employees ADD COLUMN preferred_language TEXT;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN;
ALTER TABLE employees ADD COLUMN base_tax_rate NUMERIC(5,4);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN office_desk_id TEXT;
ALTER TABLE employees ADD COLUMN internal_messenger_id TEXT;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN home_address_zip TEXT;

ALTER TABLE projects ADD COLUMN project_phase TEXT;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE projects ADD COLUMN wiki_link TEXT;
ALTER TABLE projects ADD COLUMN meeting_frequency TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_email TEXT;
ALTER TABLE projects ADD COLUMN quality_assurance_lead_id INTEGER;
ALTER TABLE projects ADD COLUMN build_server_id TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment TEXT;
ALTER TABLE projects ADD COLUMN server_cluster_name TEXT;

ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE tasks ADD COLUMN time_spent_on_research NUMERIC(10,2);
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN build_version TEXT;
ALTER TABLE tasks ADD COLUMN feature_flag_key TEXT;
ALTER TABLE tasks ADD COLUMN is_refactoring BOOLEAN;
ALTER TABLE tasks ADD COLUMN test_coverage_percentage NUMERIC(5,2);
ALTER TABLE tasks ADD COLUMN log_file_path TEXT;
ALTER TABLE tasks ADD COLUMN api_endpoint_target TEXT;

ALTER TABLE task_comments ADD COLUMN reaction_emoji TEXT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE task_comments ADD COLUMN thread_depth INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_file_name TEXT;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN;
ALTER TABLE task_comments ADD COLUMN mentioned_user_id INTEGER;
ALTER TABLE task_comments ADD COLUMN ip_address_origin TEXT;
ALTER TABLE task_comments ADD COLUMN source_client_application TEXT;
ALTER TABLE task_comments ADD COLUMN notification_sent BOOLEAN;

ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;
ALTER TABLE project_assignments ADD COLUMN daily_standup_time TIME;
ALTER TABLE project_assignments ADD COLUMN holiday_override_date DATE;
ALTER TABLE project_assignments ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN workstation_setup_id TEXT;
ALTER TABLE project_assignments ADD COLUMN security_token_id TEXT;
ALTER TABLE project_assignments ADD COLUMN training_hours_completed INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_override_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active_assignment BOOLEAN;

ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN secondary_budget_code TEXT;
ALTER TABLE departments ADD COLUMN contact_email_alias TEXT;
ALTER TABLE departments ADD COLUMN building_code TEXT;
ALTER TABLE departments ADD COLUMN is_billable BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_charge_back_rate NUMERIC(10,2);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER;
ALTER TABLE departments ADD COLUMN audit_trail_group_id TEXT;
ALTER TABLE departments ADD COLUMN facility_manager_name TEXT;