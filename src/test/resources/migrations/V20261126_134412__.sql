DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary NUMERIC(12, 2) DEFAULT 0,
    active BOOLEAN DEFAULT TRUE,
    internal_code INTEGER
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(150) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    location_code VARCHAR(50),
    budget_limit NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    priority_level INTEGER,
    status_tag VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(200),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER DEFAULT 0,
    deadline DATE,
    is_milestone BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Alice', 'Smith', 'alice.smith@company.com', 85000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Bob', 'Jones', 'bob.jones@company.com', 92000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Charlie', 'Brown', 'charlie.brown@company.com', 78000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Diana', 'Prince', 'diana.prince@company.com', 95000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Edward', 'Norton', 'edward.norton@company.com', 82000);
INSERT INTO employees (first_name, last_name, email, salary) VALUES ('Fiona', 'Gallagher', 'fiona.gallagher@company.com', 76000);

INSERT INTO departments (department_name, manager_id, location_code, budget_limit) VALUES ('Engineering', 1, 'NYC-01', 500000);
INSERT INTO departments (department_name, manager_id, location_code, budget_limit) VALUES ('Marketing', 2, 'LA-02', 300000);
INSERT INTO departments (department_name, manager_id, location_code, budget_limit) VALUES ('Sales', 3, 'CHI-03', 250000);

INSERT INTO projects (project_name, start_date, end_date, department_id, priority_level, status_tag) VALUES ('Cloud Migration', '2023-01-01', '2023-12-31', 1, 1, 'Active');
INSERT INTO projects (project_name, start_date, end_date, department_id, priority_level, status_tag) VALUES ('Brand Refresh', '2023-06-01', '2023-09-01', 2, 2, 'Pending');
INSERT INTO projects (project_name, start_date, end_date, department_id, priority_level, status_tag) VALUES ('Client Outreach', '2023-02-15', '2024-02-15', 3, 3, 'Active');

INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, completion_percentage, deadline, is_milestone) VALUES (1, 'Architecture Design', 100, 95, 100, '2023-03-01', TRUE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, completion_percentage, deadline, is_milestone) VALUES (1, 'Database Schema', 200, 180, 90, '2023-05-01', FALSE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, completion_percentage, deadline, is_milestone) VALUES (2, 'Logo Design', 50, 45, 100, '2023-07-01', TRUE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, completion_percentage, deadline, is_milestone) VALUES (3, 'Lead Generation', 300, 150, 50, '2023-12-01', FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(10);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_members ADD COLUMN hours_logged NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN department_group VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN active_status_code INTEGER;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN contact_extension VARCHAR(10);
ALTER TABLE employees ADD COLUMN bank_account_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE employees ADD COLUMN last_login_time TIMESTAMP;
ALTER TABLE projects ADD COLUMN archivation_status BOOLEAN;
ALTER TABLE departments ADD COLUMN is_remote_capable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE employees ADD COLUMN tax_id_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE departments ADD COLUMN business_unit_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN total_phases INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE departments ADD COLUMN support_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN salary_grade VARCHAR(5);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN bug_count INTEGER;
ALTER TABLE employees ADD COLUMN work_from_home_percentage INTEGER;
ALTER TABLE departments ADD COLUMN manager_report_to_id INTEGER;
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE departments ADD COLUMN audit_trail_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_template_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN contract_expiry_date DATE;
ALTER TABLE projects ADD COLUMN owner_division VARCHAR(100);
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_factor NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN language_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN reporting_cycle VARCHAR(20);
ALTER TABLE departments ADD COLUMN project_lead_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN dietary_restriction VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_clearance_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE departments ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN test_suite_name VARCHAR(255);
ALTER TABLE employees ADD COLUMN skill_set_tags TEXT;
ALTER TABLE projects ADD COLUMN revenue_projection NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN department_size_category VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN total_vacation_days INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE departments ADD COLUMN fiscal_year_end_month INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_deadline DATE;
ALTER TABLE employees ADD COLUMN tenure_in_years INTEGER;
ALTER TABLE projects ADD COLUMN project_type_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN room_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN access_permissions_list TEXT;
ALTER TABLE departments ADD COLUMN asset_tag_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN blockers_list TEXT;
ALTER TABLE employees ADD COLUMN secondary_emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE departments ADD COLUMN training_required_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN resource_allocation_notes TEXT;
ALTER TABLE employees ADD COLUMN work_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN data_privacy_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN service_level_agreement_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_modified_by VARCHAR(100);
ALTER TABLE employees ADD COLUMN disability_status_code INTEGER;
ALTER TABLE projects ADD COLUMN archival_date DATE;
ALTER TABLE departments ADD COLUMN primary_system_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN progress_log_text TEXT;
ALTER TABLE employees ADD COLUMN internal_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN success_metrics_text TEXT;
ALTER TABLE departments ADD COLUMN performance_review_date DATE;
ALTER TABLE project_tasks ADD COLUMN task_owner_id INTEGER;
ALTER TABLE employees ADD COLUMN onboarding_completed_date DATE;
ALTER TABLE projects ADD COLUMN project_visibility_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN management_style_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sprint_label VARCHAR(50);