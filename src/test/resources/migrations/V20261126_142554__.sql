DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INT REFERENCES departments(department_id),
    job_title VARCHAR(100),
    is_manager BOOLEAN DEFAULT FALSE,
    years_of_experience INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INT,
    status_code VARCHAR(50),
    manager_id INT REFERENCES employees(employee_id)
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_date DATE
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to_id INT REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_weight INT
);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO departments VALUES (2, 'Design', 'Building B', 200000.00, CURRENT_TIMESTAMP, TRUE);
INSERT INTO employees VALUES (101, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 90000.00, 1, 'Tech Lead', TRUE, 10);
INSERT INTO employees VALUES (102, 'Bob', 'Jones', 'bob@company.com', '2021-03-20', 75000.00, 1, 'Developer', FALSE, 5);
INSERT INTO projects VALUES (1, 'Cloud Migration', '2023-01-01', '2024-01-01', 1, 'IN_PROGRESS', 101);
INSERT INTO project_tasks VALUES (5001, 1, 'Setup Database', 102, '2023-02-01', TRUE, 10);
INSERT INTO project_tasks VALUES (5002, 1, 'Configure Networking', 101, '2023-03-01', FALSE, 5);
INSERT INTO project_tasks VALUES (5003, 1, 'Refactor Legacy Code', 102, '2023-04-01', FALSE, 8);
INSERT INTO project_tasks VALUES (5004, 1, 'Load Testing', 101, '2023-05-01', FALSE, 9);
INSERT INTO project_tasks VALUES (5005, 1, 'User Acceptance', 102, '2023-06-01', FALSE, 3);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE(is_completed) ON project_tasks TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE departments ADD COLUMN department_head_id INT;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE employees ADD COLUMN citizenship VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_members ADD COLUMN skills_used TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE projects ADD COLUMN deployment_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE employees ADD COLUMN blood_type VARCHAR(5);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN stack_framework VARCHAR(100);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE project_members ADD COLUMN team_role_alias VARCHAR(50);
ALTER TABLE project_members ADD COLUMN reporting_manager_id INT;
ALTER TABLE project_tasks ADD COLUMN audit_log_id INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE departments ADD COLUMN manager_office_id INT;
ALTER TABLE departments ADD COLUMN access_level_required INT;
ALTER TABLE employees ADD COLUMN last_review_date DATE;
ALTER TABLE employees ADD COLUMN next_review_date DATE;
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN active_status_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN resource_cost_per_hour NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INT;
ALTER TABLE project_tasks ADD COLUMN severity_rating INT;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN;
ALTER TABLE employees ADD COLUMN equipment_id_list TEXT;
ALTER TABLE projects ADD COLUMN partner_company_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type_tag VARCHAR(50);
ALTER TABLE project_members ADD COLUMN primary_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_urgent_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN label_tags VARCHAR(255);
ALTER TABLE departments ADD COLUMN security_zone VARCHAR(50);
ALTER TABLE departments ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN security_clearance_req VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN entry_exit_gate_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INT;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE departments ADD COLUMN is_billable_unit BOOLEAN;
ALTER TABLE departments ADD COLUMN project_capacity_limit INT;
ALTER TABLE employees ADD COLUMN login_attempts_count INT;
ALTER TABLE employees ADD COLUMN account_status_flags INT;
ALTER TABLE projects ADD COLUMN infrastructure_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_badge_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN parking_spot_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN approved_by_user_id INT;
ALTER TABLE departments ADD COLUMN business_unit_id VARCHAR(20);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INT;
ALTER TABLE employees ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE employees ADD COLUMN MFA_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN maintenance_mode_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN public_facing_flag BOOLEAN;
ALTER TABLE project_members ADD COLUMN emergency_contact_access BOOLEAN;
ALTER TABLE project_members ADD COLUMN internal_project_level INT;
ALTER TABLE project_tasks ADD COLUMN archive_ready_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN retention_days INT;
ALTER TABLE departments ADD COLUMN iso_standard_certification VARCHAR(20);
ALTER TABLE departments ADD COLUMN regional_head_id INT;
ALTER TABLE employees ADD COLUMN digital_signature_thumbprint TEXT;
ALTER TABLE employees ADD COLUMN remote_access_vlan_id INT;
ALTER TABLE projects ADD COLUMN project_owner_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN stakeholder_email_list TEXT;
ALTER TABLE project_members ADD COLUMN performance_rating_score NUMERIC(3, 2);
ALTER TABLE project_members ADD COLUMN peer_review_pending BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN task_category_id INT;
ALTER TABLE project_tasks ADD COLUMN automated_testing_enabled BOOLEAN;
ALTER TABLE departments ADD COLUMN environmental_compliance_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN waste_disposal_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN parking_permit_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN locker_assignment_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan_path VARCHAR(500);
ALTER TABLE projects ADD COLUMN continuity_testing_date DATE;
ALTER TABLE project_members ADD COLUMN health_check_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN workload_optimization_level INT;
ALTER TABLE project_tasks ADD COLUMN client_visible_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN billing_multiplier NUMERIC(4, 2);
ALTER TABLE departments ADD COLUMN regional_tax_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN utility_subscription_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN biometric_id_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN vacation_balance_days NUMERIC(5, 1);