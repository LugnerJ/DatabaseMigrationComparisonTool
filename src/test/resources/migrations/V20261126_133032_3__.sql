DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    location_city VARCHAR(50),
    office_floor INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    phone_number VARCHAR(20),
    job_title VARCHAR(50),
    work_status VARCHAR(20) DEFAULT 'FULL_TIME'
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    project_owner_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(30)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(50),
    assigned_at DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_rank INTEGER,
    notes TEXT,
    created_by VARCHAR(50),
    updated_at TIMESTAMP WITH TIME ZONE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_id, dept_name, dept_code, location_city, office_floor) VALUES (1, 'Engineering', 'ENG', 'Berlin', 2);
INSERT INTO departments (dept_id, dept_name, dept_code, location_city, office_floor) VALUES (2, 'Marketing', 'MKT', 'Munich', 1);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (101, 1, 'Alice', 'Schmidt', 'alice@company.com', '2022-01-15', 75000.00, 'Senior Dev');
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (102, 1, 'Bob', 'Mueller', 'bob@company.com', '2022-03-20', 68000.00, 'Junior Dev');

INSERT INTO projects (project_id, project_name, budget, start_date, end_date, priority_level, project_owner_id, status) VALUES (5001, 'Cloud Migration', 500000.00, '2023-01-01', '2023-12-31', 1, 101, 'IN_PROGRESS');
INSERT INTO projects (project_id, project_name, budget, start_date, end_date, priority_level, project_owner_id, status) VALUES (5002, 'Data Warehouse', 250000.00, '2023-06-01', '2024-06-01', 2, 101, 'PLANNING');

INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, actual_hours, priority_rank, notes, created_by) VALUES (9001, 5001, 'Setup VPC', 102, '2023-02-01 09:00:00+00', TRUE, 40, 38, 1, 'Initial network configuration', 'admin');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, actual_hours, priority_rank, notes, created_by) VALUES (9002, 5001, 'Deploy App', 101, '2023-03-01 17:00:00+00', FALSE, 80, 0, 2, 'Core deployment tasks', 'admin');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours, actual_hours, priority_rank, notes, created_by) VALUES (9003, 5002, 'Schema Design', 102, '2023-07-15 12:00:00+00', FALSE, 120, 10, 1, 'Database modeling', 'admin');

ALTER TABLE employees ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN department_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER REFERENCES departments(dept_id);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN audit_log TEXT;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(100);
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN base_city VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN requires_audit BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN social_security_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_cycle_days INTEGER DEFAULT 30;
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_factor NUMERIC(3, 2) DEFAULT 0.00;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN establishment_date DATE;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'EUR';
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(20);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN feature_flag_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_shared_service BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN head_of_dept INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN access_key_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN last_reviewer_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE project_tasks ADD COLUMN qa_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN max_headcount INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN industry_sector VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE departments ADD COLUMN tax_reference_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN gym_membership_active BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_team_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_node_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN corporate_entity_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN pension_fund_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN execution_environment VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_zone_level INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN current_project_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN log_retention_days INTEGER DEFAULT 30;
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN mentor_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN notification_recipient_group VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_end_month INTEGER DEFAULT 12;
ALTER TABLE employees ADD COLUMN performance_rating_last_year NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN target_market_segment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN performance_metric_value NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN disaster_recovery_plan_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_logo_filename VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sequence_number INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN management_level_rank INTEGER DEFAULT 1;
ALTER TABLE employees ADD COLUMN payroll_frequency_days INTEGER DEFAULT 30;
ALTER TABLE projects ADD COLUMN stakeholder_contact_list VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN error_threshold_limit INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN infrastructure_cost_center VARCHAR(20);
ALTER TABLE employees ADD COLUMN digital_signature_thumbprint VARCHAR(255);
ALTER TABLE projects ADD COLUMN quality_assurance_protocol_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN deployment_gate_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_wiki_page_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN user_security_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN regulatory_filing_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN capacity_utilization_factor NUMERIC(5, 4) DEFAULT 1.0000;
ALTER TABLE departments ADD COLUMN legal_entity_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN business_justification_text TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_score_mean NUMERIC(4, 2) DEFAULT 0.00;
ALTER TABLE departments ADD COLUMN audit_required_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN employment_agreement_date DATE;
ALTER TABLE projects ADD COLUMN internal_billing_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN time_to_complete_seconds INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN resource_allocation_method VARCHAR(20);
ALTER TABLE employees ADD COLUMN career_path_roadmap_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type_category VARCHAR(20) DEFAULT 'STANDARD';
ALTER TABLE project_tasks ADD COLUMN priority_weighting_factor NUMERIC(5, 2) DEFAULT 1.00;
ALTER TABLE departments ADD COLUMN primary_hub_office_id VARCHAR(10);
ALTER TABLE employees ADD COLUMN last_performance_review_date DATE;
ALTER TABLE projects ADD COLUMN operational_cost_center_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN task_completion_threshold_percentage INTEGER DEFAULT 100;
ALTER TABLE departments ADD COLUMN total_authorized_budget_yearly NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(20) DEFAULT 'NONE';
ALTER TABLE projects ADD COLUMN active_sprint_cycle_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN task_complexity_rating INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN is_branch_office BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN data_privacy_consent_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN partner_vendor_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automated_test_suite_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_legal_entity_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN workspace_identifier VARCHAR(20);
ALTER TABLE projects ADD COLUMN market_launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN cache_invalidation_policy VARCHAR(20);
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_payroll_adjustment_date DATE;
ALTER TABLE projects ADD COLUMN cross_departmental_cooperation_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN rollback_procedure_description TEXT;
ALTER TABLE departments ADD COLUMN public_relation_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN hardware_provisioning_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN financial_audit_period_years INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN resource_demand_forecast_units INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN environmental_compliance_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_eligibility_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN portfolio_group_identifier VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN system_dependency_version_mask VARCHAR(20);
ALTER TABLE departments ADD COLUMN operational_management_team_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN total_career_milestone_points INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN strategic_importance_index INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN task_archival_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN vendor_portal_access_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN professional_development_budget_yearly NUMERIC(10, 2) DEFAULT 0.00;
ALTER TABLE projects ADD COLUMN client_billing_account_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN workflow_engine_instance_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN primary_service_level_agreement_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_profile_picture_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN sustainability_report_due_date DATE;
ALTER TABLE project_tasks ADD COLUMN user_interface_element_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN global_reporting_region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN tax_residency_country_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN project_data_classification_level VARCHAR(20) DEFAULT 'INTERNAL';
ALTER TABLE project_tasks ADD COLUMN telemetry_data_point_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN facility_safety_certification_date DATE;
ALTER TABLE employees ADD COLUMN company_car_registration_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN fiscal_quarter_tracking_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN hardware_compatibility_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN energy_consumption_monitoring_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN employment_status_history_json_blob_placeholder TEXT;
ALTER TABLE projects ADD COLUMN product_roadmap_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN data_persistence_strategy_id VARCHAR(20)