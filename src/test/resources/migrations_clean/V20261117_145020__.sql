DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER,
    internal_code VARCHAR(20)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT ON project_tasks TO junior_dev;

INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, department_name, office_location, budget) VALUES (2, 'HR', 'Building B', 100000.00);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (101, 'John', 'Doe', 'jdoe@corp.com', 1, 80000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, salary) VALUES (102, 'Jane', 'Smith', 'jsmith@corp.com', 1, 85000);
INSERT INTO projects (project_id, project_name, start_date, department_id, priority_level) VALUES (1, 'Cloud Migration', '2023-01-01', 1, 1);
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date) VALUES (1001, 1, 'Setup Environment', 101, '2023-02-01');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date) VALUES (1002, 1, 'Database Schema Design', 102, '2023-02-15');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date) VALUES (1003, 1, 'API Implementation', 101, '2023-03-01');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date) VALUES (1004, 1, 'UI Component Library', 102, '2023-03-15');
INSERT INTO project_tasks (task_id, project_id, task_description, assigned_to, due_date) VALUES (1005, 1, 'Integration Tests', 101, '2023-04-01');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_tags VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage NUMERIC(5,2);
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE departments ADD COLUMN department_email VARCHAR(100);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE employees ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN phase VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_phone_extension VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(255);
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN access_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start DATE;
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN performance_rating INTEGER;
ALTER TABLE projects ADD COLUMN primary_client VARCHAR(100);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_type VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN asset_value NUMERIC(15,2);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN board_approved BOOLEAN;
ALTER TABLE projects ADD COLUMN external_risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN peer_review_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN auto_close_after_verification BOOLEAN;
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(20);
ALTER TABLE departments ADD COLUMN inventory_count INTEGER;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employees ADD COLUMN has_parking_pass BOOLEAN;
ALTER TABLE projects ADD COLUMN archive_date DATE;
ALTER TABLE projects ADD COLUMN retention_policy_years INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN internal_accounting_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN waste_reduction_target_date DATE;
ALTER TABLE departments ADD COLUMN is_tax_exempt BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN last_promotion_date DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN encryption_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN archival_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN audit_trail_log_id INTEGER;
ALTER TABLE departments ADD COLUMN cloud_resource_quota INTEGER;
ALTER TABLE departments ADD COLUMN sustainability_score INTEGER;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_contact_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN partner_agreement_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN final_verification_timestamp TIMESTAMP;
ALTER TABLE departments ADD COLUMN primary_system_url VARCHAR(255);
ALTER TABLE departments ADD COLUMN backup_site_id INTEGER;
ALTER TABLE employees ADD COLUMN direct_report_count INTEGER;
ALTER TABLE employees ADD COLUMN desk_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_list_id INTEGER;
ALTER TABLE projects ADD COLUMN success_metric_description TEXT;
ALTER TABLE project_tasks ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_weighting INTEGER;
ALTER TABLE departments ADD COLUMN legal_entity_registration VARCHAR(50);
ALTER TABLE departments ADD COLUMN global_region_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN has_company_card BOOLEAN;
ALTER TABLE employees ADD COLUMN monthly_travel_allowance NUMERIC(10,2);
ALTER TABLE projects ADD COLUMN regulatory_compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN final_closure_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN original_due_date DATE;
ALTER TABLE project_tasks ADD COLUMN automated_deployment_enabled BOOLEAN;