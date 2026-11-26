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
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INT
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role VARCHAR(50),
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_description TEXT,
    priority INT,
    assigned_to INT,
    due_date DATE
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

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (3, 'Human Resources', 'Building C', 150000.00);

INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 95000.00, 'ENG');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 82000.00, 'MKT');
INSERT INTO employees (employee_id, first_name, last_name, email, hire_date, salary, department_code) VALUES (103, 'Charlie', 'Brown', 'charlie@company.com', '2019-11-01', 75000.00, 'HR');

INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (5001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'IN_PROGRESS', 101);
INSERT INTO projects (project_id, project_name, start_date, end_date, status, manager_id) VALUES (5002, 'Q4 Campaign', '2023-09-01', '2023-11-30', 'PLANNED', 102);

INSERT INTO project_members (member_id, project_id, employee_id, role, assignment_date) VALUES (1, 5001, 101, 'Lead Architect', '2023-01-05');
INSERT INTO project_members (member_id, project_id, employee_id, role, assignment_date) VALUES (2, 5001, 103, 'HR Coordinator', '2023-01-10');

INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date) VALUES (1001, 5001, 'Setup Database Servers', 1, 101, '2023-02-01');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date) VALUES (1002, 5001, 'Configure Networking', 2, 101, '2023-02-15');
INSERT INTO project_tasks (task_id, project_id, task_description, priority, assigned_to, due_date) VALUES (1003, 5002, 'Create Social Media Assets', 1, 102, '2023-09-15');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE employees ADD COLUMN social_security_number VARCHAR(11);
ALTER TABLE departments ADD COLUMN department_head_id INT;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(20);
ALTER TABLE departments ADD COLUMN email_alias VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_clearance INT;
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE projects ADD COLUMN technical_stack TEXT;
ALTER TABLE project_tasks ADD COLUMN dependencies_task_id INT;
ALTER TABLE employees ADD COLUMN professional_certification TEXT;
ALTER TABLE employees ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_office BOOLEAN;
ALTER TABLE projects ADD COLUMN delivery_phase VARCHAR(50);
ALTER TABLE project_members ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN probation_end_date DATE;
ALTER TABLE departments ADD COLUMN total_staff_count INT;
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN internal_note TEXT;
ALTER TABLE employees ADD COLUMN bank_account_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN work_shift VARCHAR(10);
ALTER TABLE departments ADD COLUMN audit_trail_required BOOLEAN;
ALTER TABLE projects ADD COLUMN internal_ref_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN system_role_id INT;
ALTER TABLE employees ADD COLUMN performance_rating INT;
ALTER TABLE employees ADD COLUMN health_insurance_plan VARCHAR(50);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE projects ADD COLUMN project_sponsor VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN ticket_system_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN yearly_bonus_target NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN commute_distance_km INT;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE projects ADD COLUMN milestone_date_1 DATE;
ALTER TABLE project_tasks ADD COLUMN qc_check_required BOOLEAN;
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE employees ADD COLUMN termination_reason TEXT;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE projects ADD COLUMN milestone_date_2 DATE;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(100);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN support_phone_line VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN uniform_size VARCHAR(5);
ALTER TABLE departments ADD COLUMN emergency_exit_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN external_contractor_id INT;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE employees ADD COLUMN linkedin_url VARCHAR(255);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE departments ADD COLUMN security_level_required INT;
ALTER TABLE projects ADD COLUMN final_report_link VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE employees ADD COLUMN dietary_restriction VARCHAR(100);
ALTER TABLE employees ADD COLUMN favorite_color VARCHAR(20);
ALTER TABLE departments ADD COLUMN office_access_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE employees ADD COLUMN hobby VARCHAR(100);
ALTER TABLE employees ADD COLUMN mentorship_status BOOLEAN;
ALTER TABLE departments ADD COLUMN maintenance_schedule_id INT;
ALTER TABLE projects ADD COLUMN last_updated_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN archive_reason VARCHAR(255);
ALTER TABLE employees ADD COLUMN dietary_needs_documented BOOLEAN;
ALTER TABLE employees ADD COLUMN badge_access_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN heating_zone_id INT;
ALTER TABLE projects ADD COLUMN project_type_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN dietary_needs_confirmed BOOLEAN;
ALTER TABLE employees ADD COLUMN clearance_level INT;
ALTER TABLE departments ADD COLUMN climate_control_status BOOLEAN;
ALTER TABLE projects ADD COLUMN quality_assurance_team_id INT;
ALTER TABLE project_tasks ADD COLUMN rework_count INT;
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN travel_authorization_status BOOLEAN;
ALTER TABLE departments ADD COLUMN public_facing_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN cloud_infrastructure_provider VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automation_script_link VARCHAR(255);
ALTER TABLE employees ADD COLUMN medical_clearance_status BOOLEAN;
ALTER TABLE employees ADD COLUMN data_access_scope VARCHAR(50);
ALTER TABLE departments ADD COLUMN inventory_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resource_cost_estimate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN training_completion_date DATE;
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE departments ADD COLUMN waste_disposal_bin_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_scope_description TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_window_start TIMESTAMP;
ALTER TABLE employees ADD COLUMN biometric_id_hash VARCHAR(255);
ALTER TABLE employees ADD COLUMN system_access_expiry_date DATE;
ALTER TABLE departments ADD COLUMN cleaning_service_id VARCHAR(10);
ALTER TABLE projects ADD COLUMN stakeholder_feedback_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_window_end TIMESTAMP