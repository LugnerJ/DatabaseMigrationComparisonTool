DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS companies;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS report_viewer;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    founded_date DATE,
    industry VARCHAR(100),
    tax_identifier VARCHAR(50),
    website VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    head_of_department VARCHAR(100)
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    date_of_birth DATE,
    hire_date DATE,
    job_title VARCHAR(100),
    salary_grade INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    project_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    start_date DATE,
    end_date DATE,
    estimated_budget NUMERIC(15, 2),
    priority_level INTEGER
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_assignment VARCHAR(100),
    joined_on DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_category VARCHAR(50),
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;

INSERT INTO companies (name, founded_date, industry, website) VALUES ('Global Tech Solutions', '2010-05-15', 'Software Development', 'https://gts.example.com');
INSERT INTO departments (company_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (1, 'Alice', 'Smith', 'alice.smith@example.com', 'Lead Engineer');
INSERT INTO projects (company_id, project_name, status, priority_level) VALUES (1, 'Cloud Migration', 'IN_PROGRESS', 1);
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (1, 1, 'Setup cloud environment', 40);

ALTER TABLE companies ADD COLUMN last_audit_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE companies ADD COLUMN compliance_rating INTEGER;
ALTER TABLE employees ADD COLUMN address_street VARCHAR(255);
ALTER TABLE employees ADD COLUMN address_city VARCHAR(100);
ALTER TABLE employees ADD COLUMN address_zip VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN configuration_snapshot TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;

INSERT INTO companies (name, founded_date, industry, website) VALUES ('Data Analytics Corp', '2015-08-20', 'Data Science', 'https://dac.example.com');
INSERT INTO departments (company_id, department_name, office_location, budget) VALUES (2, 'Research', 'Building B', 750000.00);
INSERT INTO employees (department_id, first_name, last_name, email, job_title) VALUES (2, 'Bob', 'Jones', 'bob.jones@example.com', 'Data Scientist');
INSERT INTO projects (company_id, project_name, status, priority_level) VALUES (2, 'Predictive Analytics', 'PLANNING', 2);
INSERT INTO project_tasks (project_id, assigned_to, task_description, estimated_hours) VALUES (2, 2, 'Design model architecture', 80);

ALTER TABLE companies ALTER COLUMN name SET NOT NULL;
ALTER TABLE employees ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_description SET NOT NULL;

INSERT INTO companies (name, founded_date, industry) VALUES ('Logistics Pros', '2018-01-10', 'Shipping');
INSERT INTO departments (company_id, department_name, budget) VALUES (3, 'Logistics', 300000.00);
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (3, 'Charlie', 'Brown', 'charlie.b@example.com');
INSERT INTO projects (company_id, project_name) VALUES (3, 'Fleet Optimization');

ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE employees ADD COLUMN personal_bio TEXT;
ALTER TABLE companies ADD COLUMN corporate_hq_address VARCHAR(500);
ALTER TABLE departments ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN external_reference_id VARCHAR(100);

INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (1, 1, 'Architect');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (2, 2, 'Lead Researcher');

ALTER TABLE companies ADD COLUMN region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);

INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (3, 'Update routing software', 120);

ALTER TABLE companies ADD COLUMN stock_symbol VARCHAR(10);
ALTER TABLE employees ADD COLUMN LinkedIn_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN confidential_data_flag BOOLEAN DEFAULT FALSE;

INSERT INTO employees (department_id, first_name, last_name, email) VALUES (1, 'Diana', 'Prince', 'diana.p@example.com');
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (1, 'Unit Testing', 20);

ALTER TABLE companies ADD COLUMN established_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;

INSERT INTO departments (company_id, department_name, budget) VALUES (1, 'Quality Assurance', 150000.00);
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (1, 'Evan', 'Wright', 'evan.w@example.com');

ALTER TABLE employees ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_window_start TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN sign_off_date DATE;

INSERT INTO projects (company_id, project_name) VALUES (2, 'Automation Phase 1');
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (4, 'Scripting', 50);

ALTER TABLE companies ADD COLUMN total_employees INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(100);

INSERT INTO employees (department_id, first_name, last_name, email) VALUES (2, 'Fiona', 'Gallagher', 'fiona.g@example.com');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (4, 3, 'Scripter');

ALTER TABLE project_tasks ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN governance_board_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE companies ADD COLUMN legal_registration_number VARCHAR(100);
ALTER TABLE employees ADD COLUMN department_transfer_date DATE;

INSERT INTO companies (name, industry) VALUES ('Finance Flow', 'Banking');
INSERT INTO departments (company_id, department_name) VALUES (4, 'Compliance');
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (4, 'George', 'Miller', 'george.m@example.com');
INSERT INTO projects (company_id, project_name) VALUES (4, 'Security Audit');

ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE project_tasks ADD COLUMN automated_execution_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE companies ADD COLUMN tax_bracket VARCHAR(10);

INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (5, 'Conduct scan', 60);

ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN tax_id_masked VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE companies ADD COLUMN parent_company_id INTEGER;

INSERT INTO employees (department_id, first_name, last_name, email) VALUES (4, 'Hannah', 'Abbot', 'hannah.a@example.com');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (5, 4, 'Auditor');

ALTER TABLE project_tasks ADD COLUMN technical_debt_points INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE companies ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);

INSERT INTO projects (company_id, project_name) VALUES (1, 'Legacy Refactor');
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (6, 'Code cleanup', 200);

ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(100);
ALTER TABLE projects ADD COLUMN total_tasks_count INTEGER;
ALTER TABLE companies ADD COLUMN is_publicly_traded BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

INSERT INTO employees (department_id, first_name, last_name, email) VALUES (1, 'Ian', 'Malcolm', 'ian.m@example.com');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (6, 5, 'Developer');

ALTER TABLE project_tasks ADD COLUMN qa_verified_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN stakeholder_group_name VARCHAR(100);
ALTER TABLE companies ADD COLUMN fiscal_year_end VARCHAR(5);
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);

INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (6, 'Documentation', 30);
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (2, 'Jack', 'Reacher', 'jack.r@example.com');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (6, 6, 'Reviewer');

ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE projects ADD COLUMN project_charter_file_path VARCHAR(500);
ALTER TABLE companies ADD COLUMN annual_revenue_estimate NUMERIC(20, 2);
ALTER TABLE departments ADD COLUMN internal_directory_visibility BOOLEAN DEFAULT TRUE;

INSERT INTO projects (company_id, project_name) VALUES (3, 'Shipping Optimization');
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (7, 'Algorithm Tuning', 90);

ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN project_color_code VARCHAR(7);
ALTER TABLE companies ADD COLUMN market_cap_usd NUMERIC(20, 2);
ALTER TABLE departments ADD COLUMN floor_plan_url VARCHAR(255);

INSERT INTO employees (department_id, first_name, last_name, email) VALUES (3, 'Kelly', 'Clarkson', 'kelly.c@example.com');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (7, 7, 'Analyst');

ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_level_rating VARCHAR(20);
ALTER TABLE companies ADD COLUMN headquarters_city VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_administrative BOOLEAN DEFAULT FALSE;

INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (7, 'Deployment', 20);
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (4, 'Leo', 'Messi', 'leo.m@example.com');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (7, 8, 'Deployment Lead');

ALTER TABLE project_tasks ADD COLUMN error_count INTEGER;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE companies ADD COLUMN ceo_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_virtual BOOLEAN DEFAULT FALSE;

INSERT INTO projects (company_id, project_name) VALUES (2, 'Neural Network R&D');
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (8, 'Data Cleaning', 150);

ALTER TABLE employees ADD COLUMN office_desk_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_owner_phone VARCHAR(20);
ALTER TABLE companies ADD COLUMN board_members_count INTEGER;
ALTER TABLE departments ADD COLUMN secondary_budget_code VARCHAR(20);

INSERT INTO employees (department_id, first_name, last_name, email) VALUES (2, 'Mia', 'Wallace', 'mia.w@example.com');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (8, 9, 'Data Scientist');

ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE companies ADD COLUMN industry_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active_flag BOOLEAN DEFAULT TRUE;

INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (8, 'Model Training', 300);
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (1, 'Nick', 'Fury', 'nick.f@example.com');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (8, 10, 'Manager');

ALTER TABLE employees ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE companies ADD COLUMN global_presence_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN site_id VARCHAR(10);

INSERT INTO projects (company_id, project_name) VALUES (1, 'System Monitoring');
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (9, 'Infrastructure Setup', 40);

ALTER TABLE project_tasks ADD COLUMN monitoring_alert_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN estimated_roi_percentage NUMERIC(5, 2);
ALTER TABLE companies ADD COLUMN incorporation_country VARCHAR(50);
ALTER TABLE departments ADD COLUMN support_email VARCHAR(255);

INSERT INTO employees (department_id, first_name, last_name, email) VALUES (1, 'Oscar', 'Isaac', 'oscar.i@example.com');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (9, 11, 'Ops Engineer');

ALTER TABLE employees ADD COLUMN internal_id_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN impact_analysis_report_url VARCHAR(255);
ALTER TABLE companies ADD COLUMN logo_blob_reference VARCHAR(255);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(255);

INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (9, 'Alert Configuration', 15);
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (3, 'Pam', 'Beesly', 'pam.b@example.com');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (9, 12, 'Documentation');

ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN budget_approval_code VARCHAR(50);
ALTER TABLE companies ADD COLUMN company_alias_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN is_shared_service BOOLEAN DEFAULT FALSE;

INSERT INTO projects (company_id, project_name) VALUES (4, 'Risk Audit');
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (10, 'Review files', 30);

ALTER TABLE employees ADD COLUMN workstation_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN status_update_frequency VARCHAR(50);
ALTER TABLE companies ADD COLUMN primary_currency VARCHAR(5);
ALTER TABLE departments ADD COLUMN department_vision_statement TEXT;

INSERT INTO employees (department_id, first_name, last_name, email) VALUES (4, 'Quinn', 'Fabray', 'quinn.f@example.com');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (10, 13, 'Analyst');

ALTER TABLE project_tasks ADD COLUMN task_complexity_rating INTEGER;
ALTER TABLE projects ADD COLUMN project_summary_text TEXT;
ALTER TABLE companies ADD COLUMN internal_system_identifier VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_outsourced BOOLEAN DEFAULT FALSE;

INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (10, 'Final Report', 50);
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (2, 'Riley', 'Reid', 'riley.r@example.com');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (10, 14, 'Writer');

ALTER TABLE employees ADD COLUMN bio_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN is_experimental BOOLEAN DEFAULT FALSE;
ALTER TABLE companies ADD COLUMN headquarters_zip_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;

INSERT INTO projects (company_id, project_name) VALUES (3, 'Logistics Expansion');
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (11, 'Warehouse Setup', 500);

ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE projects ADD COLUMN required_legal_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE companies ADD COLUMN incorporation_year INTEGER;
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(5);

INSERT INTO employees (department_id, first_name, last_name, email) VALUES (3, 'Sam', 'Wilson', 'sam.w@example.com');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (11, 15, 'Logistics Lead');

ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_external_link VARCHAR(255);
ALTER TABLE companies ADD COLUMN regulatory_body_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN head_of_department_internal_id VARCHAR(20);

INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (11, 'Inventory Migration', 100);
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (3, 'Tina', 'Fey', 'tina.f@example.com');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (11, 16, 'Coordinator');

ALTER TABLE project_tasks ADD COLUMN validation_status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN steering_committee_members_count INTEGER;
ALTER TABLE companies ADD COLUMN is_managed_entity BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN department_location_code VARCHAR(10);

INSERT INTO projects (company_id, project_name) VALUES (2, 'Machine Learning Ops');
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (12, 'Containerization', 60);

ALTER TABLE employees ADD COLUMN profile_picture_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type_name VARCHAR(50);
ALTER TABLE companies ADD COLUMN tax_filing_cycle_months INTEGER;
ALTER TABLE departments ADD COLUMN is_cross_functional BOOLEAN DEFAULT FALSE;

INSERT INTO employees (department_id, first_name, last_name, email) VALUES (2, 'Ulysses', 'Grant', 'ulysses.g@example.com');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (12, 17, 'MLE');

ALTER TABLE project_tasks ADD COLUMN hardware_resource_requirement VARCHAR(100);
ALTER TABLE projects ADD COLUMN final_approval_date DATE;
ALTER TABLE companies ADD COLUMN duns_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_description_summary TEXT;

INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (12, 'Orchestration Setup', 40);
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (2, 'Victor', 'Vance', 'victor.v@example.com');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (12, 18, 'DevOps');

ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE projects ADD COLUMN data_classification_level VARCHAR(20);
ALTER TABLE companies ADD COLUMN total_offices_count INTEGER;
ALTER TABLE departments ADD COLUMN department_email_alias VARCHAR(255);

INSERT INTO projects (company_id, project_name) VALUES (1, 'API Documentation');
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (13, 'Writing content', 100);

ALTER TABLE project_tasks ADD COLUMN is_public_facing BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archive_requested_by_user_id INTEGER;
ALTER TABLE companies ADD COLUMN foundation_charity_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN project_quota_count INTEGER;

INSERT INTO employees (department_id, first_name, last_name, email) VALUES (1, 'Wendy', 'Darling', 'wendy.d@example.com');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (13, 19, 'Writer');

ALTER TABLE employees ADD COLUMN professional_certification_list TEXT;
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(255);
ALTER TABLE companies ADD COLUMN risk_rating_score INTEGER;
ALTER TABLE departments ADD COLUMN is_international_flag BOOLEAN DEFAULT FALSE;

INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (13, 'Reviewing content', 20);
INSERT INTO employees (department_id, first_name, last_name, email) VALUES (1, 'Xavier', 'Renard', 'xavier.r@example.com');
INSERT INTO project_members (project_id, employee_id, role_assignment) VALUES (13, 20, 'Editor')