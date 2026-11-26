DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS roles;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    access_level INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    head_of_dept_id INTEGER
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    role_id INTEGER REFERENCES roles(role_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    performance_score INTEGER DEFAULT 0,
    is_full_time BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    hours_allocated INTEGER,
    priority_level VARCHAR(20) DEFAULT 'Medium',
    project_code VARCHAR(50)
);

INSERT INTO roles (role_id, role_name, access_level) VALUES (1, 'Admin', 10);
INSERT INTO roles (role_id, role_name, access_level) VALUES (2, 'Manager', 5);
INSERT INTO roles (role_id, role_name, access_level) VALUES (3, 'Staff', 1);

INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (10, 'Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (20, 'Marketing', 'London', 250000.00);

INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, role_id, salary) VALUES (101, 'John', 'Doe', 'j.doe@company.com', 10, 1, 95000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, role_id, salary) VALUES (102, 'Jane', 'Smith', 'j.smith@company.com', 20, 2, 82000.00);

INSERT INTO project_assignments (emp_id, project_name, start_date, hours_allocated) VALUES (101, 'Alpha', '2023-01-01', 120);
INSERT INTO project_assignments (emp_id, project_name, start_date, hours_allocated) VALUES (102, 'Beta', '2023-02-01', 80);

GRANT SELECT, INSERT, UPDATE, DELETE ON roles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;

GRANT SELECT ON roles TO data_analyst;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_building VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_status BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN temporary_access_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE employees ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE employees ADD COLUMN notification_preference VARCHAR(20);
ALTER TABLE employees ADD COLUMN seniority_years INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN contractual_hours INTEGER DEFAULT 40;
ALTER TABLE employees ADD COLUMN pension_plan_id INTEGER;
ALTER TABLE employees ADD COLUMN secondary_email VARCHAR(100);
ALTER TABLE employees ADD COLUMN tax_identification_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN internal_messenger_id VARCHAR(50);
ALTER TABLE employees ADD COLUMN wiki_access_token VARCHAR(100);
ALTER TABLE employees ADD COLUMN vpn_allowed BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN parking_spot_number VARCHAR(10);
ALTER TABLE employees ADD COLUMN cafeteria_subscription BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN invoice_number VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billable_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN internal_notes TEXT;
ALTER TABLE project_assignments ADD COLUMN status_flags VARCHAR(200);
ALTER TABLE project_assignments ADD COLUMN manager_approval BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN budget_cap NUMERIC(15, 2);
ALTER TABLE project_assignments ADD COLUMN penalty_clause_active BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN primary_tech_stack VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN secondary_tech_stack VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN requires_security_clearance BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN audit_trail_log_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN project_lead_email VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN project_visibility_scope VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN repository_url VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE roles ADD COLUMN permission_bitmask INTEGER DEFAULT 0;
ALTER TABLE roles ADD COLUMN department_restricted BOOLEAN DEFAULT FALSE;
ALTER TABLE roles ADD COLUMN hierarchy_order INTEGER DEFAULT 100;
ALTER TABLE roles ADD COLUMN default_view_url VARCHAR(200);
ALTER TABLE roles ADD COLUMN auto_logout_seconds INTEGER DEFAULT 3600;
ALTER TABLE roles ADD COLUMN force_mfa BOOLEAN DEFAULT TRUE;
ALTER TABLE roles ADD COLUMN max_concurrent_sessions INTEGER DEFAULT 3;
ALTER TABLE roles ADD COLUMN session_timeout_action VARCHAR(50);
ALTER TABLE roles ADD COLUMN password_rotation_days INTEGER DEFAULT 90;
ALTER TABLE roles ADD COLUMN account_lockout_threshold INTEGER DEFAULT 5;
ALTER TABLE roles ADD COLUMN audit_level_code INTEGER DEFAULT 1;
ALTER TABLE roles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE roles ADD COLUMN custom_menu_json_structure VARCHAR(500);
ALTER TABLE roles ADD COLUMN read_only_access BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE departments ADD COLUMN cost_center_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN is_remote_only BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN regional_head VARCHAR(100);
ALTER TABLE departments ADD COLUMN fiscal_year_start_month INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN payroll_account_reference VARCHAR(50);
ALTER TABLE departments ADD COLUMN internal_wiki_page_id VARCHAR(100);
ALTER TABLE departments ADD COLUMN slack_channel_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_profit_center BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE departments ADD COLUMN timezone_offset VARCHAR(10);
ALTER TABLE departments ADD COLUMN meeting_room_id_reference VARCHAR(50);
ALTER TABLE departments ADD COLUMN business_unit_name VARCHAR(100);
ALTER TABLE departments ADD COLUMN legacy_system_id VARCHAR(50)