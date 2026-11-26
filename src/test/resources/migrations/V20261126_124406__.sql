DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_data;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organization_metadata;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS internal_configurations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS read_only_user;
CREATE TABLE organization_metadata (
    id SERIAL PRIMARY KEY,
    org_name TEXT NOT NULL,
    founded_date DATE,
    tax_identifier TEXT UNIQUE,
    region_code TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    external_reference_id INTEGER,
    internal_classification_code INTEGER,
    compliance_level SMALLINT
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location_id INTEGER,
    head_of_department TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    full_name TEXT,
    email TEXT UNIQUE,
    hire_date DATE,
    salary INTEGER,
    employment_type TEXT,
    access_level INTEGER
);
CREATE TABLE project_data (
    project_id SERIAL PRIMARY KEY,
    title TEXT,
    description TEXT,
    start_date DATE,
    deadline DATE,
    priority_score INTEGER,
    status_code TEXT,
    manager_id INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_data(project_id),
    staff_id INTEGER REFERENCES department_staff(staff_id),
    role_description TEXT,
    assigned_date DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_data(project_id),
    task_name TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN,
    complexity_index FLOAT,
    notes TEXT
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type TEXT,
    actor_id INTEGER,
    target_table TEXT,
    query_fragment TEXT,
    execution_time TIMESTAMP,
    success_status BOOLEAN
);
CREATE TABLE internal_configurations (
    config_key TEXT PRIMARY KEY,
    config_value TEXT,
    last_modified TIMESTAMP,
    is_editable BOOLEAN,
    environment_group TEXT
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT manager_role TO analyst_user;
ALTER TABLE organization_metadata ADD COLUMN IF NOT EXISTS version_number INTEGER;
ALTER TABLE organization_metadata ADD COLUMN IF NOT EXISTS schema_version TEXT;
ALTER TABLE organization_metadata ADD COLUMN IF NOT EXISTS support_email TEXT;
ALTER TABLE organization_metadata ADD COLUMN IF NOT EXISTS backup_enabled BOOLEAN;
ALTER TABLE organization_metadata ADD COLUMN IF NOT EXISTS maintenance_window TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS building_code TEXT;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS floor_number INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS room_count INTEGER;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS requires_clearance BOOLEAN;
ALTER TABLE departments ADD COLUMN IF NOT EXISTS primary_language TEXT;
ALTER TABLE department_staff ADD COLUMN IF NOT EXISTS secondary_email TEXT;
ALTER TABLE department_staff ADD COLUMN IF NOT EXISTS phone_number TEXT;
ALTER TABLE department_staff ADD COLUMN IF NOT EXISTS emergency_contact TEXT;
ALTER TABLE department_staff ADD COLUMN IF NOT EXISTS current_project_count INTEGER;
ALTER TABLE department_staff ADD COLUMN IF NOT EXISTS performance_rating FLOAT;
ALTER TABLE project_data ADD COLUMN IF NOT EXISTS objective_text TEXT;
ALTER TABLE project_data ADD COLUMN IF NOT EXISTS resource_allocation_percentage FLOAT;
ALTER TABLE project_data ADD COLUMN IF NOT EXISTS risk_assessment_value INTEGER;
ALTER TABLE project_data ADD COLUMN IF NOT EXISTS approval_required BOOLEAN;
ALTER TABLE project_data ADD COLUMN IF NOT EXISTS milestone_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS label_tags TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS subtask_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocking_status TEXT;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_override BOOLEAN;
ALTER TABLE system_audit_logs ADD COLUMN IF NOT EXISTS remote_address TEXT;
ALTER TABLE system_audit_logs ADD COLUMN IF NOT EXISTS session_id TEXT;
ALTER TABLE system_audit_logs ADD COLUMN IF NOT EXISTS user_agent_string TEXT;
ALTER TABLE system_audit_logs ADD COLUMN IF NOT EXISTS processing_latency_ms INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN IF NOT EXISTS error_detail TEXT;
ALTER TABLE internal_configurations ADD COLUMN IF NOT EXISTS min_required_version TEXT;
ALTER TABLE internal_configurations ADD COLUMN IF NOT EXISTS max_allowed_connections INTEGER;
ALTER TABLE internal_configurations ADD COLUMN IF NOT EXISTS logging_level TEXT;
ALTER TABLE internal_configurations ADD COLUMN IF NOT EXISTS encrypted_storage_enabled BOOLEAN;
ALTER TABLE internal_configurations ADD COLUMN IF NOT EXISTS telemetry_enabled BOOLEAN;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS availability_status TEXT;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS department_override_id INTEGER;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_start_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS access_end_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN IF NOT EXISTS security_clearance_level INTEGER;