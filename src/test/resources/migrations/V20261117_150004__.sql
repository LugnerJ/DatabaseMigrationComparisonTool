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
    code TEXT NOT NULL,
    location TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15,2)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    job_title TEXT,
    active BOOLEAN DEFAULT TRUE,
    phone_number TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    manager_id INTEGER REFERENCES employees(id),
    total_budget NUMERIC(15,2)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    assignee_id INTEGER REFERENCES employees(id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status TEXT DEFAULT 'pending',
    notes TEXT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    assigned_at DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employees ADD COLUMN passport_number TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN office_building_number INTEGER;
ALTER TABLE employees ADD COLUMN desk_id TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_number TEXT;
ALTER TABLE employees ADD COLUMN access_card_id TEXT;
ALTER TABLE employees ADD COLUMN health_insurance_id TEXT;
ALTER TABLE employees ADD COLUMN union_membership_number TEXT;
ALTER TABLE employees ADD COLUMN previous_employer TEXT;
ALTER TABLE employees ADD COLUMN last_review_score NUMERIC(4,2);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN language_primary TEXT;
ALTER TABLE employees ADD COLUMN language_secondary TEXT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN preferred_laptop_model TEXT;
ALTER TABLE employees ADD COLUMN software_licenses_assigned TEXT;
ALTER TABLE employees ADD COLUMN travel_preference TEXT;
ALTER TABLE employees ADD COLUMN home_address_street TEXT;
ALTER TABLE employees ADD COLUMN home_address_city TEXT;
ALTER TABLE employees ADD COLUMN home_address_zip TEXT;
ALTER TABLE employees ADD COLUMN home_address_country TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN contract_number TEXT;
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN internal_project_code TEXT;
ALTER TABLE projects ADD COLUMN server_cluster_id TEXT;
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN infrastructure_provider TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN dependency_list TEXT;
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE projects ADD COLUMN meeting_cadence TEXT;
ALTER TABLE projects ADD COLUMN backup_frequency_hours INTEGER;
ALTER TABLE projects ADD COLUMN support_level TEXT;
ALTER TABLE projects ADD COLUMN ticket_system_link TEXT;
ALTER TABLE projects ADD COLUMN maintenance_window_start TIME;
ALTER TABLE projects ADD COLUMN maintenance_window_end TIME;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN test_coverage_percentage NUMERIC(5,2);
ALTER TABLE tasks ADD COLUMN deployment_branch TEXT;
ALTER TABLE tasks ADD COLUMN issue_tracking_id TEXT;
ALTER TABLE tasks ADD COLUMN original_estimate_hours INTEGER;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN qa_approver_id INTEGER;
ALTER TABLE tasks ADD COLUMN release_version TEXT;
ALTER TABLE tasks ADD COLUMN code_review_link TEXT;
ALTER TABLE tasks ADD COLUMN design_file_link TEXT;
ALTER TABLE tasks ADD COLUMN environment_config_path TEXT;
ALTER TABLE tasks ADD COLUMN build_log_url TEXT;
ALTER TABLE tasks ADD COLUMN exception_handling_docs TEXT;
ALTER TABLE tasks ADD COLUMN impact_analysis_report TEXT;
ALTER TABLE tasks ADD COLUMN business_value_score INTEGER;
ALTER TABLE tasks ADD COLUMN task_type TEXT;
ALTER TABLE tasks ADD COLUMN sprint_identifier TEXT;
ALTER TABLE tasks ADD COLUMN effort_variance_percentage NUMERIC(5,2);
ALTER TABLE tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE