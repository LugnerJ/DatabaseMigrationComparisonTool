DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location_code VARCHAR(10) NOT NULL,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INT DEFAULT 1,
    budget_allocated NUMERIC(15, 2),
    manager_id INT REFERENCES employees(emp_id)
);
CREATE TABLE project_metadata (
    meta_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    category_tag VARCHAR(100),
    archive_status BOOLEAN DEFAULT FALSE,
    external_reference_id VARCHAR(50)
);
CREATE TABLE project_milestones (
    milestone_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE employee_assignments (
    assignment_id INT PRIMARY KEY,
    emp_id INT REFERENCES employees(emp_id),
    project_id INT REFERENCES projects(project_id),
    role_description VARCHAR(200),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(emp_id),
    task_description TEXT,
    estimated_hours INT,
    actual_hours INT,
    completion_percentage INT DEFAULT 0
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO project_manager;
GRANT SELECT ON projects TO junior_developer;
GRANT SELECT, UPDATE(completion_percentage, actual_hours) ON project_tasks TO junior_developer;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_center_id INT;
ALTER TABLE project_milestones ADD COLUMN complexity_score INT;
ALTER TABLE employee_assignments ADD COLUMN is_primary BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN priority_weight INT;
ALTER TABLE departments ADD COLUMN audit_trail_id INT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_metadata ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE employee_assignments ADD COLUMN clearance_level INT;
ALTER TABLE project_tasks ADD COLUMN deadline_timestamp TIMESTAMP;
ALTER TABLE departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN manager_approval BOOLEAN;
ALTER TABLE employee_assignments ADD COLUMN supervisor_id INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE departments ADD COLUMN head_of_dept_id INT;
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN source_system_code VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE employee_assignments ADD COLUMN shift_start TIME;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_id INT;
ALTER TABLE employees ADD COLUMN nationality VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_metadata ADD COLUMN retention_policy_id INT;
ALTER TABLE project_milestones ADD COLUMN target_outcome TEXT;
ALTER TABLE employee_assignments ADD COLUMN base_salary_adjustment NUMERIC(10,2);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE employees ADD COLUMN office_building_id INT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_metadata ADD COLUMN encrypted_flag BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN risk_assessment_rating INT;
ALTER TABLE employee_assignments ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE departments ADD COLUMN reporting_line_id INT;
ALTER TABLE employees ADD COLUMN language_proficiency_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_standard_id INT;
ALTER TABLE project_metadata ADD COLUMN legacy_data_flag BOOLEAN;
ALTER TABLE project_milestones ADD COLUMN budget_impact_analysis TEXT;
ALTER TABLE employee_assignments ADD COLUMN equipment_id INT;
ALTER TABLE project_tasks ADD COLUMN milestone_ref_id INT;
ALTER TABLE departments ADD COLUMN functional_area VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_clearance_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN regional_sales_zone VARCHAR(50);
ALTER TABLE project_metadata ADD COLUMN access_control_list_id INT;
ALTER TABLE project_milestones ADD COLUMN stakeholder_approval_required BOOLEAN;
ALTER TABLE employee_assignments ADD COLUMN team_lead_id INT;
ALTER TABLE project_tasks ADD COLUMN incident_log_id INT;
ALTER TABLE departments ADD COLUMN secondary_contact_name VARCHAR(150);
ALTER TABLE employees ADD COLUMN payroll_bank_account_info VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_impact_score INT;
ALTER TABLE project_metadata ADD COLUMN encryption_algorithm_id INT;
ALTER TABLE project_milestones ADD COLUMN outcome_measurement_method VARCHAR(100);
ALTER TABLE employee_assignments ADD COLUMN training_completion_date DATE;
ALTER TABLE project_tasks ADD COLUMN escalation_threshold_hours INT;
ALTER TABLE departments ADD COLUMN administrative_unit_id INT;
ALTER TABLE employees ADD COLUMN personal_web_profile_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_tolerance_threshold NUMERIC(5,2);
ALTER TABLE project_metadata ADD COLUMN server_cluster_id INT;
ALTER TABLE project_milestones ADD COLUMN resource_allocation_notes TEXT;
ALTER TABLE employee_assignments ADD COLUMN secondary_skill_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN alternative_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN regulatory_filing_deadline DATE;
ALTER TABLE project_metadata ADD COLUMN storage_bucket_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN project_value_estimated NUMERIC(15,2);
ALTER TABLE employee_assignments ADD COLUMN hours_per_week_committed INT;
ALTER TABLE project_tasks ADD COLUMN revision_history_ref VARCHAR(50);
ALTER TABLE departments ADD COLUMN hierarchy_level INT;
ALTER TABLE employees ADD COLUMN home_address_line1 VARCHAR(255);
ALTER TABLE projects ADD COLUMN profit_center_id INT;
ALTER TABLE project_metadata ADD COLUMN cloud_provider_id INT;
ALTER TABLE project_milestones ADD COLUMN dependency_chain_id INT;
ALTER TABLE employee_assignments ADD COLUMN performance_rating_internal INT;
ALTER TABLE project_tasks ADD COLUMN task_priority_category VARCHAR(20);
ALTER TABLE departments ADD COLUMN public_contact_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN fiscal_year_code VARCHAR(10);
ALTER TABLE project_metadata ADD COLUMN disaster_recovery_group_id INT;
ALTER TABLE project_milestones ADD COLUMN public_visibility_flag BOOLEAN;
ALTER TABLE employee_assignments ADD COLUMN temporary_access_token VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE departments ADD COLUMN department_website_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN operational_cost_code VARCHAR(20);
ALTER TABLE project_metadata ADD COLUMN hardware_spec_version VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN contingency_fund_amount NUMERIC(15,2);
ALTER TABLE employee_assignments ADD COLUMN mentor_assigned_id INT;
ALTER TABLE project_tasks ADD COLUMN re_work_required BOOLEAN;
ALTER TABLE departments ADD COLUMN organizational_goal_description TEXT;
ALTER TABLE employees ADD COLUMN dietary_restrictions_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN customer_support_ticket_id INT;
ALTER TABLE project_metadata ADD COLUMN index_partition_key VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN progress_snapshot_id INT;
ALTER TABLE employee_assignments ADD COLUMN access_rights_template_id INT;
ALTER TABLE project_tasks ADD COLUMN automated_testing_results_link VARCHAR(255);