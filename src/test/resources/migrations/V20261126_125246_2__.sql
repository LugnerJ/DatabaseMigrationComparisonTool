DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_data;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employee_records;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employee_records (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    active_status BOOLEAN DEFAULT TRUE,
    internal_rank INTEGER,
    department_code CHAR(5),
    emergency_contact_phone VARCHAR(20),
    office_location VARCHAR(100),
    years_of_experience INTEGER
);
CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_head_id INTEGER REFERENCES employee_records(emp_id),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10),
    floor_number INTEGER,
    has_remote_policy BOOLEAN,
    primary_cost_center VARCHAR(50)
);
CREATE TABLE project_data (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    lead_manager_id INTEGER REFERENCES employee_records(emp_id),
    start_date DATE,
    end_date DATE,
    total_budget NUMERIC(15, 2),
    project_status VARCHAR(50),
    priority_level INTEGER,
    description TEXT,
    tags VARCHAR(255),
    compliance_required BOOLEAN,
    risk_score INTEGER
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_ref INTEGER REFERENCES project_data(project_id),
    milestone_name VARCHAR(200),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER,
    approved_by INTEGER REFERENCES employee_records(emp_id),
    verification_code VARCHAR(50),
    notes TEXT,
    priority_order INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_ref INTEGER REFERENCES employee_records(emp_id),
    project_ref INTEGER REFERENCES project_data(project_id),
    role_title VARCHAR(100),
    weekly_hours INTEGER,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN,
    department_ref INTEGER REFERENCES company_departments(dept_id),
    assignment_type VARCHAR(50),
    billing_rate NUMERIC(10, 2),
    performance_rating INTEGER
);
INSERT INTO employee_records (emp_id, first_name, last_name, email, salary, department_code) VALUES (1, 'John', 'Doe', 'john.doe@company.com', 85000.00, 'HR001');
INSERT INTO employee_records (emp_id, first_name, last_name, email, salary, department_code) VALUES (2, 'Jane', 'Smith', 'jane.smith@company.com', 95000.00, 'IT002');
INSERT INTO company_departments (dept_name, dept_head_id, budget_allocation) VALUES ('Engineering', 2, 500000.00);
INSERT INTO project_data (project_name, lead_manager_id, total_budget, project_status) VALUES ('Migration Alpha', 2, 100000.00, 'IN_PROGRESS');
INSERT INTO project_milestones (project_ref, milestone_name, due_date) VALUES (1, 'Phase One Completion', '2025-12-31');
INSERT INTO project_assignments (emp_ref, project_ref, role_title, weekly_hours) VALUES (2, 1, 'Lead Developer', 40);
GRANT SELECT, INSERT, UPDATE ON employee_records TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON company_departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_data TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;
GRANT SELECT ON employee_records TO data_analyst_user;
GRANT SELECT ON company_departments TO data_analyst_user;
GRANT SELECT ON project_data TO data_analyst_user;
GRANT SELECT ON project_milestones TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
ALTER TABLE employee_records ADD COLUMN last_login_date TIMESTAMP;
ALTER TABLE project_data ADD COLUMN internal_audit_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN complexity_factor INTEGER;
ALTER TABLE company_departments ADD COLUMN primary_region_manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_set_required TEXT;
ALTER TABLE employee_records ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN operational_cost_center VARCHAR(50);
ALTER TABLE project_data ADD COLUMN external_client_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN review_deadline DATE;
ALTER TABLE project_assignments ADD COLUMN project_clearance_level INTEGER;
ALTER TABLE employee_records ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN physical_address_id INTEGER;
ALTER TABLE project_data ADD COLUMN regulatory_body_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN validator_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated_total INTEGER;
ALTER TABLE employee_records ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE company_departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE project_data ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN milestone_weight DECIMAL(5,2);
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employee_records ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN hr_contact_id INTEGER;
ALTER TABLE project_data ADD COLUMN archival_date DATE;
ALTER TABLE project_milestones ADD COLUMN status_log TEXT;
ALTER TABLE project_assignments ADD COLUMN project_phase_group VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN termination_date DATE;
ALTER TABLE company_departments ADD COLUMN reporting_line_manager_id INTEGER;
ALTER TABLE project_data ADD COLUMN closure_reason TEXT;
ALTER TABLE project_milestones ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_key_id VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN tax_id_masked VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN local_time_zone VARCHAR(50);
ALTER TABLE project_data ADD COLUMN phase_one_budget NUMERIC(12,2);
ALTER TABLE project_milestones ADD COLUMN progress_snapshot_date DATE;
ALTER TABLE project_assignments ADD COLUMN team_group_id INTEGER;
ALTER TABLE employee_records ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN max_occupancy INTEGER;
ALTER TABLE project_data ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN quality_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN availability_percent INTEGER;
ALTER TABLE employee_records ADD COLUMN benefit_plan_id INTEGER;
ALTER TABLE company_departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_data ADD COLUMN partner_vendor_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN audit_trail_ref VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN desk_location_id INTEGER;
ALTER TABLE employee_records ADD COLUMN access_badge_id VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN cleaning_service_provider VARCHAR(100);
ALTER TABLE project_data ADD COLUMN steering_committee_lead VARCHAR(200);
ALTER TABLE project_milestones ADD COLUMN outcome_report_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_records ADD COLUMN onboarding_status VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN cafeteria_access_level INTEGER;
ALTER TABLE project_data ADD COLUMN parent_initiative_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN task_list_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN workstation_id INTEGER;
ALTER TABLE employee_records ADD COLUMN tenure_category VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN parking_permit_access BOOLEAN;
ALTER TABLE project_data ADD COLUMN project_board_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN contingency_reserve_used NUMERIC(12,2);
ALTER TABLE project_assignments ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employee_records ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN elevator_access_level INTEGER;
ALTER TABLE project_data ADD COLUMN technical_debt_score INTEGER;
ALTER TABLE project_milestones ADD COLUMN sign_off_date DATE;
ALTER TABLE project_assignments ADD COLUMN project_role_notes TEXT;
ALTER TABLE employee_records ADD COLUMN last_promotion_date DATE;
ALTER TABLE company_departments ADD COLUMN floor_access_code VARCHAR(20);
ALTER TABLE project_data ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN feedback_required_date DATE;
ALTER TABLE project_assignments ADD COLUMN daily_standup_id INTEGER;
ALTER TABLE employee_records ADD COLUMN internal_messenger_handle VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN keycard_system_id INTEGER;
ALTER TABLE project_data ADD COLUMN public_facing BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN primary_stakeholder_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employee_records ADD COLUMN salary_review_date DATE;
ALTER TABLE company_departments ADD COLUMN network_subnet_range VARCHAR(50);
ALTER TABLE project_data ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN sprint_id INTEGER;
ALTER TABLE employee_records ADD COLUMN vehicle_registration_plate VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN printer_group_id INTEGER;
ALTER TABLE project_data ADD COLUMN version_major INTEGER;
ALTER TABLE project_milestones ADD COLUMN pre_requisite_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_management_software_id INTEGER;
ALTER TABLE employee_records ADD COLUMN payroll_frequency VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN mail_room_code VARCHAR(10);
ALTER TABLE project_data ADD COLUMN version_minor INTEGER;
ALTER TABLE project_milestones ADD COLUMN escalation_threshold_percent INTEGER;
ALTER TABLE project_assignments ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE employee_records ADD COLUMN retirement_eligibility_date DATE;
ALTER TABLE company_departments ADD COLUMN emergency_exit_point VARCHAR(20);
ALTER TABLE project_data ADD COLUMN version_patch INTEGER;
ALTER TABLE project_milestones ADD COLUMN approval_workflow_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN software_license_assigned VARCHAR(100);
ALTER TABLE employee_records ADD COLUMN full_time_equivalent_ratio NUMERIC(3,2);
ALTER TABLE company_departments ADD COLUMN department_website_url VARCHAR(255);
ALTER TABLE project_data ADD COLUMN archive_status VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN testing_phase_duration_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_board_column_id INTEGER;