DROP DATABASE IF EXISTS migration_complex_db;
CREATE DATABASE migration_complex_db;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_writer;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_activity_tracking CASCADE;
DROP TABLE IF EXISTS system_configuration CASCADE;
DROP TABLE IF EXISTS permission_mappings CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS department_hierarchy CASCADE;
DROP TABLE IF EXISTS employee_compensation CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS project_details CASCADE;
DROP TABLE IF EXISTS employee_information CASCADE;
DROP TABLE IF EXISTS company_divisions CASCADE;

CREATE TABLE company_divisions (
    division_id SERIAL PRIMARY KEY,
    division_name VARCHAR(255) NOT NULL UNIQUE,
    division_code VARCHAR(50) NOT NULL UNIQUE,
    headquarters_location VARCHAR(255),
    established_date DATE,
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_information (
    employee_id SERIAL PRIMARY KEY,
    division_id INTEGER NOT NULL REFERENCES company_divisions(division_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    employment_status VARCHAR(50) CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'ON_LEAVE', 'TERMINATED')),
    job_title VARCHAR(150),
    manager_id INTEGER REFERENCES employee_information(employee_id),
    salary_currency VARCHAR(3) DEFAULT 'USD',
    is_remote BOOLEAN DEFAULT false,
    office_location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_details (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(300) NOT NULL,
    project_description TEXT,
    division_id INTEGER NOT NULL REFERENCES company_divisions(division_id),
    project_lead_id INTEGER NOT NULL REFERENCES employee_information(employee_id),
    start_date DATE NOT NULL,
    end_date DATE,
    budget_amount NUMERIC(15, 2),
    budget_currency VARCHAR(3) DEFAULT 'USD',
    project_status VARCHAR(50) CHECK (project_status IN ('PLANNING', 'ACTIVE', 'PAUSED', 'COMPLETED', 'CANCELLED')),
    priority_level VARCHAR(20) CHECK (priority_level IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES project_details(project_id),
    employee_id INTEGER NOT NULL REFERENCES employee_information(employee_id),
    role_on_project VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5, 2) CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    is_assignment_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, employee_id)
);

CREATE TABLE employee_compensation (
    compensation_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employee_information(employee_id),
    annual_salary NUMERIC(12, 2),
    hourly_rate NUMERIC(10, 2),
    bonus_percentage NUMERIC(5, 2),
    compensation_effective_date DATE NOT NULL,
    compensation_end_date DATE,
    compensation_currency VARCHAR(3) DEFAULT 'USD',
    is_current_compensation BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_hierarchy (
    hierarchy_id SERIAL PRIMARY KEY,
    parent_department_id INTEGER REFERENCES department_hierarchy(hierarchy_id),
    department_name VARCHAR(200) NOT NULL,
    department_level INTEGER NOT NULL,
    manager_employee_id INTEGER REFERENCES employee_information(employee_id),
    department_budget NUMERIC(15, 2),
    budget_currency VARCHAR(3) DEFAULT 'USD',
    is_department_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
    role_assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employee_information(employee_id),
    role_name VARCHAR(150) NOT NULL,
    role_description TEXT,
    assignment_date DATE NOT NULL,
    removal_date DATE,
    is_role_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permission_mappings (
    permission_id SERIAL PRIMARY KEY,
    role_assignment_id INTEGER NOT NULL REFERENCES role_assignments(role_assignment_id),
    permission_name VARCHAR(200) NOT NULL,
    permission_description TEXT,
    resource_type VARCHAR(100),
    can_create BOOLEAN DEFAULT false,
    can_read BOOLEAN DEFAULT true,
    can_update BOOLEAN DEFAULT false,
    can_delete BOOLEAN DEFAULT false,
    permission_level VARCHAR(50) CHECK (permission_level IN ('MINIMAL', 'STANDARD', 'ELEVATED', 'FULL_ACCESS')),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_configuration (
    config_id SERIAL PRIMARY KEY,
    configuration_key VARCHAR(255) NOT NULL UNIQUE,
    configuration_value TEXT NOT NULL,
    configuration_type VARCHAR(50) CHECK (configuration_type IN ('STRING', 'INTEGER', 'BOOLEAN', 'JSON')),
    config_description TEXT,
    is_config_active BOOLEAN DEFAULT true,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_activity_tracking (
    activity_id BIGSERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employee_information(employee_id),
    activity_type VARCHAR(100) NOT NULL,
    activity_details TEXT,
    activity_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    session_id VARCHAR(255),
    ip_address VARCHAR(50),
    user_agent TEXT,
    activity_status VARCHAR(50) CHECK (activity_status IN ('SUCCESS', 'FAILURE', 'PENDING'))
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
    affected_record_id INTEGER,
    changed_by_user_id INTEGER,
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    change_reason VARCHAR(500),
    is_audit_verified BOOLEAN DEFAULT false,
    verification_timestamp TIMESTAMP WITH TIME ZONE
);

CREATE INDEX idx_employee_division ON employee_information(division_id);
CREATE INDEX idx_employee_email ON employee_information(email_address);
CREATE INDEX idx_employee_hire_date ON employee_information(hire_date);
CREATE INDEX idx_project_division ON project_details(division_id);
CREATE INDEX idx_project_lead ON project_details(project_lead_id);
CREATE INDEX idx_project_status ON project_details(project_status);
CREATE INDEX idx_assignment_project ON project_assignments(project_id);
CREATE INDEX idx_assignment_employee ON project_assignments(employee_id);
CREATE INDEX idx_compensation_employee ON employee_compensation(employee_id);
CREATE INDEX idx_compensation_current ON employee_compensation(is_current_compensation);
CREATE INDEX idx_role_employee ON role_assignments(employee_id);
CREATE INDEX idx_permission_role ON permission_mappings(role_assignment_id);
CREATE INDEX idx_activity_employee ON user_activity_tracking(employee_id);
CREATE INDEX idx_activity_timestamp ON user_activity_tracking(activity_timestamp);
CREATE INDEX idx_audit_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_audit_table ON audit_logs(table_name);
CREATE INDEX idx_department_parent ON department_hierarchy(parent_department_id);
CREATE INDEX idx_department_manager ON department_hierarchy(manager_employee_id);

GRANT CONNECT ON DATABASE migration_complex_db TO app_admin;
GRANT CONNECT ON DATABASE migration_complex_db TO app_readonly;
GRANT CONNECT ON DATABASE migration_complex_db TO app_writer;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_writer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_writer;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_writer;

INSERT INTO company_divisions (division_name, division_code, headquarters_location, established_date) VALUES ('Technology Division', 'TECH-001', 'San Francisco, CA', '2015-03-15');
INSERT INTO company_divisions (division_name, division_code, headquarters_location, established_date) VALUES ('Operations Division', 'OPS-001', 'New York, NY', '2014-06-20');
INSERT INTO company_divisions (division_name, division_code, headquarters_location, established_date) VALUES ('Finance Division', 'FIN-001', 'Chicago, IL', '2013-01-10');

INSERT INTO employee_information (division_id, first_name, last_name, email_address, phone_number, hire_date, employment_status, job_title, is_remote) VALUES (1, 'John', 'Anderson', 'john.anderson@company.com', '555-0101', '2018-05-10', 'ACTIVE', 'Senior Software Engineer', true);
INSERT INTO employee_information (division_id, first_name, last_name, email_address, phone_number, hire_date, employment_status, job_title, manager_id, is_remote) VALUES (1, 'Sarah', 'Mitchell', 'sarah.mitchell@company.com', '555-0102', '2019-08-22', 'ACTIVE', 'Software Engineer', 1, true);
INSERT INTO employee_information (division_id, first_name, last_name, email_address, phone_number, hire_date, employment_status, job_title, is_remote) VALUES (2, 'Michael', 'Thompson', 'michael.thompson@company.com', '555-0103', '2017-11-15', 'ACTIVE', 'Operations Manager', false);

INSERT INTO project_details (project_name, project_description, division_id, project_lead_id, start_date, budget_amount, project_status, priority_level) VALUES ('Cloud Infrastructure Upgrade', 'Migrate legacy systems to cloud-based infrastructure', 1, 1, '2024-01-15', 250000.00, 'ACTIVE', 'HIGH');
INSERT INTO project_details (project_name, project_description, division_id, project_lead_id, start_date, budget_amount, project_status, priority_level) VALUES ('Data Analytics Platform', 'Build comprehensive analytics platform for business intelligence', 1, 1, '2024-02-01', 180000.00, 'ACTIVE', 'MEDIUM');

INSERT INTO project_assignments (project_id, employee_id, role_on_project, allocation_percentage, assignment_start_date) VALUES (1, 1, 'Technical Lead', 75.00, '2024-01-15');
INSERT INTO project_assignments (project_id, employee_id, role_on_project, allocation_percentage, assignment_start_date) VALUES (1, 2, 'Developer', 100.00, '2024-01-20');
INSERT INTO project_assignments (project_id, employee_id, role_on_project, allocation_percentage, assignment_start_date) VALUES (2, 2, 'Developer', 50.00, '2024-02-01');

INSERT INTO employee_compensation (employee_id, annual_salary, hourly_rate, bonus_percentage, compensation_effective_date, is_current_compensation) VALUES (1, 145000.00, NULL, 15.00, '2023-01-01', true);
INSERT INTO employee_compensation (employee_id, annual_salary, hourly_rate, bonus_percentage, compensation_effective_date, is_current_compensation) VALUES (2, 95000.00, NULL, 10.00, '2023-01-01', true);
INSERT INTO employee_compensation (employee_id, annual_salary, hourly_rate, bonus_percentage, compensation_effective_date, is_current_compensation) VALUES (3, 110000.00, NULL, 12.00, '2023-01-01', true);

INSERT INTO role_assignments (employee_id, role_name, role_description, assignment_date, is_role_active) VALUES (1, 'Senior Engineer', 'Lead technical initiatives and mentor junior engineers', '2022-06-15', true);
INSERT INTO role_assignments (employee_id, role_name, role_description, assignment_date, is_role_active) VALUES (2, 'Engineer', 'Develop and maintain software systems', '2019-08-22', true);
INSERT INTO role_assignments (employee_id, role_name, role_description, assignment_date, is_role_active) VALUES (3, 'Manager', 'Oversee operations and team management', '2020-03-10', true);

INSERT INTO permission_mappings (role_assignment_id, permission_name, permission_description, resource_type, can_create, can_read, can_update, can_delete, permission_level) VALUES (1, 'Edit Project Settings', 'Manage project configuration and parameters', 'PROJECT', true, true, true, false, 'ELEVATED');
INSERT INTO permission_mappings (role_assignment_id, permission_name, permission_description, resource_type, can_create, can_read, can_update, can_delete, permission_level) VALUES (1, 'View Reports', 'Access comprehensive reporting system', 'REPORT', false, true, false, false, 'STANDARD');
INSERT INTO permission_mappings (role_assignment_id, permission_name, permission_description, resource_type, can_create, can_read, can_update, can_delete, permission_level) VALUES (2, 'View Reports', 'Access basic reporting features', 'REPORT', false, true, false, false, 'MINIMAL');
INSERT INTO permission_mappings (role_assignment_id, permission_name, permission_description, resource_type, can_create, can_read, can_update, can_delete, permission_level) VALUES (3, 'Manage Employees', 'Create, read, update employee records', 'EMPLOYEE', true, true, true, false, 'ELEVATED');

INSERT INTO department_hierarchy (parent_department_id, department_name, department_level, manager_employee_id, department_budget) VALUES (NULL, 'Engineering Department', 1, 1, 500000.00);
INSERT INTO department_hierarchy (parent_department_id, department_name, department_level, manager_employee_id, department_budget) VALUES (1, 'Backend Engineering', 2, 1, 300000.00);
INSERT INTO department_hierarchy (parent_department_id, department_name, department_level, manager_employee_id, department_budget) VALUES (1, 'Frontend Engineering', 2, 1, 200000.00);
INSERT INTO department_hierarchy (parent_department_id, department_name, department_level, manager_employee_id, department_budget) VALUES (NULL, 'Operations Department', 1, 3, 250000.00);

INSERT INTO system_configuration (configuration_key, configuration_value, configuration_type, config_description) VALUES ('max_project_budget', '1000000', 'INTEGER', 'Maximum budget allowed per project');
INSERT INTO system_configuration (configuration_key, configuration_value, configuration_type, config_description) VALUES ('enable_remote_work', 'true', 'BOOLEAN', 'Whether remote work is enabled across organization');
INSERT INTO system_configuration (configuration_key, configuration_value, configuration_type, config_description) VALUES ('default_currency', 'USD', 'STRING', 'Default currency for all financial transactions');

INSERT INTO user_activity_tracking (employee_id, activity_type, activity_details, session_id, ip_address, activity_status) VALUES (1, 'LOGIN', 'User logged in via web interface', 'sess_12345', '192.168.1.100', 'SUCCESS');
INSERT INTO user_activity_tracking (employee_id, activity_type, activity_details, session_id, ip_address, activity_status) VALUES (2, 'PROJECT_VIEW', 'Accessed project details for Cloud Infrastructure Upgrade', 'sess_12346', '192.168.1.101', 'SUCCESS');
INSERT INTO user_activity_tracking (employee_id, activity_type, activity_details, session_id, ip_address, activity_status) VALUES (1, 'DATA_EXPORT', 'Exported employee compensation report', 'sess_12347', '192.168.1.100', 'SUCCESS');

INSERT INTO audit_logs (table_name, operation_type, affected_record_id, changed_by_user_id, old_values, new_values, change_reason, is_audit_verified) VALUES ('project_details', 'INSERT', 1, 1, NULL, '{"project_name":"Cloud Infrastructure Upgrade","budget_amount":250000}', 'Project creation', false);
INSERT INTO audit_logs (table_name, operation_type, affected_record_id, changed_by_user_id, old_values, new_values, change_reason, is_audit_verified) VALUES ('employee_compensation', 'UPDATE', 1, 1, '{"annual_salary":140000}', '{"annual_salary":145000}', 'Annual salary adjustment', false);
INSERT INTO audit_logs (table_name, operation_type, affected_record_id, changed_by_user_id, old_values, new_values, change_reason, is_audit_verified) VALUES ('role_assignments', 'INSERT', 1, 1, NULL, '{"role_name":"Senior Engineer","assignment_date":"2022-06-15"}', 'Role assignment', false);