DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    head_of_department VARCHAR(255),
    office_phone VARCHAR(50),
    email_contact VARCHAR(255)
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(department_id),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    birth_date DATE,
    address TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    total_budget INTEGER,
    actual_cost INTEGER,
    progress_percentage INTEGER,
    client_name VARCHAR(255),
    internal_code VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    details TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_level INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    department_id INTEGER REFERENCES departments(department_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON project_members TO data_analyst_user;
GRANT SELECT ON tasks TO data_analyst_user;
GRANT SELECT ON task_comments TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN kpi_target INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN secondary_phone VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tag_category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE departments ADD COLUMN regional_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN priority_override BOOLEAN;
ALTER TABLE project_members ADD COLUMN authorization_token VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN archivation_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN work_station_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN completion_verification_user_id INTEGER;
ALTER TABLE employees ADD COLUMN license_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN maintenance_window_start TIMESTAMP;
ALTER TABLE projects ADD COLUMN maintenance_window_end TIMESTAMP;
ALTER TABLE departments ADD COLUMN manager_office_room VARCHAR(20);
ALTER TABLE tasks ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN impact_score NUMERIC(5,2);
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(5);
ALTER TABLE tasks ADD COLUMN latency_seconds INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restriction VARCHAR(255);
ALTER TABLE projects ADD COLUMN sustainability_index NUMERIC(4,2);
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN language_skill_primary VARCHAR(50);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE departments ADD COLUMN internal_mail_stop VARCHAR(50);
ALTER TABLE tasks ADD COLUMN automation_script_path TEXT;
ALTER TABLE employees ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(255);
ALTER TABLE departments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE tasks ADD COLUMN diagnostic_log TEXT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE projects ADD COLUMN lifecycle_phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN dependency_graph_node_id INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_trail_log TEXT;
ALTER TABLE departments ADD COLUMN primary_asset_tag VARCHAR(100);
ALTER TABLE tasks ADD COLUMN auto_close_after_days INTEGER;
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_currency_code VARCHAR(3);
ALTER TABLE departments ADD COLUMN fire_safety_zone VARCHAR(10);
ALTER TABLE tasks ADD COLUMN effort_variance_percentage NUMERIC(5,2);
ALTER TABLE employees ADD COLUMN remote_work_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN access_control_policy TEXT;
ALTER TABLE departments ADD COLUMN parking_permit_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN notification_preference VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN environment_production_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN ventilation_system_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN error_handling_protocol TEXT;
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(100);
ALTER TABLE projects ADD COLUMN testing_phase_duration_days INTEGER;
ALTER TABLE departments ADD COLUMN printer_access_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN workflow_id INTEGER;
ALTER TABLE employees ADD COLUMN retirement_eligibility_date DATE;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN security_clearance_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resource_allocation_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_residency_country VARCHAR(100);
ALTER TABLE projects ADD COLUMN regulatory_body_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN visitor_access_policy TEXT;
ALTER TABLE tasks ADD COLUMN performance_metric_id INTEGER;
ALTER TABLE employees ADD COLUMN union_membership_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN launch_checklist_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN network_subnet_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN incident_report_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN bank_account_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN support_email_alias VARCHAR(255);
ALTER TABLE departments ADD COLUMN cleaning_service_vendor VARCHAR(255);
ALTER TABLE tasks ADD COLUMN priority_adjustment_factor NUMERIC(3,2);
ALTER TABLE employees ADD COLUMN disability_status_disclosure BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN uptime_requirement_percentage NUMERIC(5,2);
ALTER TABLE departments ADD COLUMN inventory_management_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN session_timeout_limit_minutes INTEGER;
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(10);
ALTER TABLE projects ADD COLUMN failure_tolerance_threshold NUMERIC(4,2);
ALTER TABLE departments ADD COLUMN building_access_code VARCHAR(50)