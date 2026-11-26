DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100),
    phone_number VARCHAR(20),
    address_line1 TEXT,
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country_code CHAR(2)
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INT,
    location_id INT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INT,
    department_id INT REFERENCES departments(department_id),
    status VARCHAR(50),
    description TEXT,
    allocated_hours INT,
    is_internal BOOLEAN
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    joined_date DATE
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INT REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    completion_percentage INT,
    notes TEXT,
    is_milestone BOOLEAN,
    created_by INT
);
INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2020-01-01', 85000.00, TRUE, 'Engineer', '555-0101', '123 Pine St', 'New York', '10001', 'US');
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@example.com', '2021-02-15', 75000.00, TRUE, 'Designer', '555-0102', '456 Oak Ave', 'Los Angeles', '90001', 'US');
INSERT INTO departments VALUES (10, 'Development', 1, 100, 500000.00, CURRENT_TIMESTAMP, NULL);
INSERT INTO projects VALUES (100, 'Cloud Migration', '2023-01-01', '2023-12-31', 1, 10, 'Active', 'Moving all servers to cloud', 2000, FALSE);
GRANT SELECT, INSERT, UPDATE ON employees TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN desk_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN payroll_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_days INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE employees RENAME COLUMN job_title TO role_assignment;
ALTER TABLE departments RENAME COLUMN dept_name TO department_label;
ALTER TABLE projects RENAME COLUMN status TO workflow_state;
ALTER TABLE project_tasks RENAME COLUMN notes TO task_description;
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN completion_percentage SET DEFAULT 0;
ALTER TABLE project_members ADD COLUMN assigned_hours INT;
ALTER TABLE project_members ADD COLUMN reporting_manager_id INT;
ALTER TABLE project_members ADD COLUMN skill_level INT;
ALTER TABLE project_members ADD COLUMN is_primary_project BOOLEAN;
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN performance_score INT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_count_limit INT;
ALTER TABLE departments ADD COLUMN primary_region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_hours INT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN base_compensation_override NUMERIC(12,2);
ALTER TABLE projects ADD COLUMN external_reference_code VARCHAR(100);
ALTER TABLE projects ADD COLUMN privacy_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN;
ALTER TABLE employees ADD COLUMN retirement_eligibility_date DATE;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN quality_control_check BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE project_members ADD COLUMN access_level_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN archived_date DATE;
ALTER TABLE departments ADD COLUMN sector_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE projects ADD COLUMN steering_committee_approval BOOLEAN;
ALTER TABLE departments ADD COLUMN fiscal_year_end_month INT;
ALTER TABLE employees ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_modified_by INT;
ALTER TABLE project_tasks ADD COLUMN ticket_system_link VARCHAR(255);
ALTER TABLE project_members ADD COLUMN weekly_capacity_limit INT;
ALTER TABLE projects ADD COLUMN procurement_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_branch_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN issue_severity VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN root_cause_analysis TEXT;
ALTER TABLE project_members ADD COLUMN vacation_approval_id INT;
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE departments ADD COLUMN compliance_officer_id INT;
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN test_coverage_percentage INT;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_members ADD COLUMN team_lead_id INT;
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN automation_script_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN sub_team_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN strategic_importance_score INT;
ALTER TABLE departments ADD COLUMN operational_zone VARCHAR(20);
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE project_tasks ADD COLUMN peer_review_score INT;
ALTER TABLE project_members ADD COLUMN entry_exit_date_track BOOLEAN;
ALTER TABLE projects ADD COLUMN stakeholder_contact_list TEXT;
ALTER TABLE departments ADD COLUMN reporting_line_id INT;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN escalation_threshold_hours INT;
ALTER TABLE project_tasks ADD COLUMN failure_count INT;
ALTER TABLE project_members ADD COLUMN mentor_employee_id INT;
ALTER TABLE projects ADD COLUMN stakeholder_count INT;
ALTER TABLE departments ADD COLUMN facility_manager_id INT;
ALTER TABLE employees ADD COLUMN tax_identification_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN rework_count INT;
ALTER TABLE project_members ADD COLUMN work_from_home_percentage INT;
ALTER TABLE projects ADD COLUMN environmental_impact_score INT;
ALTER TABLE departments ADD COLUMN service_level_agreement_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN secondary_phone_number VARCHAR(20)