DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER,
    headcount INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    phone_number VARCHAR(50),
    hire_date DATE,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    employment_status VARCHAR(50),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(50),
    date_of_birth DATE,
    social_security_number VARCHAR(20),
    bank_account_number VARCHAR(50),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_experience INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    budget_allocated NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(department_id),
    owner_employee_id INTEGER REFERENCES employees(employee_id),
    documentation_link VARCHAR(500),
    tags TEXT[],
    is_confidential BOOLEAN DEFAULT FALSE,
    version_number INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(100),
    assigned_date DATE,
    hours_allocated_per_week NUMERIC(5, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to_employee_id INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    due_date DATE,
    completion_percentage INTEGER DEFAULT 0,
    priority_level VARCHAR(20),
    complexity_score INTEGER,
    task_notes TEXT,
    created_by_user VARCHAR(100),
    is_recurring BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_laptop_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN emergency_address TEXT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_membership_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(20);

ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN total_man_hours_planned NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN technical_debt_level INTEGER;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN jira_ticket_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN stakeholders_email_list TEXT;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE projects ADD COLUMN approved_by_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN actual_hours_spent NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN blockers_identified TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN qa_engineer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN auto_test_suite_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN logs_storage_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN alert_threshold_value INTEGER;
ALTER TABLE project_tasks ADD COLUMN notify_on_completion BOOLEAN DEFAULT TRUE;

ALTER TABLE departments ADD COLUMN secondary_location VARCHAR(255);
ALTER TABLE departments ADD COLUMN region_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN internal_mail_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_cost_center BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN financial_fiscal_year_start DATE;
ALTER TABLE departments ADD COLUMN profit_center_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN global_business_unit VARCHAR(100);
ALTER TABLE departments ADD COLUMN site_manager_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN cafeteria_discount_tier INTEGER;

ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN building_entry_permissions TEXT;
ALTER TABLE project_members ADD COLUMN vacation_approval_rights BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN payroll_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hardware_provisioning_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN remote_vpn_access BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN software_license_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN mandatory_training_completed BOOLEAN;
ALTER TABLE project_members ADD COLUMN expiration_date_of_access DATE;