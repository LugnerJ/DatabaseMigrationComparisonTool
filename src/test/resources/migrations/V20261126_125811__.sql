DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS office_locations;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS data_entry_user;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    location_name VARCHAR(255) NOT NULL,
    region_code VARCHAR(10) NOT NULL,
    floor_count INTEGER DEFAULT 1,
    is_active BOOLEAN DEFAULT TRUE,
    last_audited TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_id INTEGER REFERENCES office_locations(location_id),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_projects (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    assigned_dept INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE employee_details (
    emp_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE,
    hire_date DATE,
    dept_ref INTEGER REFERENCES departments(dept_id),
    salary_grade INTEGER,
    employee_status VARCHAR(50)
);

CREATE TABLE employee_performance (
    report_id INTEGER PRIMARY KEY,
    emp_ref INTEGER REFERENCES employee_details(emp_id),
    review_date DATE,
    performance_score INTEGER,
    manager_comments TEXT,
    reviewer_name VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_ref INTEGER REFERENCES company_projects(project_id),
    employee_ref INTEGER REFERENCES employee_details(emp_id),
    assignment_role VARCHAR(100),
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_entry_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON office_locations TO reporting_user;
GRANT SELECT ON departments TO reporting_user;
GRANT SELECT ON company_projects TO reporting_user;
GRANT SELECT ON employee_details TO reporting_user;
GRANT SELECT ON employee_performance TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;

GRANT INSERT, UPDATE, SELECT ON employee_details TO data_entry_user;
GRANT INSERT, UPDATE, SELECT ON employee_performance TO data_entry_user;
GRANT INSERT, UPDATE, SELECT ON project_assignments TO data_entry_user;

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN internal_phone_ext VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_details ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE employee_details ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employee_details ADD COLUMN linkedin_profile_url VARCHAR(500);

ALTER TABLE company_projects ADD COLUMN project_manager_name VARCHAR(255);
ALTER TABLE company_projects ADD COLUMN external_contractor_count INTEGER DEFAULT 0;
ALTER TABLE company_projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE company_projects ADD COLUMN technical_stack_description TEXT;
ALTER TABLE company_projects ADD COLUMN cloud_infrastructure_provider VARCHAR(50);
ALTER TABLE company_projects ADD COLUMN security_classification VARCHAR(20);
ALTER TABLE company_projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE company_projects ADD COLUMN git_repository_url VARCHAR(500);
ALTER TABLE company_projects ADD COLUMN jira_board_id VARCHAR(50);
ALTER TABLE company_projects ADD COLUMN client_contact_name VARCHAR(255);

ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_service_center BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fiscal_year_end_month INTEGER;
ALTER TABLE departments ADD COLUMN department_head_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN room_number_main VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_hq_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN has_satellite_office BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN overhead_percentage NUMERIC(5, 2);
ALTER TABLE departments ADD COLUMN facility_manager VARCHAR(255);

ALTER TABLE employee_performance ADD COLUMN self_assessment_text TEXT;
ALTER TABLE employee_performance ADD COLUMN peer_feedback_summary TEXT;
ALTER TABLE employee_performance ADD COLUMN goal_attainment_percentage NUMERIC(5, 2);
ALTER TABLE employee_performance ADD COLUMN training_recommendations TEXT;
ALTER TABLE employee_performance ADD COLUMN development_plan_id VARCHAR(50);
ALTER TABLE employee_performance ADD COLUMN promotion_readiness_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employee_performance ADD COLUMN mentorship_assigned_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN next_review_due_date DATE;
ALTER TABLE employee_performance ADD COLUMN reviewer_department_id INTEGER;
ALTER TABLE employee_performance ADD COLUMN hr_approval_status VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN skill_required_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN onboarding_completed_date DATE;
ALTER TABLE project_assignments ADD COLUMN offboarding_completed_date DATE;
ALTER TABLE project_assignments ADD COLUMN daily_standup_time TIME;
ALTER TABLE project_assignments ADD COLUMN access_level_granted VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hardware_provisioned_id VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN software_licenses_required TEXT;
ALTER TABLE project_assignments ADD COLUMN remote_access_vpn_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN team_communication_channel VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN emergency_escalation_contact VARCHAR(255)