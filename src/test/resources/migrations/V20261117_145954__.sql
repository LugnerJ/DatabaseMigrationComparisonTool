DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    headquarters_location TEXT,
    established_date DATE,
    internal_code VARCHAR(10) UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    full_name TEXT NOT NULL,
    email TEXT UNIQUE,
    hire_date DATE,
    salary INTEGER,
    role_level INTEGER,
    is_full_time BOOLEAN,
    biography TEXT,
    emergency_contact_name TEXT,
    emergency_contact_phone TEXT,
    last_login TIMESTAMP,
    status TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    budget_limit NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    project_manager_id INTEGER REFERENCES employees(id),
    documentation_url TEXT,
    tags TEXT[]
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    task_name TEXT NOT NULL,
    description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    dependency_task_id INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    attachment_path TEXT
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    role_description TEXT,
    percentage_allocation INTEGER,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE employees ADD COLUMN slack_id TEXT;
ALTER TABLE employees ADD COLUMN timezone TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT[];
ALTER TABLE employees ADD COLUMN preferred_language TEXT;
ALTER TABLE employees ADD COLUMN office_building_number INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_id INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_plan TEXT;
ALTER TABLE employees ADD COLUMN social_security_number_hash TEXT;

ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN project_type TEXT;
ALTER TABLE projects ADD COLUMN steering_committee_lead TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_rating INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard TEXT;
ALTER TABLE projects ADD COLUMN vendor_name TEXT;
ALTER TABLE projects ADD COLUMN external_account_id TEXT;
ALTER TABLE projects ADD COLUMN storage_quota_gb INTEGER;
ALTER TABLE projects ADD COLUMN deployment_environment TEXT;
ALTER TABLE projects ADD COLUMN jira_project_key TEXT;

ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE tasks ADD COLUMN quality_gate_status TEXT;
ALTER TABLE tasks ADD COLUMN reviewed_by_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN automated_test_coverage_percent INTEGER;
ALTER TABLE tasks ADD COLUMN technical_debt_notes TEXT;
ALTER TABLE tasks ADD COLUMN deployment_log_link TEXT;
ALTER TABLE tasks ADD COLUMN incident_reference_id TEXT;

ALTER TABLE departments ADD COLUMN regional_office_code TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id TEXT;
ALTER TABLE departments ADD COLUMN primary_software_stack TEXT[];
ALTER TABLE departments ADD COLUMN compliance_officer_id INTEGER REFERENCES employees(id);
ALTER TABLE departments ADD COLUMN auditing_frequency_days INTEGER;
ALTER TABLE departments ADD COLUMN vendor_contract_expiry DATE;
ALTER TABLE departments ADD COLUMN remote_work_policy_document TEXT;
ALTER TABLE departments ADD COLUMN innovation_index_score INTEGER;
ALTER TABLE departments ADD COLUMN talent_pipeline_status TEXT;

ALTER TABLE task_comments ADD COLUMN reaction_emojis TEXT[];
ALTER TABLE task_comments ADD COLUMN edit_history_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN thread_root_id INTEGER;
ALTER TABLE task_comments ADD COLUMN mentioned_user_ids INTEGER[];
ALTER TABLE task_comments ADD COLUMN severity_level_context TEXT;
ALTER TABLE task_comments ADD COLUMN original_message_format TEXT;
ALTER TABLE task_comments ADD COLUMN signature_text TEXT;
ALTER TABLE task_comments ADD COLUMN read_by_ids INTEGER[];
ALTER TABLE task_comments ADD COLUMN encryption_metadata TEXT;