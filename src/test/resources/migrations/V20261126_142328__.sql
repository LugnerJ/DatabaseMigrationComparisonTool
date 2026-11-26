DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    performance_rating INTEGER,
    job_title VARCHAR(150)
);
CREATE TABLE department_budgets (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    fiscal_year INTEGER,
    allocated_amount NUMERIC(15, 2),
    spent_amount NUMERIC(15, 2),
    adjustment_factor DOUBLE PRECISION,
    notes TEXT
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    deadline DATE,
    completion_percentage INTEGER,
    status VARCHAR(50),
    priority_level INTEGER
);
CREATE TABLE employee_tasks (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    task_description TEXT,
    assigned_date TIMESTAMP WITH TIME ZONE,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours DOUBLE PRECISION
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    milestone_id INTEGER REFERENCES project_milestones(id),
    role_assigned VARCHAR(100),
    assignment_date DATE DEFAULT CURRENT_DATE
);
CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!';
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON project_milestones TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT manager_role TO analyst_user;
INSERT INTO departments (name, location, budget_limit) VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO departments (name, location, budget_limit) VALUES ('Human Resources', 'Building B', 1200000.00);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, performance_rating, job_title) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', '2020-01-15', 85000.00, 5, 'Senior Engineer');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary, performance_rating, job_title) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', '2021-03-22', 92000.00, 4, 'Lead Engineer');
INSERT INTO project_milestones (project_name, deadline, completion_percentage, status, priority_level) VALUES ('Cloud Migration', '2025-12-01', 25, 'In Progress', 1);
INSERT INTO project_milestones (project_name, deadline, completion_percentage, status, priority_level) VALUES ('Security Audit', '2024-06-30', 80, 'Testing', 2);
INSERT INTO employee_tasks (employee_id, task_description, assigned_date, due_date, estimated_hours) VALUES (1, 'Refactor Database Schema', CURRENT_TIMESTAMP, '2024-08-01', 40.5);
INSERT INTO employee_tasks (employee_id, task_description, assigned_date, due_date, estimated_hours) VALUES (2, 'Review Security Protocols', CURRENT_TIMESTAMP, '2024-09-15', 120.0);
INSERT INTO project_assignments (employee_id, milestone_id, role_assigned) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (employee_id, milestone_id, role_assigned) VALUES (2, 2, 'Security Analyst');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE department_budgets ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0.00;
ALTER TABLE project_milestones ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE employees ALTER COLUMN performance_rating SET DEFAULT 3;
ALTER TABLE employee_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN location SET NOT NULL;
ALTER TABLE project_milestones ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN assignment_date SET DEFAULT CURRENT_DATE;
ALTER TABLE departments ADD COLUMN internal_code CHAR(10);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN dependencies TEXT;
ALTER TABLE employee_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN years_of_service INTEGER;
ALTER TABLE project_milestones ADD COLUMN primary_contractor VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE departments ADD COLUMN office_building VARCHAR(100);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_extension VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE department_budgets ADD COLUMN fiscal_quarter INTEGER;
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN billing_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN access_level_required INTEGER;
ALTER TABLE project_milestones ADD COLUMN meeting_room_id INTEGER;
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employee_tasks ADD COLUMN related_department_id INTEGER;
ALTER TABLE departments ADD COLUMN is_restricted BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN is_contractor BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN has_parking_access BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN hours_logged DOUBLE PRECISION;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN completion_notes TEXT;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN final_evaluation_score INTEGER;
ALTER TABLE departments ADD COLUMN primary_tech_stack TEXT;
ALTER TABLE employees ADD COLUMN team_lead_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN sponsor_department_id INTEGER;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN certifications_held TEXT;
ALTER TABLE project_assignments ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN external_site_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN is_active_duty BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN work_location_preference VARCHAR(50);
ALTER TABLE departments ADD COLUMN yearly_growth_target DOUBLE PRECISION;
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN internal_project_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN task_complexity_rating INTEGER;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE employees ADD COLUMN professional_bio TEXT;
ALTER TABLE project_milestones ADD COLUMN project_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE project_assignments ADD COLUMN feedback_notes TEXT;
ALTER TABLE departments ADD COLUMN room_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN vehicle_plate_number VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN hardware_requirements TEXT;
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN status_update_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN building_manager_id INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_path TEXT;
ALTER TABLE project_milestones ADD COLUMN cloud_infrastructure_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN secondary_role VARCHAR(100);
ALTER TABLE departments ADD COLUMN primary_service_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN badge_access_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN total_budget_allocated NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN disciplinary_record TEXT;
ALTER TABLE project_assignments ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN background_check_status VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN data_classification_level INTEGER;
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE project_assignments ADD COLUMN task_dependency_id INTEGER;
ALTER TABLE departments ADD COLUMN department_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_review_date DATE;
ALTER TABLE project_milestones ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN internal_wiki_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN work_permit_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN equipment_issued_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE project_milestones ADD COLUMN milestone_description TEXT;
ALTER TABLE departments ADD COLUMN maintenance_schedule_day VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN priority_override BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN talent_pool_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN project_type_id INTEGER;
ALTER TABLE departments ADD COLUMN is_open_plan BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN payroll_bank_account VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN sign_off_date DATE;
ALTER TABLE departments ADD COLUMN storage_unit_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN clearance_level_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN audit_trail_log TEXT;
ALTER TABLE departments ADD COLUMN primary_software_vendor VARCHAR(100);
ALTER TABLE employees ADD COLUMN talent_potential_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_remote_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN last_facility_inspection_date DATE;
ALTER TABLE employees ADD COLUMN union_membership_number VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN budget_variance NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE employees ADD COLUMN career_path_category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN team_dynamics_score INTEGER;
ALTER TABLE departments ADD COLUMN network_subnet_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN client_feedback_rating INTEGER;
ALTER TABLE departments ADD COLUMN fire_safety_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN social_media_link VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN final_approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN water_cooling_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN visa_expiry_date DATE;
ALTER TABLE project_milestones ADD COLUMN technical_debt_hours DOUBLE PRECISION;
ALTER TABLE departments ADD COLUMN access_card_prefix VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN custom_workflow_id INTEGER;
ALTER TABLE departments ADD COLUMN is_fully_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN blood_donor_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN infrastructure_load_limit DOUBLE PRECISION;
ALTER TABLE departments ADD COLUMN vendor_portal_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN loyalty_points INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_code_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN site_manager_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN project_objective_text TEXT;
ALTER TABLE departments ADD COLUMN cooling_system_vendor VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_evaluation_comment TEXT;
ALTER TABLE project_assignments ADD COLUMN is_overtime_authorized BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN primary_hardware_vendor VARCHAR(100);
ALTER TABLE employees ADD COLUMN disability_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN project_legacy_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_subsidized BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN preferred_communication_channel VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN budget_approval_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN maintenance_team_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN time_tracking_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN status_last_updated TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN safety_rating_index INTEGER;
ALTER TABLE employees ADD COLUMN work_log_public_view BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN risk_assessment_date DATE;
ALTER TABLE departments ADD COLUMN is_centrally_managed BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_payroll_process_date DATE;
ALTER TABLE project_milestones ADD COLUMN resource_allocation_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_supply_budget_limit NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN travel_allowance_limit NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN milestone_sequence_number INTEGER;
ALTER TABLE departments ADD COLUMN emergency_exit_plan_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_target_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN client_project_reference VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_maintenance_contractor VARCHAR(100);
ALTER TABLE employees ADD COLUMN training_requirements_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_logged_total DOUBLE PRECISION;
ALTER TABLE departments ADD COLUMN primary_emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_background_check_date DATE;
ALTER TABLE project_milestones ADD COLUMN security_vulnerability_count INTEGER;
ALTER TABLE departments ADD COLUMN is_energy_star_certified BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN secondary_contact_phone VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN sprint_velocity_score INTEGER;
ALTER TABLE departments ADD COLUMN building_management_system_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_office_location VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN stakeholder_contact_info TEXT;
ALTER TABLE departments ADD COLUMN janitorial_service_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_vacation_approval_date DATE;
ALTER TABLE project_milestones ADD COLUMN hardware_deployment_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_security_level INTEGER;
ALTER TABLE employees ADD COLUMN last_salary_adjustment_date DATE;
ALTER TABLE project_milestones ADD COLUMN project_lifecycle_stage VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_leased_property BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_professional_training_date DATE;
ALTER TABLE project_milestones ADD COLUMN compliance_rating_index INTEGER;
ALTER TABLE departments ADD COLUMN fire_alarm_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_performance_feedback_date DATE;
ALTER TABLE project_milestones ADD COLUMN dependency_graph_reference TEXT;
ALTER TABLE departments ADD COLUMN primary_internet_provider VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN project_funding_source VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_climate_controlled BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN last_badge_refresh_date DATE;
ALTER TABLE project_milestones ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN parking_capacity_count INTEGER;
ALTER TABLE employees ADD COLUMN job_description_link VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN risk_mitigation_plan_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_smoke_free BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN travel_preferences_json_data TEXT;
ALTER TABLE project_milestones ADD COLUMN project_sprint_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN site_visitor_policy_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_incident_report_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN project_management_tool_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN visitor_parking_spaces INTEGER;
ALTER TABLE employees ADD COLUMN office_equipment_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN project_dependency_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN access_door_code_prefix VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_workspace_audit_date DATE;
ALTER TABLE project_milestones ADD COLUMN project_status_report_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN emergency_assembly_point VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_computer_refresh_date DATE;
ALTER TABLE project_milestones ADD COLUMN technical_design_document_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_management_contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN last_id_photo_date DATE;
ALTER TABLE project_milestones ADD COLUMN project_roadmap_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN key_management_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_biometric_scan_date DATE;
ALTER TABLE project_milestones ADD COLUMN project_resource_planning_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN last_pest_control_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_address TEXT;
ALTER TABLE project_milestones ADD COLUMN project_performance_metric_url VARCHAR(255)