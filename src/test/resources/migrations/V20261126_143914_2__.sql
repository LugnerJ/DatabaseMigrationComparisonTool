DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_details;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    office_location VARCHAR(100)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    budget_allocated INTEGER,
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assignee_id INTEGER REFERENCES employees(id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER,
    completed_at TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_details (
    task_id INTEGER PRIMARY KEY REFERENCES tasks(id),
    requirements TEXT,
    technical_notes TEXT,
    risk_level VARCHAR(20),
    dependencies TEXT[]
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_details TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON task_details TO analyst_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN verified_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE departments ADD COLUMN cost_center_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE departments ADD COLUMN head_id INTEGER;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN stakeholders TEXT[];
ALTER TABLE task_details ADD COLUMN verification_hash VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE employees ADD COLUMN certifications TEXT[];
ALTER TABLE tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN effort_variance INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE tasks ADD COLUMN original_due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE tasks ADD COLUMN quality_rating INTEGER;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN parking_zone VARCHAR(10);
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE tasks ADD COLUMN client_visible BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE departments ADD COLUMN power_consumption_unit VARCHAR(20);
ALTER TABLE employees ADD COLUMN parking_permit_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN governance_board_id INTEGER;
ALTER TABLE departments ADD COLUMN network_subnet VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(20);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN climate_control_zone VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_desk_id VARCHAR(20);
ALTER TABLE tasks ADD COLUMN automated_testing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN access_control_group VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_country VARCHAR(50);
ALTER TABLE tasks ADD COLUMN jira_ticket_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN archived_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN maintenance_schedule_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_plan_url TEXT;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN validation_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN regulatory_compliance_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN waste_management_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN flag_for_review BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE departments ADD COLUMN ventilation_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN log_retention_days INTEGER;
ALTER TABLE projects ADD COLUMN security_policy_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN fire_safety_zone VARCHAR(20);
ALTER TABLE employees ADD COLUMN disability_accommodation_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN data_retention_policy_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN water_usage_unit VARCHAR(20);
ALTER TABLE employees ADD COLUMN training_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN performance_metric_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_region VARCHAR(50);
ALTER TABLE departments ADD COLUMN lighting_control_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_graph_node_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN electrical_load_capacity INTEGER;
ALTER TABLE employees ADD COLUMN union_membership_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN session_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN support_level_sla VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(50);
ALTER TABLE tasks ADD COLUMN feature_flag_key VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_contact_id INTEGER;
ALTER TABLE departments ADD COLUMN emergency_assembly_point VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number_hashed VARCHAR(255);
ALTER TABLE tasks ADD COLUMN hardware_requirement_spec VARCHAR(255);
ALTER TABLE projects ADD COLUMN environment_config_path TEXT;
ALTER TABLE departments ADD COLUMN waste_disposal_contractor_id INTEGER;
ALTER TABLE employees ADD COLUMN retirement_account_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN memory_allocation_mb INTEGER;
ALTER TABLE projects ADD COLUMN version_control_repo_url TEXT;
ALTER TABLE departments ADD COLUMN hazardous_materials_permit_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN equity_grant_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN compute_cluster_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE departments ADD COLUMN elevator_access_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN digital_signature_id VARCHAR(255);
ALTER TABLE tasks ADD COLUMN network_bandwidth_requirement_mbps INTEGER;
ALTER TABLE projects ADD COLUMN internal_audit_id VARCHAR(50)