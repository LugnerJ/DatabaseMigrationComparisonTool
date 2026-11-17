DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    location_city TEXT,
    manager_name TEXT,
    headcount_limit INTEGER,
    internal_notes TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    job_title TEXT,
    phone_number TEXT,
    address_street TEXT,
    address_zip TEXT,
    emergency_contact TEXT,
    is_full_time BOOLEAN DEFAULT TRUE,
    contract_start DATE,
    contract_end DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'planned',
    budget_allocated NUMERIC(15, 2),
    lead_employee_id INTEGER REFERENCES employees(id),
    tags TEXT[],
    is_internal BOOLEAN DEFAULT FALSE,
    project_code TEXT UNIQUE,
    objective TEXT,
    progress_percentage INTEGER DEFAULT 0
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to_id INTEGER REFERENCES employees(id),
    title TEXT NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    severity TEXT,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    category TEXT,
    phase TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_body TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    attachment_ref TEXT
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_user;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS region_code TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS timezone TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS fiscal_year_start INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS primary_contact_email TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS office_floor INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS security_level INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS department_type TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS external_id TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS integration_key TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS last_audit_date TIMESTAMP;

ALTER TABLE employees ADD COLUMN IF NOT EXISTS personal_email TEXT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS social_security_number TEXT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS nationality TEXT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS skills TEXT[];
ALTER TABLE employees ADD COLUMN IF NOT EXISTS language_proficiency TEXT[];
ALTER TABLE employees ADD COLUMN IF NOT EXISTS certification_level TEXT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS previous_employer TEXT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS academic_degree TEXT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS emergency_phone TEXT;
ALTER TABLE employees ADD COLUMN IF NOT EXISTS blood_type TEXT;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_contact_name TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS contract_value NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS currency_code TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS quality_score INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS delivery_milestones TEXT[];
ALTER TABLE projects ADD COLUMN IF NOT EXISTS methodology TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS documentation_link TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_required BOOLEAN;

ALTER TABLE tasks ADD COLUMN IF NOT EXISTS blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependencies TEXT[];
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS board_column TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS story_points INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS last_status_change TIMESTAMP;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS verification_status TEXT;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS reviewer_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS complexity_level INTEGER;

ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS reaction_code TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS visibility_level TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS parent_comment_id INTEGER REFERENCES task_comments(id);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS notification_sent BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS attachment_type TEXT;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS read_by_ids INTEGER[];
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS version_id INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS mention_list TEXT[];
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS sentiment_score NUMERIC(3, 2);

ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS capacity_impact INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS cost_center TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS is_remote BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS project_phase_limit TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS security_clearance_required TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS reporting_line_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS exit_interview_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS contract_type TEXT;