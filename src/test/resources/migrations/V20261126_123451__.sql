DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS work_logs;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INT,
    budget_allocated NUMERIC(15, 2),
    client_name VARCHAR(255),
    internal_code VARCHAR(50) UNIQUE,
    is_confidential BOOLEAN DEFAULT FALSE,
    phase VARCHAR(50)
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    position_title VARCHAR(100),
    reports_to INT,
    work_phone VARCHAR(20),
    home_address TEXT,
    years_of_experience INT
);
CREATE TABLE work_logs (
    log_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    hours_worked NUMERIC(5, 2),
    work_date DATE,
    task_description TEXT,
    is_billable BOOLEAN DEFAULT TRUE,
    approval_status VARCHAR(50),
    submitted_at TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100),
    allocation_percentage INT,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON work_logs TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT ON work_logs TO developer_role;
GRANT SELECT ON employees TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'Building B');
INSERT INTO projects (title, description, start_date, status, priority, budget_allocated) VALUES ('Migration Alpha', 'Legacy system update', '2023-01-01', 'Active', 1, 100000.00);
INSERT INTO projects (title, description, start_date, status, priority, budget_allocated) VALUES ('Web Redesign', 'Corporate website overhaul', '2023-06-01', 'Planning', 2, 50000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary, position_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 85000.00, 'Senior Dev');
INSERT INTO employees (first_name, last_name, email, department_id, salary, position_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 75000.00, 'Junior Dev');
INSERT INTO project_assignments (employee_id, project_id, role_in_project, allocation_percentage, is_lead) VALUES (1, 1, 'Tech Lead', 100, TRUE);
INSERT INTO project_assignments (employee_id, project_id, role_in_project, allocation_percentage, is_lead) VALUES (2, 1, 'Developer', 50, FALSE);
INSERT INTO work_logs (employee_id, project_id, hours_worked, work_date, task_description, approval_status) VALUES (1, 1, 8.00, '2023-10-01', 'System Architecture', 'Approved');
INSERT INTO work_logs (employee_id, project_id, hours_worked, work_date, task_description, approval_status) VALUES (2, 1, 6.50, '2023-10-01', 'Database Schema', 'Pending');
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE work_logs ADD COLUMN verified_by INT;
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN owner_email VARCHAR(255);
ALTER TABLE employees ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE work_logs ADD COLUMN internal_note TEXT;
ALTER TABLE departments ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE work_logs ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE employees ADD COLUMN profile_picture_url TEXT;
ALTER TABLE departments ADD COLUMN parent_department_id INT;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE work_logs ADD COLUMN override_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE departments ADD COLUMN head_count_limit INT;
ALTER TABLE projects ADD COLUMN git_repository_url TEXT;
ALTER TABLE work_logs ADD COLUMN billable_rate NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN estimated_completion DATE;
ALTER TABLE work_logs ADD COLUMN sync_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN slack_username VARCHAR(100);
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE work_logs ADD COLUMN audit_trail JSON;
ALTER TABLE employees ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_flag BOOLEAN;
ALTER TABLE projects ADD COLUMN customer_segment VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN validation_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN legacy_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score FLOAT;
ALTER TABLE work_logs ADD COLUMN session_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE departments ADD COLUMN audit_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE work_logs ADD COLUMN access_method VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE departments ADD COLUMN reporting_group VARCHAR(50);
ALTER TABLE projects ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN transaction_ref VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating FLOAT;
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN sprint_count INT;
ALTER TABLE work_logs ADD COLUMN raw_data_payload TEXT;
ALTER TABLE employees ADD COLUMN skill_set TEXT[];
ALTER TABLE departments ADD COLUMN active_status BOOLEAN;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN client_facing_notes TEXT;
ALTER TABLE employees ADD COLUMN mentor_id INT;
ALTER TABLE departments ADD COLUMN fiscal_year_start INT;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE work_logs ADD COLUMN reporting_period_id INT;
ALTER TABLE employees ADD COLUMN office_seat_number VARCHAR(10);
ALTER TABLE departments ADD COLUMN site_id INT;
ALTER TABLE projects ADD COLUMN integration_id VARCHAR(50);
ALTER TABLE work_logs ADD COLUMN location_data TEXT;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(255);
ALTER TABLE departments ADD COLUMN access_level INT;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE work_logs ADD COLUMN quality_score INT;
ALTER TABLE employees ADD COLUMN clearance_expiration DATE;
ALTER TABLE departments ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_id INT;
ALTER TABLE work_logs ADD COLUMN resolution_time_ms BIGINT;
ALTER TABLE employees ADD COLUMN tax_id_masked VARCHAR(20);
ALTER TABLE departments ADD COLUMN access_token TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE work_logs ADD COLUMN error_count INT;
ALTER TABLE employees ADD COLUMN benefits_package VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_vendor VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_group TEXT;
ALTER TABLE work_logs ADD COLUMN source_ip_address VARCHAR(45);
ALTER TABLE employees ADD COLUMN leave_balance NUMERIC(5, 1);
ALTER TABLE departments ADD COLUMN secondary_vendor VARCHAR(100);
ALTER TABLE projects ADD COLUMN slack_channel_name VARCHAR(100);
ALTER TABLE work_logs ADD COLUMN deployment_ref_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN union_member BOOLEAN;
ALTER TABLE departments ADD COLUMN facility_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN archive_reason TEXT;
ALTER TABLE work_logs ADD COLUMN processing_status VARCHAR(20);
ALTER TABLE employees ADD COLUMN background_check_date DATE;
ALTER TABLE departments ADD COLUMN power_consumption_estimate NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN infrastructure_requirements TEXT;
ALTER TABLE work_logs ADD COLUMN data_integrity_hash TEXT;
ALTER TABLE employees ADD COLUMN internal_rating INT;
ALTER TABLE departments ADD COLUMN sustainability_score INT;
ALTER TABLE projects ADD COLUMN roadmap_year INT;
ALTER TABLE work_logs ADD COLUMN incident_log_ref VARCHAR(50)