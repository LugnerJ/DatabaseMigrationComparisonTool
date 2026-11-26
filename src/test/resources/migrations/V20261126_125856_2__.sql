DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_departments;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50)
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget NUMERIC(20, 2)
);

CREATE TABLE employee_departments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    department_id INT REFERENCES departments(department_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_code VARCHAR(20) UNIQUE NOT NULL,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority_level INT,
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    estimated_hours INT,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 75000.00, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 65000.00, 'Junior Developer');
INSERT INTO departments (department_name, location_city, budget) VALUES ('Engineering', 'New York', 5000000.00);
INSERT INTO departments (department_name, location_city, budget) VALUES ('Operations', 'London', 2000000.00);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_iban VARCHAR(50);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN skype_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_address TEXT;
ALTER TABLE employees ADD COLUMN current_manager_id INT;
ALTER TABLE employees ADD COLUMN office_floor INT;
ALTER TABLE employees ADD COLUMN desk_number INT;
ALTER TABLE employees ADD COLUMN laptop_serial_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN security_clearance_level INT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN resignation_date DATE;
ALTER TABLE employees ADD COLUMN notice_period_days INT;
ALTER TABLE employees ADD COLUMN termination_reason TEXT;
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE employees ADD COLUMN life_insurance_beneficiary VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN driving_license_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN city_of_residence VARCHAR(100);
ALTER TABLE employees ADD COLUMN zip_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN country_of_residence VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_commute_mode VARCHAR(50);
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE employees ADD COLUMN t_shirt_size VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_notes TEXT;
ALTER TABLE employees ADD COLUMN secondary_bank_account_iban VARCHAR(50);
ALTER TABLE employees ADD COLUMN alternative_tax_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_fund_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN union_membership_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE employees ADD COLUMN years_of_experience INT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE employees ADD COLUMN emergency_contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN primary_technology_stack TEXT;
ALTER TABLE projects ADD COLUMN secondary_technology_stack TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN jira_project_key VARCHAR(20);
ALTER TABLE projects ADD COLUMN slack_channel_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_project_notes TEXT;
ALTER TABLE projects ADD COLUMN risk_assessment_score INT;
ALTER TABLE projects ADD COLUMN client_company_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN security_requirements_text TEXT;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE projects ADD COLUMN approved_by INT;
ALTER TABLE projects ADD COLUMN maintenance_start_date DATE;
ALTER TABLE projects ADD COLUMN sunset_date DATE;
ALTER TABLE projects ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN billing_rate_per_hour NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN hours_spent_total INT;
ALTER TABLE projects ADD COLUMN progress_percentage INT;
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE projects ADD COLUMN last_updated_by INT;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN design_assets_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN testing_framework VARCHAR(100);
ALTER TABLE projects ADD COLUMN build_server_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN log_retention_days INT;
ALTER TABLE projects ADD COLUMN server_cluster_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN primary_data_center VARCHAR(100);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_path VARCHAR(255);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN audit_score INT;
ALTER TABLE projects ADD COLUMN developer_leads_assigned INT;
ALTER TABLE projects ADD COLUMN quality_assurance_lead_id INT;
ALTER TABLE projects ADD COLUMN ux_designer_id INT;
ALTER TABLE projects ADD COLUMN product_owner_id INT;
ALTER TABLE projects ADD COLUMN business_analyst_id INT;
ALTER TABLE projects ADD COLUMN stakeholder_feedback_score INT;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE projects ADD COLUMN prototype_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN staging_server_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN production_server_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN git_branch_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN continuous_integration_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN backup_frequency_hours INT;
ALTER TABLE projects ADD COLUMN data_privacy_classification VARCHAR(50);