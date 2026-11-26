DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    manager_name VARCHAR(255),
    description TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    office_code VARCHAR(10)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    position VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    actual_cost NUMERIC(15, 2),
    client_name VARCHAR(255),
    notes TEXT
);

CREATE TABLE project_milestones (
    milestone_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_percentage INTEGER,
    reviewer_name VARCHAR(255),
    comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_description VARCHAR(255),
    assigned_date DATE,
    hours_per_week INTEGER
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (dept_id, name, budget, location, manager_name) VALUES (1, 'Engineering', 1000000.00, 'Building A', 'Alice Smith');
INSERT INTO departments (dept_id, name, budget, location, manager_name) VALUES (2, 'HR', 500000.00, 'Building B', 'Bob Jones');
INSERT INTO departments (dept_id, name, budget, location, manager_name) VALUES (3, 'Finance', 750000.00, 'Building C', 'Charlie Brown');
INSERT INTO departments (dept_id, name, budget, location, manager_name) VALUES (4, 'Sales', 600000.00, 'Building D', 'Diana Prince');
INSERT INTO departments (dept_id, name, budget, location, manager_name) VALUES (5, 'Marketing', 400000.00, 'Building E', 'Edward Norton');

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, position) VALUES (101, 1, 'John', 'Doe', 'john.doe@corp.com', 85000.00, 'Lead Dev');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, position) VALUES (102, 1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000.00, 'Architect');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, position) VALUES (103, 2, 'Emily', 'Davis', 'emily.d@corp.com', 60000.00, 'HR Specialist');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, position) VALUES (104, 3, 'Michael', 'Wilson', 'michael.w@corp.com', 75000.00, 'Accountant');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, salary, position) VALUES (105, 4, 'Sarah', 'Miller', 'sarah.m@corp.com', 65000.00, 'Sales Rep');

INSERT INTO projects (project_id, name, status, priority, budget_allocated) VALUES (1, 'Cloud Migration', 'Active', 1, 200000.00);
INSERT INTO projects (project_id, name, status, priority, budget_allocated) VALUES (2, 'AI Chatbot', 'In Progress', 2, 150000.00);
INSERT INTO projects (project_id, name, status, priority, budget_allocated) VALUES (3, 'Security Audit', 'Completed', 3, 50000.00);

INSERT INTO project_milestones (milestone_id, project_id, title, due_date, completion_percentage) VALUES (1, 1, 'Requirement Analysis', '2023-12-01', 100);
INSERT INTO project_milestones (milestone_id, project_id, title, due_date, completion_percentage) VALUES (2, 1, 'Development Phase', '2024-03-01', 50);
INSERT INTO project_milestones (milestone_id, project_id, title, due_date, completion_percentage) VALUES (3, 2, 'Initial Prototype', '2024-01-15', 80);

INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_per_week) VALUES (1, 1, 101, 'Lead', 40);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_per_week) VALUES (2, 1, 102, 'Developer', 40);
INSERT INTO project_assignments (assignment_id, project_id, emp_id, role_description, hours_per_week) VALUES (3, 2, 101, 'Consultant', 10);

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN has_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN status VARCHAR(20);
ALTER TABLE employees ADD COLUMN language_preference VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE departments ADD COLUMN regional_office_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN governance_board_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN external_resource_required BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN employee_badge_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_impact_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN business_unit_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN regulatory_compliance_requirement VARCHAR(255);
ALTER TABLE project_milestones ADD COLUMN technical_debt_incurred BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN fiscal_year_end_month INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN project_lead_emp_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;
ALTER TABLE departments ADD COLUMN primary_contact_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN tenure_in_years INTEGER;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN dependency_milestone_id INTEGER;
ALTER TABLE departments ADD COLUMN secondary_contact_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN tax_file_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN time_off_requested BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN building_access_level INTEGER;
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN agile_methodology_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_milestones ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN overhead_cost_center_id INTEGER;
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN estimated_roi_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN performance_feedback TEXT;
ALTER TABLE departments ADD COLUMN compliance_officer_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN training_completion_date DATE;
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN validation_stamp TIMESTAMP;
ALTER TABLE departments ADD COLUMN office_capacity INTEGER;
ALTER TABLE employees ADD COLUMN has_driving_license BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN last_review_date DATE;
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(255);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_segment VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN resource_allocation_notes TEXT;
ALTER TABLE departments ADD COLUMN security_protocol_version VARCHAR(20);
ALTER TABLE employees ADD COLUMN library_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN total_man_hours_planned INTEGER;
ALTER TABLE project_assignments ADD COLUMN access_rights_level INTEGER;
ALTER TABLE departments ADD COLUMN cleaning_service_provider VARCHAR(255);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN market_launch_date DATE;
ALTER TABLE project_milestones ADD COLUMN review_meeting_id INTEGER;
ALTER TABLE departments ADD COLUMN fire_safety_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_country VARCHAR(100);
ALTER TABLE projects ADD COLUMN strategic_importance_rank INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_assignment BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN mailing_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN financial_quarter_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN stakeholder_approval_required BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE projects ADD COLUMN marketing_campaign_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN daily_standup_attended BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN key_card_access_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN sign_off_electronic_signature VARCHAR(255);
ALTER TABLE departments ADD COLUMN reception_desk_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN cloud_infrastructure_provider VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN time_sheet_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN vending_machine_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_pronouns VARCHAR(20);
ALTER TABLE projects ADD COLUMN legacy_system_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN version_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN water_cooler_location VARCHAR(50);
ALTER TABLE employees ADD COLUMN has_company_car BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN backup_frequency VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN desk_location_id INTEGER;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE employees ADD COLUMN employee_referral_bonus_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN task_automation_script_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN plant_maintenance_contractor VARCHAR(255);
ALTER TABLE employees ADD COLUMN pension_fund_account_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_wiki_url VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN remote_access_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN network_subnet_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN social_security_number_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN source_code_repository_url VARCHAR(500);
ALTER TABLE project_milestones ADD COLUMN documentation_generator_id INTEGER;
ALTER TABLE departments ADD COLUMN janitorial_service_frequency VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_web_site_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN automated_testing_suite_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN project_role_hierarchy_level INTEGER;
ALTER TABLE departments ADD COLUMN climate_control_settings_zone VARCHAR(50);
ALTER TABLE employees ADD COLUMN professional_certification_list TEXT;
ALTER TABLE projects ADD COLUMN jira_board_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN automated_email_notification_enabled BOOLEAN DEFAULT TRUE;