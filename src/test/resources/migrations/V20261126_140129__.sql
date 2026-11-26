DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role TEXT,
    joined_at DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2020-01-01', 85000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-06-15', 92000.00);

INSERT INTO projects (title, description, start_date, end_date, priority, status) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', '2023-12-31', 5, 'in_progress');
INSERT INTO projects (title, description, start_date, end_date, priority, status) VALUES ('New Website', 'Redesign company homepage', '2024-02-01', '2024-05-01', 3, 'planned');

INSERT INTO tasks (project_id, title, description, due_date, assigned_to, estimated_hours) VALUES (1, 'Setup VPC', 'Configure network VPC', '2023-02-01', 1, 40);
INSERT INTO tasks (project_id, title, description, due_date, assigned_to, estimated_hours) VALUES (1, 'Database Migration', 'Move data to RDS', '2023-03-01', 2, 80);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN head_of_department INTEGER REFERENCES employees(employee_id);
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact TEXT;
ALTER TABLE tasks ADD COLUMN progress_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN access_level TEXT;
ALTER TABLE departments ADD COLUMN site_manager TEXT;
ALTER TABLE departments ADD COLUMN building_code TEXT;
ALTER TABLE employees ADD COLUMN status_notes TEXT;
ALTER TABLE employees ADD COLUMN personal_email TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_members ADD COLUMN active_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN feedback_text TEXT;
ALTER TABLE departments ADD COLUMN room_number INTEGER;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN payroll_id TEXT;
ALTER TABLE employees ADD COLUMN pension_fund_code TEXT;
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN vendor_name TEXT;
ALTER TABLE tasks ADD COLUMN verification_status TEXT;
ALTER TABLE tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE project_members ADD COLUMN vacation_dates TEXT;
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE departments ADD COLUMN capacity INTEGER;
ALTER TABLE departments ADD COLUMN is_open BOOLEAN;
ALTER TABLE employees ADD COLUMN current_project_id INTEGER REFERENCES projects(project_id);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE projects ADD COLUMN approval_signatory TEXT;
ALTER TABLE tasks ADD COLUMN original_due_date DATE;
ALTER TABLE tasks ADD COLUMN priority_override BOOLEAN;
ALTER TABLE project_members ADD COLUMN certification_level TEXT;
ALTER TABLE project_members ADD COLUMN training_status TEXT;
ALTER TABLE departments ADD COLUMN cleaning_schedule TEXT;
ALTER TABLE departments ADD COLUMN maintenance_status TEXT;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_spot_number TEXT;
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN;
ALTER TABLE projects ADD COLUMN destruction_date DATE;
ALTER TABLE tasks ADD COLUMN recurring_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN recurrence_interval TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance TEXT;
ALTER TABLE project_members ADD COLUMN biometric_id TEXT;
ALTER TABLE departments ADD COLUMN printer_ip_address TEXT;
ALTER TABLE departments ADD COLUMN network_segment TEXT;
ALTER TABLE employees ADD COLUMN tax_bracket TEXT;
ALTER TABLE employees ADD COLUMN visa_status TEXT;
ALTER TABLE projects ADD COLUMN compliance_check TEXT;
ALTER TABLE projects ADD COLUMN safety_protocol_id TEXT;
ALTER TABLE tasks ADD COLUMN dependent_on_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN automated_deployment BOOLEAN;
ALTER TABLE project_members ADD COLUMN contract_type TEXT;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN access_code TEXT;
ALTER TABLE departments ADD COLUMN key_card_required BOOLEAN;
ALTER TABLE employees ADD COLUMN health_insurance_id TEXT;
ALTER TABLE employees ADD COLUMN dental_insurance_id TEXT;
ALTER TABLE projects ADD COLUMN financial_code TEXT;
ALTER TABLE projects ADD COLUMN regional_office TEXT;
ALTER TABLE tasks ADD COLUMN legacy_system_id TEXT;
ALTER TABLE tasks ADD COLUMN dependency_type TEXT;
ALTER TABLE project_members ADD COLUMN shift_pattern TEXT;
ALTER TABLE project_members ADD COLUMN overtime_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN floor_area_sqft NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN is_high_security BOOLEAN;
ALTER TABLE employees ADD COLUMN full_time_equivalent BOOLEAN;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN stakeholders_list TEXT;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN;
ALTER TABLE tasks ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE tasks ADD COLUMN code_quality_score INTEGER;
ALTER TABLE project_members ADD COLUMN remote_ip_address TEXT;
ALTER TABLE project_members ADD COLUMN vpn_account_id TEXT;
ALTER TABLE departments ADD COLUMN emergency_exit_id TEXT;
ALTER TABLE departments ADD COLUMN hazardous_materials_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_contact_phone TEXT;
ALTER TABLE employees ADD COLUMN next_of_kin TEXT;
ALTER TABLE projects ADD COLUMN project_type_code TEXT;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER REFERENCES projects(project_id);
ALTER TABLE tasks ADD COLUMN ticket_reference_id TEXT;
ALTER TABLE tasks ADD COLUMN escalation_level INTEGER;
ALTER TABLE project_members ADD COLUMN assignment_status TEXT;
ALTER TABLE project_members ADD COLUMN departure_date DATE;
ALTER TABLE departments ADD COLUMN department_head_email TEXT;
ALTER TABLE departments ADD COLUMN secondary_contact_email TEXT;
ALTER TABLE employees ADD COLUMN primary_language TEXT;
ALTER TABLE employees ADD COLUMN language_proficiency_level TEXT;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE projects ADD COLUMN environmental_impact_report TEXT;
ALTER TABLE tasks ADD COLUMN jira_id TEXT;
ALTER TABLE tasks ADD COLUMN bitbucket_url TEXT;
ALTER TABLE project_members ADD COLUMN access_card_id TEXT;
ALTER TABLE project_members ADD COLUMN locker_number TEXT;
ALTER TABLE departments ADD COLUMN ventilation_code TEXT;
ALTER TABLE departments ADD COLUMN lighting_system_type TEXT;
ALTER TABLE employees ADD COLUMN disability_accommodation TEXT;
ALTER TABLE employees ADD COLUMN workspace_type TEXT;
ALTER TABLE projects ADD COLUMN vendor_contact_info TEXT;
ALTER TABLE projects ADD COLUMN legal_clearance_status TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE project_members ADD COLUMN time_zone_offset INTERVAL;
ALTER TABLE project_members ADD COLUMN local_working_hours TEXT;
ALTER TABLE departments ADD COLUMN fire_extinguisher_count INTEGER;
ALTER TABLE departments ADD COLUMN sprinkler_system_last_checked DATE;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN severance_package_info TEXT;
ALTER TABLE projects ADD COLUMN archival_id_number TEXT;
ALTER TABLE projects ADD COLUMN physical_storage_location TEXT;
ALTER TABLE tasks ADD COLUMN incident_priority TEXT;
ALTER TABLE tasks ADD COLUMN downtime_duration_hours INTEGER;
ALTER TABLE project_members ADD COLUMN disciplinary_record TEXT;
ALTER TABLE project_members ADD COLUMN performance_review_date DATE;
ALTER TABLE departments ADD COLUMN humidity_control_active BOOLEAN;
ALTER TABLE departments ADD COLUMN temperature_set_point NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN professional_certifications TEXT;
ALTER TABLE employees ADD COLUMN linkedin_profile_url TEXT;
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN expected_roi_percentage NUMERIC(5, 2);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE project_members ADD COLUMN laptop_serial_number TEXT;
ALTER TABLE project_members ADD COLUMN hardware_lease_expiry DATE;
ALTER TABLE departments ADD COLUMN janitor_service_provider TEXT;
ALTER TABLE departments ADD COLUMN supply_refill_frequency TEXT;
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE employees ADD COLUMN credit_score_rating TEXT;
ALTER TABLE projects ADD COLUMN global_impact_region TEXT;
ALTER TABLE projects ADD COLUMN language_localization_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN error_logs_blob TEXT;
ALTER TABLE tasks ADD COLUMN recovery_steps TEXT;
ALTER TABLE project_members ADD COLUMN desk_location_id TEXT;
ALTER TABLE project_members ADD COLUMN office_access_restrictions TEXT;
ALTER TABLE departments ADD COLUMN server_rack_id TEXT;
ALTER TABLE departments ADD COLUMN cabling_standard TEXT;
ALTER TABLE employees ADD COLUMN last_review_score INTEGER;
ALTER TABLE employees ADD COLUMN management_potential_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN secondary_budget_source TEXT;
ALTER TABLE projects ADD COLUMN grant_funding_id TEXT;
ALTER TABLE tasks ADD COLUMN hotfix_needed BOOLEAN;
ALTER TABLE tasks ADD COLUMN rollback_procedure_verified BOOLEAN;
ALTER TABLE project_members ADD COLUMN building_access_badge_id TEXT;
ALTER TABLE project_members ADD COLUMN emergency_evacuation_role TEXT;
ALTER TABLE departments ADD COLUMN power_consumption_kwh NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN energy_rating TEXT;