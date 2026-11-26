DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance_logs;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS company_projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS hr_admin_user;
DROP USER IF EXISTS finance_auditor_user;
CREATE USER hr_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER finance_auditor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade SMALLINT,
    is_active BOOLEAN DEFAULT TRUE,
    internal_rank INTEGER,
    office_location VARCHAR(100),
    emergency_contact_phone VARCHAR(50),
    years_of_service INTEGER
);
CREATE TABLE company_departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget_allocation NUMERIC(15, 2),
    head_of_department_id INTEGER,
    floor_number INTEGER,
    building_code VARCHAR(10),
    is_operational BOOLEAN
);
CREATE TABLE company_projects (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(255) NOT NULL,
    start_date DATE,
    estimated_end_date DATE,
    department_owner_id INTEGER REFERENCES company_departments(department_id),
    priority_level SMALLINT,
    project_status VARCHAR(50)
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES company_projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    hours_allocated INTEGER,
    assignment_date DATE
);
CREATE TABLE employee_performance_logs (
    log_id INTEGER PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    review_date DATE,
    performance_score INTEGER,
    reviewer_name VARCHAR(255),
    comments TEXT
);
CREATE TABLE department_resources (
    resource_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES company_departments(department_id),
    resource_type VARCHAR(50),
    quantity_available INTEGER,
    last_inventory_check DATE
);
GRANT SELECT ON employees TO hr_admin_user;
GRANT INSERT, UPDATE ON employees TO hr_admin_user;
GRANT SELECT ON company_departments TO hr_admin_user;
GRANT SELECT ON company_projects TO hr_admin_user;
GRANT SELECT ON project_assignments TO hr_admin_user;
GRANT SELECT ON employee_performance_logs TO hr_admin_user;
GRANT INSERT ON employee_performance_logs TO hr_admin_user;
GRANT SELECT ON company_departments TO finance_auditor_user;
GRANT SELECT ON department_resources TO finance_auditor_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN previous_employer_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN base_salary_currency VARCHAR(5);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE company_departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN business_unit_name VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN head_count_quota INTEGER;
ALTER TABLE company_departments ADD COLUMN maintenance_schedule_day VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN secondary_department_code VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN tax_jurisdiction VARCHAR(50);
ALTER TABLE company_departments ADD COLUMN operational_hours_start TIME;
ALTER TABLE company_projects ADD COLUMN external_client_name VARCHAR(255);
ALTER TABLE company_projects ADD COLUMN project_budget_cap NUMERIC(15, 2);
ALTER TABLE company_projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE company_projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE company_projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE company_projects ADD COLUMN technological_stack TEXT;
ALTER TABLE company_projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE company_projects ADD COLUMN jira_ticket_prefix VARCHAR(10);
ALTER TABLE company_projects ADD COLUMN project_milestone_count INTEGER;
ALTER TABLE company_projects ADD COLUMN requires_vpn BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN is_lead_assignment BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN weekly_time_commitment_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_approval_status BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN specific_skill_required VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN access_permissions_level VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hardware_provisioning_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN workspace_location_code VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_rate_multiplier NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN extension_requested BOOLEAN;
ALTER TABLE employee_performance_logs ADD COLUMN qualitative_feedback TEXT;
ALTER TABLE employee_performance_logs ADD COLUMN quantitative_metric_value NUMERIC(10, 2);
ALTER TABLE employee_performance_logs ADD COLUMN peer_review_count INTEGER;
ALTER TABLE employee_performance_logs ADD COLUMN self_assessment_submitted BOOLEAN;
ALTER TABLE employee_performance_logs ADD COLUMN bonus_eligibility_status BOOLEAN;
ALTER TABLE employee_performance_logs ADD COLUMN career_path_alignment_score INTEGER;
ALTER TABLE employee_performance_logs ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE employee_performance_logs ADD COLUMN improvement_plan_required BOOLEAN;
ALTER TABLE employee_performance_logs ADD COLUMN next_review_suggested_date DATE;
ALTER TABLE employee_performance_logs ADD COLUMN peer_reviewer_id_list VARCHAR(500);
ALTER TABLE department_resources ADD COLUMN procurement_vendor_name VARCHAR(255);
ALTER TABLE department_resources ADD COLUMN depreciation_rate_annual NUMERIC(5, 2);
ALTER TABLE department_resources ADD COLUMN serial_number VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN purchase_order_reference VARCHAR(100);
ALTER TABLE department_resources ADD COLUMN current_assigned_employee_id INTEGER;
ALTER TABLE department_resources ADD COLUMN lease_expiration_date DATE;
ALTER TABLE department_resources ADD COLUMN maintenance_history_log TEXT;
ALTER TABLE department_resources ADD COLUMN replacement_value NUMERIC(15, 2);
ALTER TABLE department_resources ADD COLUMN storage_unit_number VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN security_protocol_required BOOLEAN