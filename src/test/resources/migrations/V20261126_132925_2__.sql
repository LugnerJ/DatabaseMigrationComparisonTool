DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2)
);

CREATE TABLE projects (
    proj_id INTEGER PRIMARY KEY,
    dept_id INTEGER,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    proj_id INTEGER,
    emp_id INTEGER,
    role VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    proj_id INTEGER,
    title VARCHAR(255),
    priority INTEGER,
    deadline TIMESTAMP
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
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Sales', 'London', 2000000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (3, 'Marketing', 'Berlin', 1500000.00);

INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (101, 1, 'Alice', 'Smith', 'alice@company.com', '2020-01-10', 95000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (102, 1, 'Bob', 'Johnson', 'bob@company.com', '2021-03-15', 88000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (103, 2, 'Charlie', 'Brown', 'charlie@company.com', '2019-07-22', 75000.00);
INSERT INTO employees (emp_id, dept_id, first_name, last_name, email, hire_date, salary) VALUES (104, 3, 'Diana', 'Prince', 'diana@company.com', '2022-05-11', 82000.00);

INSERT INTO projects (proj_id, dept_id, name, start_date, end_date, status) VALUES (501, 1, 'Cloud Migration', '2023-01-01', '2023-12-31', 'Active');
INSERT INTO projects (proj_id, dept_id, name, start_date, end_date, status) VALUES (502, 2, 'New Market Expansion', '2023-02-01', '2024-02-01', 'Planned');
INSERT INTO projects (proj_id, dept_id, name, start_date, end_date, status) VALUES (503, 3, 'Global Branding', '2023-03-01', '2023-09-01', 'Active');

INSERT INTO project_members (member_id, proj_id, emp_id, role) VALUES (1001, 501, 101, 'Lead Architect');
INSERT INTO project_members (member_id, proj_id, emp_id, role) VALUES (1002, 501, 102, 'Developer');
INSERT INTO project_members (member_id, proj_id, emp_id, role) VALUES (1003, 502, 103, 'Manager');

INSERT INTO project_tasks (task_id, proj_id, title, priority, deadline) VALUES (9001, 501, 'Setup Kubernetes Cluster', 1, '2023-06-01 17:00:00');
INSERT INTO project_tasks (task_id, proj_id, title, priority, deadline) VALUES (9002, 501, 'Refactor Database Schema', 2, '2023-07-15 17:00:00');
INSERT INTO project_tasks (task_id, proj_id, title, priority, deadline) VALUES (9003, 503, 'Social Media Campaign Launch', 1, '2023-08-20 12:00:00');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ALTER COLUMN middle_name SET DEFAULT 'N/A';
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE employees RENAME TO staff_members;
ALTER TABLE staff_members ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE staff_members ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE staff_members ADD COLUMN address VARCHAR(500);
ALTER TABLE departments ADD COLUMN established_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN completed_status BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(1000);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE staff_members ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE departments ADD COLUMN department_head VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(200);
ALTER TABLE staff_members ADD COLUMN job_title VARCHAR(200);
ALTER TABLE departments ADD COLUMN office_building VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE projects ADD COLUMN stakeholders TEXT;
ALTER TABLE staff_members ADD COLUMN bank_account_number VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE projects ADD COLUMN external_id VARCHAR(50);
ALTER TABLE staff_members ADD COLUMN salary_grade INTEGER;
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN recurring_pattern VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE staff_members ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE staff_members ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN operating_hours VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN subtask_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN legacy_system_ref VARCHAR(100);
ALTER TABLE staff_members ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN local_timezone VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(500);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE staff_members ADD COLUMN certification_level VARCHAR(100);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archivation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE staff_members ADD COLUMN primary_skill VARCHAR(100);
ALTER TABLE departments ADD COLUMN main_contact_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN related_jira_ticket VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_date DATE;
ALTER TABLE staff_members ADD COLUMN secondary_skill VARCHAR(100);
ALTER TABLE departments ADD COLUMN access_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE projects ADD COLUMN primary_tech_stack TEXT;
ALTER TABLE staff_members ADD COLUMN previous_employer VARCHAR(200);
ALTER TABLE departments ADD COLUMN mailing_address VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependency_notes TEXT;
ALTER TABLE projects ADD COLUMN client_representative VARCHAR(200);
ALTER TABLE staff_members ADD COLUMN years_of_experience INTEGER;
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE staff_members ADD COLUMN university_degree VARCHAR(200);
ALTER TABLE departments ADD COLUMN printer_ip_address VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE staff_members ADD COLUMN favorite_color VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE projects ADD COLUMN creation_source VARCHAR(100);
ALTER TABLE staff_members ADD COLUMN native_language VARCHAR(100);
ALTER TABLE departments ADD COLUMN vendor_contact VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN license_key VARCHAR(200);
ALTER TABLE staff_members ADD COLUMN office_cubicle_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN wifi_ssid VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN severity_rating INTEGER;
ALTER TABLE projects ADD COLUMN encryption_protocol VARCHAR(50);
ALTER TABLE staff_members ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN climate_control_setting VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN source_branch_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE staff_members ADD COLUMN direct_report_id INTEGER;
ALTER TABLE departments ADD COLUMN asset_tag_prefix VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN regulatory_compliance_cert VARCHAR(100);
ALTER TABLE staff_members ADD COLUMN disciplinary_record_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN cleaning_service_days VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN incident_report_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_trail_required BOOLEAN DEFAULT TRUE;
ALTER TABLE staff_members ADD COLUMN disability_status BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN key_card_access_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage INTEGER;
ALTER TABLE projects ADD COLUMN vendor_support_plan VARCHAR(100);
ALTER TABLE staff_members ADD COLUMN preferred_pronouns VARCHAR(50)