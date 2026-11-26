DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    established_date DATE,
    internal_code VARCHAR(20)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INTEGER,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating SMALLINT,
    job_title VARCHAR(50),
    years_of_service INTEGER,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level SMALLINT,
    is_internal BOOLEAN DEFAULT FALSE,
    project_manager_id INTEGER REFERENCES employees(emp_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status_code VARCHAR(10),
    documentation_url VARCHAR(255),
    tags VARCHAR(255)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(emp_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    review_status VARCHAR(20),
    creation_timestamp TIMESTAMP,
    last_updated_timestamp TIMESTAMP,
    estimated_cost INTEGER,
    category VARCHAR(50),
    task_priority VARCHAR(20)
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    notes TEXT,
    reported_hours INTEGER,
    performance_score INTEGER,
    approval_status VARCHAR(20),
    audit_trail_id INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON tasks TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN office_building_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN current_project_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN citizenship_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN retirement_plan_contribution INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(15);
ALTER TABLE employees ADD COLUMN secondary_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN tax_id VARCHAR(30);
ALTER TABLE employees ADD COLUMN last_login_timestamp TIMESTAMP;
ALTER TABLE employees ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN profile_picture_path VARCHAR(255);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN git_username VARCHAR(50);
ALTER TABLE employees ADD COLUMN security_clearance_level INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN certification_list TEXT;
ALTER TABLE employees ADD COLUMN educational_background TEXT;
ALTER TABLE employees ADD COLUMN internship_start_date DATE;
ALTER TABLE employees ADD COLUMN rotation_group VARCHAR(20);
ALTER TABLE employees ADD COLUMN employee_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN notice_period_days INTEGER;
ALTER TABLE employees ADD COLUMN equipment_assigned_list TEXT;
ALTER TABLE employees ADD COLUMN vehicle_access_permit BOOLEAN;
ALTER TABLE employees ADD COLUMN desk_location_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_contact_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_value INTEGER;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(100);
ALTER TABLE projects ADD COLUMN architectural_style VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN jira_board_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN slack_channel_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE projects ADD COLUMN estimated_roi_percentage INTEGER;
ALTER TABLE projects ADD COLUMN success_metrics TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE projects ADD COLUMN technology_stack TEXT;
ALTER TABLE projects ADD COLUMN external_vendor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN software_license_requirement BOOLEAN;
ALTER TABLE projects ADD COLUMN regulatory_compliance_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE tasks ADD COLUMN actual_effort_days INTEGER;
ALTER TABLE tasks ADD COLUMN quality_assurance_passed BOOLEAN;
ALTER TABLE tasks ADD COLUMN tester_id INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_scheduled_date DATE;
ALTER TABLE tasks ADD COLUMN is_automated BOOLEAN;
ALTER TABLE tasks ADD COLUMN dependency_graph_node_id INTEGER;
ALTER TABLE tasks ADD COLUMN incident_report_id INTEGER;
ALTER TABLE tasks ADD COLUMN associated_feature_request_id INTEGER;
ALTER TABLE tasks ADD COLUMN story_points INTEGER;
ALTER TABLE tasks ADD COLUMN epic_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN iteration_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_number INTEGER;
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE tasks ADD COLUMN test_coverage_percentage INTEGER;
ALTER TABLE tasks ADD COLUMN technical_debt_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN refactoring_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN final_deployment_tag VARCHAR(50)