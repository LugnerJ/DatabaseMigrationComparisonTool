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
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    employee_id INTEGER,
    role VARCHAR(50),
    joined_at TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER,
    task_description TEXT,
    priority INTEGER,
    due_date DATE,
    assigned_to INTEGER,
    is_completed BOOLEAN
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

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'HR', 'San Francisco', 200000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Finance', 'Chicago', 350000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (101, 'Alice', 'Smith', 'alice.smith@corp.com', '2020-01-15', 85000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (102, 'Bob', 'Jones', 'bob.jones@corp.com', '2021-03-10', 75000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (103, 'Charlie', 'Brown', 'charlie.brown@corp.com', '2019-07-22', 95000.00, 'HR');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (5002, 'Legacy Upgrade', '2023-06-01', '2024-06-01', 'PLANNING', 102);

INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date, assigned_to, is_completed) VALUES (9001, 5001, 'Setup AWS environment', 1, '2023-02-15', 101, FALSE);
INSERT INTO project_tasks (task_id, project_id, task_description, priority, due_date, assigned_to, is_completed) VALUES (9002, 5001, 'Migrate database', 1, '2023-03-30', 102, FALSE);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_members ADD COLUMN assigned_role_date DATE;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE employees ADD COLUMN linkedin_profile VARCHAR(500);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_trail_info TEXT;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN building_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category_id INTEGER;
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN gender VARCHAR(20);
ALTER TABLE projects ADD COLUMN objective_statement TEXT;
ALTER TABLE departments ADD COLUMN management_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN hobbies TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN regional_head_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN reminder_sent BOOLEAN;
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE employees ADD COLUMN years_experience INTEGER;
ALTER TABLE projects ADD COLUMN project_logo_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN security_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE employees ADD COLUMN skills TEXT;
ALTER TABLE employees ADD COLUMN education_level VARCHAR(100);
ALTER TABLE projects ADD COLUMN sponsor_department_id INTEGER;
ALTER TABLE departments ADD COLUMN last_audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN severity_rating INTEGER;
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(100);
ALTER TABLE employees ADD COLUMN visa_status VARCHAR(100);
ALTER TABLE projects ADD COLUMN compliance_requirement_check BOOLEAN;
ALTER TABLE departments ADD COLUMN budget_currency VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN workflow_stage VARCHAR(50);
ALTER TABLE employees ADD COLUMN certifications TEXT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_project_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN public_contact_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE employees ADD COLUMN volunteer_hours INTEGER;
ALTER TABLE employees ADD COLUMN dietary_restrictions TEXT;
ALTER TABLE projects ADD COLUMN sustainability_impact_score INTEGER;
ALTER TABLE departments ADD COLUMN energy_rating VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN blockers_flagged BOOLEAN;
ALTER TABLE employees ADD COLUMN membership_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN awards_received TEXT;
ALTER TABLE projects ADD COLUMN project_wiki_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN renovation_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN stakeholder_approval_required BOOLEAN;
ALTER TABLE employees ADD COLUMN shirt_size VARCHAR(5);
ALTER TABLE employees ADD COLUMN shoe_size VARCHAR(5);
ALTER TABLE projects ADD COLUMN final_report_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN parking_spaces_assigned INTEGER;
ALTER TABLE project_tasks ADD COLUMN meeting_id_reference INTEGER;
ALTER TABLE employees ADD COLUMN dietary_allergies TEXT;
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_type_classification VARCHAR(50);
ALTER TABLE departments ADD COLUMN facility_manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE employees ADD COLUMN mentor_assigned_id INTEGER;
ALTER TABLE employees ADD COLUMN office_key_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_mode_active BOOLEAN;
ALTER TABLE departments ADD COLUMN building_access_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE employees ADD COLUMN tax_file_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN pension_fund_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE departments ADD COLUMN cafeteria_access_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN automation_script_path VARCHAR(500);
ALTER TABLE employees ADD COLUMN emergency_contact_relationship VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE projects ADD COLUMN cloud_infrastructure_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN janitorial_provider_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN performance_metric_target VARCHAR(100);
ALTER TABLE employees ADD COLUMN personal_web_page VARCHAR(500);
ALTER TABLE employees ADD COLUMN employee_handbook_signed_date DATE;
ALTER TABLE projects ADD COLUMN total_budget_allocated NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN climate_control_settings TEXT;
ALTER TABLE project_tasks ADD COLUMN archival_status BOOLEAN;
ALTER TABLE employees ADD COLUMN last_performance_rating INTEGER;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE projects ADD COLUMN termination_reason_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN ventilation_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN task_template_id INTEGER;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN home_office_equipment_list TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE departments ADD COLUMN security_gate_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN peer_reviewer_id INTEGER;
ALTER TABLE employees ADD COLUMN social_media_handle VARCHAR(100);
ALTER TABLE employees ADD COLUMN primary_device_serial_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_classification_level INTEGER;
ALTER TABLE departments ADD COLUMN server_room_temperature_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN sprint_velocity_impact INTEGER;
ALTER TABLE employees ADD COLUMN locker_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN parking_permit_number VARCHAR(20)