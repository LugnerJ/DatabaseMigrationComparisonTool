DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS staff_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title TEXT NOT NULL,
    description TEXT,
    due_date DATE,
    status TEXT DEFAULT 'pending'
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO staff_user;
GRANT SELECT ON employees TO staff_user;
GRANT SELECT ON projects TO staff_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO staff_user;
GRANT SELECT, INSERT ON task_comments TO staff_user;
GRANT SELECT ON project_assignments TO staff_user;

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE departments ADD COLUMN location TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE employees ADD COLUMN office_building TEXT;
ALTER TABLE projects ADD COLUMN total_budget_allocated INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_name TEXT;
ALTER TABLE departments ADD COLUMN operational_cost INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_name TEXT;
ALTER TABLE tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE employees ADD COLUMN profile_summary TEXT;
ALTER TABLE departments ADD COLUMN foundation_year INTEGER;
ALTER TABLE projects ADD COLUMN stakeholders_count INTEGER;
ALTER TABLE tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN secondary_email TEXT;
ALTER TABLE departments ADD COLUMN regional_headquarter TEXT;
ALTER TABLE projects ADD COLUMN quality_score INTEGER;
ALTER TABLE tasks ADD COLUMN verification_status TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE departments ADD COLUMN staff_count INTEGER;
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN audit_trail_id INTEGER;
ALTER TABLE employees ADD COLUMN workspace_id INTEGER;
ALTER TABLE departments ADD COLUMN project_capacity INTEGER;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN primary_skillset TEXT;
ALTER TABLE departments ADD COLUMN access_level_code INTEGER;
ALTER TABLE projects ADD COLUMN current_phase TEXT;
ALTER TABLE tasks ADD COLUMN workflow_stage TEXT;
ALTER TABLE employees ADD COLUMN certification_level TEXT;
ALTER TABLE departments ADD COLUMN sector_type TEXT;
ALTER TABLE projects ADD COLUMN client_identifier INTEGER;
ALTER TABLE tasks ADD COLUMN priority_override BOOLEAN;
ALTER TABLE employees ADD COLUMN language_preference TEXT;
ALTER TABLE departments ADD COLUMN building_floor INTEGER;
ALTER TABLE projects ADD COLUMN estimated_roi_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN escalation_threshold INTEGER;
ALTER TABLE employees ADD COLUMN access_token TEXT;
ALTER TABLE departments ADD COLUMN security_clearance_rank INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE employees ADD COLUMN time_zone_offset INTEGER;
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE projects ADD COLUMN marketing_campaign_id INTEGER;
ALTER TABLE tasks ADD COLUMN tags_array TEXT;
ALTER TABLE employees ADD COLUMN work_policy_id INTEGER;
ALTER TABLE departments ADD COLUMN compliance_rating INTEGER;
ALTER TABLE projects ADD COLUMN deployment_region TEXT;
ALTER TABLE tasks ADD COLUMN sprint_identifier INTEGER;
ALTER TABLE employees ADD COLUMN pension_fund_id INTEGER;
ALTER TABLE departments ADD COLUMN organizational_unit_id INTEGER;
ALTER TABLE projects ADD COLUMN dependency_graph_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_code TEXT;
ALTER TABLE employees ADD COLUMN hardware_assignment_id INTEGER;
ALTER TABLE departments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE projects ADD COLUMN contractual_obligation_code TEXT;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN badge_number TEXT;
ALTER TABLE departments ADD COLUMN public_facing_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN funding_source_type TEXT;
ALTER TABLE tasks ADD COLUMN block_reason TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE departments ADD COLUMN inventory_limit INTEGER;
ALTER TABLE projects ADD COLUMN external_partner_id INTEGER;
ALTER TABLE tasks ADD COLUMN automated_execution_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN salary_grade_level INTEGER;
ALTER TABLE departments ADD COLUMN emergency_exit_code INTEGER;
ALTER TABLE projects ADD COLUMN version_number TEXT;
ALTER TABLE tasks ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE employees ADD COLUMN parking_spot_number TEXT;
ALTER TABLE departments ADD COLUMN climate_control_id INTEGER;
ALTER TABLE projects ADD COLUMN intellectual_property_id INTEGER;
ALTER TABLE tasks ADD COLUMN template_id INTEGER;
ALTER TABLE employees ADD COLUMN commute_type TEXT;
ALTER TABLE departments ADD COLUMN energy_consumption_tier INTEGER;
ALTER TABLE projects ADD COLUMN legal_clearance_status TEXT;
ALTER TABLE tasks ADD COLUMN batch_id INTEGER;
ALTER TABLE employees ADD COLUMN locker_id INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN legacy_system_ref_id INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_chain_order INTEGER;
ALTER TABLE employees ADD COLUMN social_security_prefix TEXT;
ALTER TABLE departments ADD COLUMN fire_safety_rating INTEGER;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE employees ADD COLUMN induction_completion_date DATE;
ALTER TABLE departments ADD COLUMN lease_expiration_date DATE;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE tasks ADD COLUMN subtask_count INTEGER;
ALTER TABLE employees ADD COLUMN preferred_name TEXT;
ALTER TABLE departments ADD COLUMN utility_billing_id INTEGER;
ALTER TABLE projects ADD COLUMN research_phase_id INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_environment TEXT