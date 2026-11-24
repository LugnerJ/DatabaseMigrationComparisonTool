DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT UNIQUE NOT NULL,
    location TEXT DEFAULT 'Headquarters',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    budget INTEGER,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    status TEXT DEFAULT 'Planning'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    priority INTEGER DEFAULT 1,
    description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_assignments (
    task_id INTEGER REFERENCES tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (task_id, employee_id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON task_assignments TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_name TEXT;
ALTER TABLE employees ADD COLUMN office_number TEXT;
ALTER TABLE tasks ADD COLUMN risk_level TEXT;
ALTER TABLE employees ADD COLUMN social_security_id TEXT;
ALTER TABLE projects ADD COLUMN objective_summary TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER REFERENCES tasks(id);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN certification_level TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN revision_number INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN total_milestones INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN preferred_language TEXT DEFAULT 'EN';
ALTER TABLE departments ADD COLUMN regional_headquarters TEXT;
ALTER TABLE tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN category_tag TEXT;
ALTER TABLE employees ADD COLUMN blood_type TEXT;
ALTER TABLE departments ADD COLUMN primary_ledger_code TEXT;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE projects ADD COLUMN quality_assurance_lead TEXT;
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE departments ADD COLUMN maintenance_window_day TEXT;
ALTER TABLE tasks ADD COLUMN blocker_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN regulatory_compliance_id TEXT;
ALTER TABLE employees ADD COLUMN parking_spot_id TEXT;
ALTER TABLE departments ADD COLUMN sector_id TEXT;
ALTER TABLE tasks ADD COLUMN owner_id INTEGER REFERENCES employees(id);
ALTER TABLE projects ADD COLUMN project_logo_url TEXT;
ALTER TABLE employees ADD COLUMN full_time_equivalent_ratio NUMERIC(3,2);
ALTER TABLE departments ADD COLUMN audit_cycle_months INTEGER;
ALTER TABLE tasks ADD COLUMN archieved_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN sustainability_index INTEGER;
ALTER TABLE employees ADD COLUMN travel_allowance INTEGER;
ALTER TABLE departments ADD COLUMN risk_category TEXT;
ALTER TABLE tasks ADD COLUMN tag_list TEXT;
ALTER TABLE projects ADD COLUMN legal_clearance_date DATE;
ALTER TABLE employees ADD COLUMN health_insurance_id TEXT;
ALTER TABLE departments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_manager_email TEXT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN capacity_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE projects ADD COLUMN vendor_contract_id TEXT;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE departments ADD COLUMN power_consumption_unit TEXT;
ALTER TABLE tasks ADD COLUMN incident_report_id TEXT;
ALTER TABLE projects ADD COLUMN fiscal_year_code TEXT;
ALTER TABLE employees ADD COLUMN clearance_level TEXT;
ALTER TABLE departments ADD COLUMN building_id TEXT;
ALTER TABLE tasks ADD COLUMN original_estimation_date DATE;
ALTER TABLE projects ADD COLUMN primary_stakeholder TEXT;
ALTER TABLE employees ADD COLUMN biometric_id_reference TEXT;
ALTER TABLE departments ADD COLUMN tax_status TEXT;
ALTER TABLE tasks ADD COLUMN rollback_procedure_notes TEXT;
ALTER TABLE projects ADD COLUMN environmental_impact_rating TEXT;
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE departments ADD COLUMN floor_level INTEGER;
ALTER TABLE tasks ADD COLUMN validation_code TEXT;
ALTER TABLE projects ADD COLUMN version_control_tag TEXT;
ALTER TABLE employees ADD COLUMN uniform_size TEXT;
ALTER TABLE departments ADD COLUMN security_clearance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN source_repository_link TEXT;
ALTER TABLE projects ADD COLUMN knowledge_base_url TEXT;
ALTER TABLE employees ADD COLUMN emergency_action_plan_id TEXT;
ALTER TABLE departments ADD COLUMN union_represented BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN verification_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN strategic_alignment_score INTEGER;
ALTER TABLE employees ADD COLUMN work_station_id TEXT;
ALTER TABLE departments ADD COLUMN logistics_hub_id TEXT;
ALTER TABLE tasks ADD COLUMN customer_feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN archival_policy_id TEXT;
ALTER TABLE employees ADD COLUMN secondary_email TEXT;
ALTER TABLE departments ADD COLUMN waste_management_code TEXT;
ALTER TABLE tasks ADD COLUMN support_ticket_reference TEXT;
ALTER TABLE projects ADD COLUMN phase_name TEXT;
ALTER TABLE employees ADD COLUMN union_membership_number TEXT;
ALTER TABLE departments ADD COLUMN cafeteria_access_level INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_environment TEXT;
ALTER TABLE projects ADD COLUMN legacy_system_migration_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN fitness_program_opt_in BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fire_safety_zone TEXT;
ALTER TABLE tasks ADD COLUMN automation_script_id TEXT;
ALTER TABLE projects ADD COLUMN dashboard_id TEXT;
ALTER TABLE employees ADD COLUMN digital_signature_token TEXT;
ALTER TABLE departments ADD COLUMN janitorial_service_provider TEXT;
ALTER TABLE tasks ADD COLUMN post_mortem_document_url TEXT;
ALTER TABLE projects ADD COLUMN resource_allocation_strategy TEXT;
ALTER TABLE employees ADD COLUMN mentoring_assignment_id INTEGER;
ALTER TABLE departments ADD COLUMN energy_rating TEXT;
ALTER TABLE tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE projects ADD COLUMN project_charter_id TEXT