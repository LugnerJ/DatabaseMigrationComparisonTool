DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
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
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    budget NUMERIC(15, 2),
    notes TEXT
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    role TEXT,
    is_full_time BOOLEAN DEFAULT TRUE,
    address TEXT,
    phone_number TEXT,
    emergency_contact TEXT,
    date_of_birth DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(id),
    client_name TEXT,
    is_billable BOOLEAN DEFAULT FALSE,
    project_code TEXT UNIQUE,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(id),
    status TEXT DEFAULT 'pending',
    priority TEXT DEFAULT 'normal',
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    completed_at TIMESTAMP WITH TIME ZONE,
    is_urgent BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    joined_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE task_assignments (
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    hours_allocated NUMERIC(5, 2),
    PRIMARY KEY (task_id, employee_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON project_members TO developer_user;
GRANT SELECT ON task_assignments TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE employees ADD COLUMN internal_rank INTEGER;
ALTER TABLE employees ADD COLUMN previous_experience_years INTEGER;
ALTER TABLE employees ADD COLUMN certification_level TEXT;
ALTER TABLE employees ADD COLUMN office_building TEXT;
ALTER TABLE employees ADD COLUMN workstation_id TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_number TEXT;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN emergency_phone TEXT;

ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN internal_audit_required BOOLEAN;
ALTER TABLE projects ADD COLUMN data_classification TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_lead TEXT;
ALTER TABLE projects ADD COLUMN funding_source TEXT;
ALTER TABLE projects ADD COLUMN contract_id TEXT;
ALTER TABLE projects ADD COLUMN primary_tech_stack TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment TEXT;

ALTER TABLE tasks ADD COLUMN bug_severity TEXT;
ALTER TABLE tasks ADD COLUMN jira_ticket_id TEXT;
ALTER TABLE tasks ADD COLUMN pull_request_url TEXT;
ALTER TABLE tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE tasks ADD COLUMN testing_notes TEXT;
ALTER TABLE tasks ADD COLUMN qa_passed BOOLEAN;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_reason TEXT;
ALTER TABLE tasks ADD COLUMN complexity_points INTEGER;
ALTER TABLE tasks ADD COLUMN business_value_score INTEGER;

ALTER TABLE departments ADD COLUMN division_head_name TEXT;
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code TEXT;
ALTER TABLE departments ADD COLUMN headcount_limit INTEGER;
ALTER TABLE departments ADD COLUMN legacy_code TEXT;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE departments ADD COLUMN region_code TEXT;
ALTER TABLE departments ADD COLUMN corporate_entity TEXT;
ALTER TABLE departments ADD COLUMN security_zone_id INTEGER;

ALTER TABLE project_members ADD COLUMN participation_percentage NUMERIC(5, 2);
ALTER TABLE project_members ADD COLUMN access_rights_mask TEXT;
ALTER TABLE project_members ADD COLUMN daily_standup_participation BOOLEAN;
ALTER TABLE project_members ADD COLUMN security_clearance_verified BOOLEAN;
ALTER TABLE project_members ADD COLUMN on_call_rotation BOOLEAN;
ALTER TABLE project_members ADD COLUMN notification_preference TEXT;
ALTER TABLE project_members ADD COLUMN primary_skillset TEXT;
ALTER TABLE project_members ADD COLUMN secondary_skillset TEXT;
ALTER TABLE project_members ADD COLUMN years_of_tenure_in_project INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_blackout_dates TEXT;

ALTER TABLE task_assignments ADD COLUMN workload_weight INTEGER;
ALTER TABLE task_assignments ADD COLUMN override_permissions BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN task_phase TEXT;
ALTER TABLE task_assignments ADD COLUMN feedback_score INTEGER;
ALTER TABLE task_assignments ADD COLUMN verification_needed BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN documentation_required BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN communication_channel TEXT;
ALTER TABLE task_assignments ADD COLUMN escalation_contact_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN time_tracking_enabled BOOLEAN;
ALTER TABLE task_assignments ADD COLUMN external_id TEXT;