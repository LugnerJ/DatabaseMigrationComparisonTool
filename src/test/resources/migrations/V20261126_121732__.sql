DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    hire_date DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(50),
    department_code VARCHAR(10),
    office_location VARCHAR(50),
    emergency_contact VARCHAR(100),
    blood_type VARCHAR(5),
    home_phone VARCHAR(20),
    mobile_phone VARCHAR(20),
    bank_account_number VARCHAR(30)
);
CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(100),
    budget INT,
    manager_id INT,
    floor_number INT,
    extension_number INT,
    region_code VARCHAR(5),
    cost_center_id INT,
    is_operational BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(100),
    start_date DATE,
    end_date DATE,
    priority_level INT,
    is_billable BOOLEAN,
    client_name VARCHAR(100),
    contract_value INT,
    project_status VARCHAR(20),
    lead_designer_id INT,
    sponsor_id INT,
    internal_ref_number VARCHAR(20),
    nda_signed BOOLEAN,
    risk_assessment_score INT,
    total_hours_estimated INT
);
CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT,
    employee_id INT,
    role_name VARCHAR(50),
    join_date DATE,
    allocation_percentage INT,
    is_lead BOOLEAN,
    security_clearance_level INT,
    reporting_to_id INT,
    remote_access_granted BOOLEAN,
    workspace_id INT,
    device_id INT,
    training_required BOOLEAN,
    last_login_date TIMESTAMP,
    notes VARCHAR(255)
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT,
    task_name VARCHAR(100),
    description VARCHAR(500),
    assigned_to_id INT,
    status_code VARCHAR(10),
    due_date DATE,
    severity_level INT,
    estimated_hours INT,
    actual_hours INT,
    is_overdue BOOLEAN,
    dependency_task_id INT,
    created_by_user_id INT,
    is_milestone BOOLEAN,
    tags VARCHAR(100)
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT,
    author_id INT,
    comment_text VARCHAR(1000),
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN,
    attachment_filename VARCHAR(255),
    priority_flag BOOLEAN,
    reviewed_by_id INT,
    edited_flag BOOLEAN,
    thread_id INT,
    response_code INT,
    archived_status BOOLEAN,
    reaction_count INT,
    source_ip_address VARCHAR(45)
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT,
    resource_id INT,
    start_date DATE,
    end_date DATE,
    cost_center VARCHAR(20),
    billing_rate INT,
    is_active BOOLEAN,
    assignment_type VARCHAR(20),
    approved_by INT,
    approval_date TIMESTAMP,
    project_phase VARCHAR(20),
    resource_type VARCHAR(20),
    capacity_units INT,
    comments VARCHAR(255)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, INSERT ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN suffix VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN description VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_manager_id INT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN read_by_manager BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN emergency_contact_number VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN invoice_reference VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_rh_factor VARCHAR(5);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN secondary_floor INT;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN delivery_status VARCHAR(20);
ALTER TABLE project_members ADD COLUMN vacation_days_left INT;
ALTER TABLE project_assignments ADD COLUMN override_flag BOOLEAN;
ALTER TABLE employees ADD COLUMN residence_city VARCHAR(100);
ALTER TABLE employees ADD COLUMN residence_zip VARCHAR(20);
ALTER TABLE departments ADD COLUMN department_head_email VARCHAR(100);
ALTER TABLE projects ADD COLUMN sustainability_rating INT;
ALTER TABLE project_tasks ADD COLUMN reminder_date DATE;
ALTER TABLE task_comments ADD COLUMN importance_score INT;
ALTER TABLE project_members ADD COLUMN skill_set_id INT;
ALTER TABLE project_assignments ADD COLUMN contract_id INT;
ALTER TABLE employees ADD COLUMN spouse_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN number_of_children INT;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE projects ADD COLUMN audit_date DATE;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN hidden_status BOOLEAN;
ALTER TABLE project_members ADD COLUMN performance_rating INT;
ALTER TABLE project_assignments ADD COLUMN tax_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN drivers_license_number VARCHAR(30);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN fax_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_factor FLOAT;
ALTER TABLE task_comments ADD COLUMN flag_count INT;
ALTER TABLE project_members ADD COLUMN parking_spot_id VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN internal_note VARCHAR(255);
ALTER TABLE employees ADD COLUMN personal_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN marital_status VARCHAR(20);
ALTER TABLE departments ADD COLUMN head_office_address VARCHAR(255);
ALTER TABLE projects ADD COLUMN environmental_impact_score INT;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN attachment_size_kb INT;
ALTER TABLE project_members ADD COLUMN access_key_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approval_manager_id INT;
ALTER TABLE employees ADD COLUMN dietary_restrictions VARCHAR(255);
ALTER TABLE employees ADD COLUMN allergies VARCHAR(255);
ALTER TABLE departments ADD COLUMN website_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN research_phase_active BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN error_code INT;
ALTER TABLE task_comments ADD COLUMN sentiment_score FLOAT;
ALTER TABLE project_members ADD COLUMN badge_number INT;
ALTER TABLE project_assignments ADD COLUMN ledger_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_address VARCHAR(255);
ALTER TABLE employees ADD COLUMN veteran_status BOOLEAN;
ALTER TABLE departments ADD COLUMN internal_policy_version INT;
ALTER TABLE projects ADD COLUMN global_impact_scale INT;
ALTER TABLE project_tasks ADD COLUMN workflow_id INT;
ALTER TABLE task_comments ADD COLUMN moderator_id INT;
ALTER TABLE project_members ADD COLUMN biometric_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN payment_method VARCHAR(20)