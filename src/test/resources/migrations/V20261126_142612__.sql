DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS staff_member;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(10)
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    manager_id INT
);
CREATE TABLE employee_details (
    detail_id INT PRIMARY KEY,
    emp_ref INT,
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20),
    country VARCHAR(50),
    phone_number VARCHAR(20),
    emergency_contact_name VARCHAR(100)
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(150),
    start_date DATE,
    end_date DATE,
    total_budget NUMERIC(15, 2),
    status VARCHAR(20),
    priority_level INT
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_ref INT,
    task_name VARCHAR(200),
    description TEXT,
    assigned_to INT,
    due_date DATE,
    estimated_hours NUMERIC(10, 2)
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_ref INT,
    commenter_id INT,
    comment_text TEXT,
    created_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_ref INT,
    employee_ref INT,
    role_description VARCHAR(100),
    assigned_since DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER staff_member WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO staff_member;
GRANT SELECT, INSERT ON task_comments TO staff_member;
GRANT SELECT ON projects TO staff_member;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN internal_rank INT;
ALTER TABLE employees ADD COLUMN office_building_id INT;
ALTER TABLE employees ADD COLUMN workstation_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE employees ADD COLUMN manager_ref INT;
ALTER TABLE employees ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE employees ADD COLUMN parking_spot_number INT;
ALTER TABLE employees ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN regional_office_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN cost_center_id INT;
ALTER TABLE departments ADD COLUMN foundation_date DATE;
ALTER TABLE departments ADD COLUMN max_headcount INT;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE departments ADD COLUMN accounting_ledger_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_service_unit BOOLEAN;
ALTER TABLE departments ADD COLUMN primary_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_cycle_months INT;
ALTER TABLE departments ADD COLUMN risk_rating VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(50);
ALTER TABLE projects ADD COLUMN billing_method VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INT;
ALTER TABLE projects ADD COLUMN is_internal BOOLEAN;
ALTER TABLE projects ADD COLUMN technical_stack TEXT;
ALTER TABLE projects ADD COLUMN security_clearance_required VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE projects ADD COLUMN contingency_reserve NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN feedback_score NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN status_code INT;
ALTER TABLE project_tasks ADD COLUMN priority_value INT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by INT;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN time_spent_total NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN version_number INT;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage NUMERIC(5, 2);
ALTER TABLE project_assignments ADD COLUMN billable_hours_limit NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN approval_date DATE;
ALTER TABLE project_assignments ADD COLUMN performance_metric NUMERIC(4, 2);
ALTER TABLE project_assignments ADD COLUMN skill_tags TEXT;
ALTER TABLE project_assignments ADD COLUMN reporting_line_id INT;
ALTER TABLE project_assignments ADD COLUMN primary_location_id INT;
ALTER TABLE project_assignments ADD COLUMN shift_pattern_id INT;
ALTER TABLE project_assignments ADD COLUMN is_temporary BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN project_phase_id INT;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN;
ALTER TABLE task_comments ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INT;
ALTER TABLE task_comments ADD COLUMN notification_sent BOOLEAN;
ALTER TABLE task_comments ADD COLUMN mention_list TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_flag BOOLEAN;
ALTER TABLE task_comments ADD COLUMN security_level_id INT;
ALTER TABLE task_comments ADD COLUMN urgency_level INT;
ALTER TABLE employee_details ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN diet_restriction VARCHAR(100);
ALTER TABLE employee_details ADD COLUMN medical_contact_phone VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employee_details ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN passport_number VARCHAR(30);
ALTER TABLE employee_details ADD COLUMN driver_license_number VARCHAR(30);
ALTER TABLE employee_details ADD COLUMN marriage_status VARCHAR(20);
ALTER TABLE employee_details ADD COLUMN number_of_dependents INT;
ALTER TABLE employee_details ADD COLUMN primary_bank_account VARCHAR(50);