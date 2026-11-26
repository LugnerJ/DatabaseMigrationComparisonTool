DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS system_audit_logs;
DROP TABLE IF EXISTS authentication_history;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;
CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE user_roles (
    role_id INTEGER PRIMARY KEY,
    role_name VARCHAR(50) NOT NULL,
    role_description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    status_code VARCHAR(10)
);
CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    bio TEXT,
    office_location VARCHAR(100),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    head_of_department_id INTEGER REFERENCES employees(employee_id),
    budget_allocation NUMERIC(15, 2),
    region_code VARCHAR(10)
);
CREATE TABLE department_staff (
    dept_id INTEGER REFERENCES departments(dept_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (dept_id, employee_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget_limit NUMERIC(15, 2),
    project_manager_id INTEGER REFERENCES employees(employee_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    description TEXT,
    priority_level INTEGER,
    assigned_to_employee INTEGER REFERENCES employees(employee_id),
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_in_project VARCHAR(100),
    allocation_percentage NUMERIC(5, 2)
);
CREATE TABLE system_audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100),
    action_performed VARCHAR(255),
    target_table VARCHAR(100),
    severity_level VARCHAR(20)
);
CREATE TABLE authentication_history (
    auth_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    login_time TIMESTAMP,
    ip_address VARCHAR(45),
    login_success BOOLEAN
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
INSERT INTO user_roles (role_id, role_name, role_description) VALUES (1, 'Admin', 'Full system access');
INSERT INTO user_roles (role_id, role_name, role_description) VALUES (2, 'Manager', 'Departmental oversight');
INSERT INTO user_roles (role_id, role_name, role_description) VALUES (3, 'Developer', 'Task management');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, status_code) VALUES ('Alice', 'Smith', 'alice@example.com', '2020-01-15', 85000, 'ACTV');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, status_code) VALUES ('Bob', 'Jones', 'bob@example.com', '2021-03-22', 72000, 'ACTV');
INSERT INTO departments (dept_name, budget_allocation, region_code) VALUES ('Engineering', 500000, 'US-EAST');
INSERT INTO departments (dept_name, budget_allocation, region_code) VALUES ('Marketing', 250000, 'US-WEST');
INSERT INTO projects (project_name, start_date, budget_limit) VALUES ('Alpha Migration', '2023-10-01', 100000);
INSERT INTO projects (project_name, start_date, budget_limit) VALUES ('Beta Integration', '2023-11-01', 75000);
INSERT INTO project_tasks (project_id, task_title, priority_level, estimated_hours) VALUES (1, 'Database Design', 1, 40);
INSERT INTO project_tasks (project_id, task_title, priority_level, estimated_hours) VALUES (1, 'API Implementation', 2, 80);
INSERT INTO project_tasks (project_id, task_title, priority_level, estimated_hours) VALUES (2, 'Frontend Mockups', 3, 20);
INSERT INTO system_audit_logs (user_name, action_performed, target_table, severity_level) VALUES ('admin_user', 'TABLE_CREATED', 'projects', 'INFO');
INSERT INTO system_audit_logs (user_name, action_performed, target_table, severity_level) VALUES ('admin_user', 'TABLE_CREATED', 'employees', 'INFO');
INSERT INTO authentication_history (employee_id, login_time, ip_address, login_success) VALUES (1, CURRENT_TIMESTAMP, '192.168.1.1', TRUE);
INSERT INTO authentication_history (employee_id, login_time, ip_address, login_success) VALUES (2, CURRENT_TIMESTAMP, '192.168.1.2', TRUE);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE user_roles ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE system_audit_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE authentication_history ADD COLUMN user_agent TEXT;
ALTER TABLE employees ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(150);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact_relation VARCHAR(50);
ALTER TABLE department_staff ADD COLUMN role_title VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN;
ALTER TABLE user_roles ADD COLUMN permissions_mask INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN error_code INTEGER;
ALTER TABLE authentication_history ADD COLUMN session_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN building_number VARCHAR(10);
ALTER TABLE employee_profiles ADD COLUMN degree_type VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN daily_cost_rate NUMERIC(10, 2);
ALTER TABLE user_roles ADD COLUMN access_level INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE authentication_history ADD COLUMN hardware_id VARCHAR(100);
ALTER TABLE employees ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE departments ADD COLUMN primary_manager_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN language_spoken VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN creation_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN assignment_note TEXT;
ALTER TABLE user_roles ADD COLUMN role_color VARCHAR(10);
ALTER TABLE system_audit_logs ADD COLUMN retry_count INTEGER;
ALTER TABLE authentication_history ADD COLUMN auth_method VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_id INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year INTEGER;
ALTER TABLE employee_profiles ADD COLUMN vaccination_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_billable BOOLEAN;
ALTER TABLE user_roles ADD COLUMN system_scope VARCHAR(50);
ALTER TABLE system_audit_logs ADD COLUMN host_name VARCHAR(100);
ALTER TABLE authentication_history ADD COLUMN device_type VARCHAR(50);
ALTER TABLE employees ADD COLUMN skills_list TEXT;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE employee_profiles ADD COLUMN dietary_restriction VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN overtime_eligible BOOLEAN;
ALTER TABLE user_roles ADD COLUMN inheritance_role_id INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN application_version VARCHAR(20);
ALTER TABLE authentication_history ADD COLUMN browser_version VARCHAR(50);
ALTER TABLE employees ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE projects ADD COLUMN access_restricted BOOLEAN;
ALTER TABLE departments ADD COLUMN is_internal_service BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN preferred_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN time_spent_hours NUMERIC(8, 2);
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);
ALTER TABLE user_roles ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN transaction_id VARCHAR(50);
ALTER TABLE authentication_history ADD COLUMN os_platform VARCHAR(50);
ALTER TABLE employees ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE departments ADD COLUMN maintenance_schedule VARCHAR(255);
ALTER TABLE employee_profiles ADD COLUMN hobbies_text TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_date DATE;
ALTER TABLE project_assignments ADD COLUMN manager_approval_id INTEGER;
ALTER TABLE user_roles ADD COLUMN is_system_defined BOOLEAN;
ALTER TABLE system_audit_logs ADD COLUMN duration_ms INTEGER;
ALTER TABLE authentication_history ADD COLUMN geolocation_coordinates VARCHAR(100);
ALTER TABLE employees ADD COLUMN years_of_experience INTEGER;
ALTER TABLE projects ADD COLUMN quality_score NUMERIC(4, 2);
ALTER TABLE departments ADD COLUMN overhead_percentage NUMERIC(5, 2);
ALTER TABLE employee_profiles ADD COLUMN years_at_company INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_comment TEXT;
ALTER TABLE project_assignments ADD COLUMN task_load_balance INTEGER;
ALTER TABLE user_roles ADD COLUMN expiration_date TIMESTAMP;
ALTER TABLE system_audit_logs ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE authentication_history ADD COLUMN is_bot_detected BOOLEAN;
ALTER TABLE employees ADD COLUMN certification_count INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN is_remote_only BOOLEAN;
ALTER TABLE employee_profiles ADD COLUMN commute_distance_miles NUMERIC(6, 2);
ALTER TABLE project_tasks ADD COLUMN auto_escalate BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN training_required BOOLEAN;
ALTER TABLE user_roles ADD COLUMN group_id INTEGER;
ALTER TABLE system_audit_logs ADD COLUMN trace_id VARCHAR(100);
ALTER TABLE authentication_history ADD COLUMN login_attempts INTEGER;
ALTER TABLE employees ADD COLUMN previous_employer VARCHAR(200);
ALTER TABLE projects ADD COLUMN repository_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN birth_date DATE;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER;
ALTER TABLE project_assignments ADD COLUMN equipment_id INTEGER;
ALTER TABLE user_roles ADD COLUMN is_hidden BOOLEAN;
ALTER TABLE system_audit_logs ADD COLUMN db_user_name VARCHAR(100);
ALTER TABLE authentication_history ADD COLUMN mfa_enabled BOOLEAN