DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS company_branches;
DROP TABLE IF EXISTS office_locations;
DROP TABLE IF EXISTS security_clearance_levels;
DROP USER IF EXISTS data_analyst_user;
DROP USER IF EXISTS system_admin_user;

CREATE TABLE office_locations (
    location_id INTEGER PRIMARY KEY,
    street_address VARCHAR(255),
    city VARCHAR(100),
    state VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(100),
    region_code VARCHAR(10),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_branches (
    branch_id INTEGER PRIMARY KEY,
    location_id INTEGER,
    branch_name VARCHAR(200),
    branch_manager_name VARCHAR(200),
    capacity_limit INTEGER,
    operating_hours_start TIME,
    operating_hours_end TIME,
    CONSTRAINT fk_branch_location FOREIGN KEY (location_id) REFERENCES office_locations (location_id)
);

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    branch_id INTEGER,
    department_name VARCHAR(150),
    budget_code VARCHAR(50),
    cost_center_id INTEGER,
    is_remote_friendly BOOLEAN,
    headcount_target INTEGER,
    CONSTRAINT fk_dept_branch FOREIGN KEY (branch_id) REFERENCES company_branches (branch_id)
);

CREATE TABLE security_clearance_levels (
    clearance_id INTEGER PRIMARY KEY,
    clearance_name VARCHAR(50),
    access_priority_index INTEGER,
    requires_biometric_scan BOOLEAN,
    expiry_months_duration INTEGER
);

CREATE TABLE employee_profiles (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER,
    clearance_id INTEGER,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email_address VARCHAR(255),
    hire_date DATE,
    salary_grade_level INTEGER,
    job_title VARCHAR(150),
    performance_rating_score INTEGER,
    CONSTRAINT fk_emp_dept FOREIGN KEY (department_id) REFERENCES departments (department_id),
    CONSTRAINT fk_emp_clearance FOREIGN KEY (clearance_id) REFERENCES security_clearance_levels (clearance_id)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    department_id INTEGER,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    project_budget_limit NUMERIC(15, 2),
    is_government_funded BOOLEAN,
    project_priority_rank INTEGER,
    CONSTRAINT fk_proj_dept FOREIGN KEY (department_id) REFERENCES departments (department_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_name VARCHAR(255),
    task_description TEXT,
    deadline_date TIMESTAMP,
    is_completed BOOLEAN,
    complexity_level INTEGER,
    estimated_hours_required INTEGER,
    CONSTRAINT fk_task_project FOREIGN KEY (project_id) REFERENCES projects (project_id)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    employee_id INTEGER,
    task_id INTEGER,
    assignment_date TIMESTAMP,
    role_within_project VARCHAR(100),
    hourly_contribution_rate INTEGER,
    CONSTRAINT fk_assign_emp FOREIGN KEY (employee_id) REFERENCES employee_profiles (employee_id),
    CONSTRAINT fk_assign_task FOREIGN KEY (task_id) REFERENCES project_tasks (task_id)
);

CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON office_locations TO data_analyst_user;
GRANT SELECT ON company_branches TO data_analyst_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employee_profiles TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_tasks TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO system_admin_user;

ALTER TABLE employee_profiles ADD COLUMN internal_rank_number INTEGER;
ALTER TABLE employee_profiles ADD COLUMN active_project_count INTEGER;
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_name VARCHAR(200);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN workstation_id VARCHAR(50);
ALTER TABLE employee_profiles ADD COLUMN parking_spot_number VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN dietary_restriction_code VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employee_profiles ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE employee_profiles ADD COLUMN password_reset_required BOOLEAN;

ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN quality_assurance_protocol VARCHAR(255);
ALTER TABLE projects ADD COLUMN software_stack_identifier VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN repository_namespace VARCHAR(255);
ALTER TABLE projects ADD COLUMN cloud_infrastructure_provider VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_environment_tag VARCHAR(50);
ALTER TABLE projects ADD COLUMN monitoring_alert_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential_classified BOOLEAN;

ALTER TABLE project_tasks ADD COLUMN priority_weighting_value INTEGER;
ALTER TABLE project_tasks ADD COLUMN issue_tracking_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN dependent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_status_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN verification_engineer_name VARCHAR(150);
ALTER TABLE project_tasks ADD COLUMN error_log_path_reference VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_deployment_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN rollback_procedure_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN security_audit_date DATE;