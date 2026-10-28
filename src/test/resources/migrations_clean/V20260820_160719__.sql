DROP DATABASE IF EXISTS migration_complex_db;
CREATE DATABASE migration_complex_db;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS activity_tracking;
DROP TABLE IF EXISTS user_session_details;
DROP TABLE IF EXISTS permission_mapping;
DROP TABLE IF EXISTS role_definition;
DROP TABLE IF EXISTS department_info;
DROP TABLE IF EXISTS employee_records;
DROP TABLE IF EXISTS company_metadata;

CREATE TABLE company_metadata (company_id SERIAL PRIMARY KEY, company_name VARCHAR(255) NOT NULL UNIQUE, company_registration_number VARCHAR(100) NOT NULL, company_address TEXT NOT NULL, company_phone VARCHAR(20), company_email VARCHAR(255) UNIQUE, company_founded_year INTEGER CHECK (company_founded_year >= 1800 AND company_founded_year <= EXTRACT(YEAR FROM CURRENT_DATE)), company_industry VARCHAR(100), total_employees INTEGER DEFAULT 0, is_active BOOLEAN DEFAULT true, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE department_info (department_id SERIAL PRIMARY KEY, company_id INTEGER NOT NULL REFERENCES company_metadata(company_id), department_name VARCHAR(255) NOT NULL, department_code VARCHAR(50) NOT NULL, department_head_contact VARCHAR(100), department_budget NUMERIC(15,2) DEFAULT 0.00, is_operational BOOLEAN DEFAULT true, established_date DATE NOT NULL, department_location VARCHAR(255), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, CONSTRAINT unique_dept_per_company UNIQUE (company_id, department_code));

CREATE TABLE employee_records (employee_id SERIAL PRIMARY KEY, company_id INTEGER NOT NULL REFERENCES company_metadata(company_id), department_id INTEGER NOT NULL REFERENCES department_info(department_id), employee_first_name VARCHAR(100) NOT NULL, employee_last_name VARCHAR(100) NOT NULL, employee_email VARCHAR(255) NOT NULL, employee_phone VARCHAR(20), employee_ssn VARCHAR(20) UNIQUE, employee_position_title VARCHAR(150) NOT NULL, employee_salary NUMERIC(12,2) NOT NULL CHECK (employee_salary >= 0), employment_type VARCHAR(50) CHECK (employment_type IN ('full-time', 'part-time', 'contract', 'temporary')), hire_date DATE NOT NULL, termination_date DATE, is_employed BOOLEAN DEFAULT true, manager_id INTEGER REFERENCES employee_records(employee_id), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE role_definition (role_id SERIAL PRIMARY KEY, role_name VARCHAR(100) NOT NULL UNIQUE, role_description TEXT, role_priority INTEGER NOT NULL CHECK (role_priority >= 1 AND role_priority <= 100), can_create_content BOOLEAN DEFAULT false, can_edit_content BOOLEAN DEFAULT false, can_delete_content BOOLEAN DEFAULT false, can_manage_users BOOLEAN DEFAULT false, can_manage_roles BOOLEAN DEFAULT false, can_view_reports BOOLEAN DEFAULT false, can_export_data BOOLEAN DEFAULT false, can_approve_requests BOOLEAN DEFAULT false, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE permission_mapping (permission_id SERIAL PRIMARY KEY, employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id), role_id INTEGER NOT NULL REFERENCES role_definition(role_id), assigned_by_employee_id INTEGER REFERENCES employee_records(employee_id), permission_start_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP, permission_end_date TIMESTAMP, is_active BOOLEAN DEFAULT true, permission_notes TEXT, created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP, CONSTRAINT unique_emp_role UNIQUE (employee_id, role_id));

CREATE TABLE user_session_details (session_id SERIAL PRIMARY KEY, employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id), session_login_time TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP, session_logout_time TIMESTAMP, session_ip_address VARCHAR(50), session_user_agent TEXT, session_browser_info VARCHAR(255), session_device_type VARCHAR(50) CHECK (session_device_type IN ('desktop', 'mobile', 'tablet', 'unknown')), session_duration_minutes INTEGER, session_status VARCHAR(20) CHECK (session_status IN ('active', 'logged-out', 'timeout', 'terminated')), session_authentication_method VARCHAR(50) CHECK (session_authentication_method IN ('password', 'mfa', 'oauth', 'saml', 'ldap')), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE activity_tracking (activity_id SERIAL PRIMARY KEY, employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id), session_id INTEGER REFERENCES user_session_details(session_id), activity_type VARCHAR(100) NOT NULL CHECK (activity_type IN ('LOGIN', 'LOGOUT', 'CREATE', 'UPDATE', 'DELETE', 'VIEW', 'EXPORT', 'APPROVE', 'REJECT', 'DOWNLOAD')), activity_description TEXT NOT NULL, activity_table_name VARCHAR(100), activity_record_id INTEGER, activity_status VARCHAR(20) CHECK (activity_status IN ('success', 'failure', 'pending')), activity_error_message TEXT, activity_ip_address VARCHAR(50), created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP);

CREATE TABLE audit_log (audit_id SERIAL PRIMARY KEY, audited_table_name VARCHAR(255) NOT NULL, audited_record_id INTEGER NOT NULL, audit_operation VARCHAR(20) NOT NULL CHECK (audit_operation IN ('INSERT', 'UPDATE', 'DELETE')), audit_changed_by_employee_id INTEGER REFERENCES employee_records(employee_id), audit_changed_columns TEXT, audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP, audit_reason_description TEXT);

CREATE INDEX idx_company_active ON company_metadata(is_active);
CREATE INDEX idx_department_company ON department_info(company_id);
CREATE INDEX idx_department_operational ON department_info(is_operational);
CREATE INDEX idx_employee_company ON employee_records(company_id);
CREATE INDEX idx_employee_department ON employee_records(department_id);
CREATE INDEX idx_employee_manager ON employee_records(manager_id);
CREATE INDEX idx_employee_employed ON employee_records(is_employed);
CREATE INDEX idx_permission_employee ON permission_mapping(employee_id);
CREATE INDEX idx_permission_role ON permission_mapping(role_id);
CREATE INDEX idx_permission_active ON permission_mapping(is_active);
CREATE INDEX idx_session_employee ON user_session_details(employee_id);
CREATE INDEX idx_session_login_time ON user_session_details(session_login_time);
CREATE INDEX idx_session_status ON user_session_details(session_status);
CREATE INDEX idx_activity_employee ON activity_tracking(employee_id);
CREATE INDEX idx_activity_type ON activity_tracking(activity_type);
CREATE INDEX idx_activity_created ON activity_tracking(created_at);
CREATE INDEX idx_audit_table ON audit_log(audited_table_name);
CREATE INDEX idx_audit_operation ON audit_log(audit_operation);
CREATE INDEX idx_audit_timestamp ON audit_log(audit_timestamp);

GRANT CONNECT ON DATABASE migration_complex_db TO app_admin;
GRANT CONNECT ON DATABASE migration_complex_db TO app_user;
GRANT CONNECT ON DATABASE migration_complex_db TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

INSERT INTO company_metadata (company_name, company_registration_number, company_address, company_phone, company_email, company_founded_year, company_industry, total_employees, is_active) VALUES ('TechCorp Industries', 'REG-2024-001', '123 Business Avenue, Tech City, TC 12345', '+1-555-0100', 'contact@techcorp.com', 2010, 'Technology', 450, true), ('InnovateSoft Solutions', 'REG-2024-002', '456 Innovation Drive, Dev Town, DT 67890', '+1-555-0101', 'hello@innovatesoft.com', 2015, 'Software Development', 320, true), ('GlobalFinance Ltd', 'REG-2024-003', '789 Finance Plaza, Money City, MC 11111', '+1-555-0102', 'info@globalfinance.com', 2008, 'Financial Services', 680, true);

INSERT INTO department_info (company_id, department_name, department_code, department_head_contact, department_budget, is_operational, established_date, department_location) VALUES (1, 'Engineering Division', 'ENG-001', 'John Smith', 2500000.00, true, '2010-05-15', 'Main Campus'), (1, 'Sales Department', 'SAL-001', 'Jane Doe', 1800000.00, true, '2011-03-20', 'Main Campus'), (1, 'Human Resources', 'HR-001', 'Robert Johnson', 950000.00, true, '2012-01-10', 'Main Campus'), (2, 'Product Development', 'PD-001', 'Alice Williams', 1500000.00, true, '2015-06-01', 'Tech Hub'), (2, 'Quality Assurance', 'QA-001', 'Michael Brown', 1200000.00, true, '2015-08-15', 'Tech Hub'), (3, 'Trading Floor', 'TRAD-001', 'Elizabeth Davis', 3500000.00, true, '2008-09-20', 'Downtown Office'), (3, 'Risk Management', 'RISK-001', 'David Wilson', 2200000.00, true, '2009-02-14', 'Downtown Office');

INSERT INTO employee_records (company_id, department_id, employee_first_name, employee_last_name, employee_email, employee_phone, employee_ssn, employee_position_title, employee_salary, employment_type, hire_date, is_employed) VALUES (1, 1, 'James', 'Anderson', 'james.anderson@techcorp.com', '+1-555-1001', 'SSN-001-001', 'Senior Software Engineer', 150000.00, 'full-time', '2015-06-15', true), (1, 1, 'Patricia', 'Martinez', 'patricia.martinez@techcorp.com', '+1-555-1002', 'SSN-001-002', 'Software Engineer', 125000.00, 'full-time', '2018-03-20', true), (1, 2, 'Christopher', 'Taylor', 'christopher.taylor@techcorp.com', '+1-555-1003', 'SSN-001-003', 'Sales Manager', 135000.00, 'full-time', '2016-11-08', true), (1, 3, 'Jennifer', 'Garcia', 'jennifer.garcia@techcorp.com', '+1-555-1004', 'SSN-001-004', 'HR Specialist', 95000.00, 'full-time', '2017-07-12', true), (2, 4, 'Daniel', 'Rodriguez', 'daniel.rodriguez@innovatesoft.com', '+1-555-2001', 'SSN-002-001', 'Product Manager', 145000.00, 'full-time', '2016-01-25', true), (2, 4, 'Linda', 'Lee', 'linda.lee@innovatesoft.com', '+1-555-2002', 'SSN-002-002', 'Junior Developer', 105000.00, 'full-time', '2021-09-10', true), (2, 5, 'Paul', 'White', 'paul.white@innovatesoft.com', '+1-555-2003', 'SSN-002-003', 'QA Lead', 115000.00, 'full-time', '2018-05-14', true), (3, 6, 'Nancy', 'Harris', 'nancy.harris@globalfinance.com', '+1-555-3001', 'SSN-003-001', 'Chief Trader', 280000.00, 'full-time', '2010-02-03', true), (3, 6, 'Mark', 'Clark', 'mark.clark@globalfinance.com', '+1-555-3002', 'SSN-003-002', 'Trader', 185000.00, 'full-time', '2014-08-19', true), (3, 7, 'Susan', 'Lewis', 'susan.lewis@globalfinance.com', '+1-555-3003', 'SSN-003-003', 'Risk Analyst', 125000.00, 'full-time', '2019-04-08', true);

INSERT INTO role_definition (role_name, role_description, role_priority, can_create_content, can_edit_content, can_delete_content, can_manage_users, can_manage_roles, can_view_reports, can_export_data, can_approve_requests) VALUES ('System Administrator', 'Full system access and control', 100, true, true, true, true, true, true, true, true), ('Manager', 'Departmental management and reporting', 75, true, true, false, true, false, true, true, true), ('Analyst', 'Data analysis and report generation', 50, false, false, false, false, false, true, true, false), ('User', 'Basic application user', 25, true, true, false, false, false, false, false, false), ('Viewer', 'Read-only access to reports', 10, false, false, false, false, false, true, false, false);

INSERT INTO permission_mapping (employee_id, role_id, assigned_by_employee_id, permission_start_date, is_active) VALUES (1, 1, 1, CURRENT_TIMESTAMP, true), (2, 3, 1, CURRENT_TIMESTAMP, true), (3, 2, 1, CURRENT_TIMESTAMP, true), (4, 4, 1, CURRENT_TIMESTAMP, true), (5, 2, 5, CURRENT_TIMESTAMP, true), (6, 4, 5, CURRENT_TIMESTAMP, true), (7, 3, 5, CURRENT_TIMESTAMP, true), (8, 1, 8, CURRENT_TIMESTAMP, true), (9, 2, 8, CURRENT_TIMESTAMP, true), (10, 5, 8, CURRENT_TIMESTAMP, true);

INSERT INTO user_session_details (employee_id, session_login_time, session_ip_address, session_user_agent, session_browser_info, session_device_type, session_authentication_method, session_status) VALUES (1, CURRENT_TIMESTAMP - INTERVAL '2 hours', '192.168.1.100', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64)', 'Chrome 120.0', 'desktop', 'mfa', 'active'), (2, CURRENT_TIMESTAMP - INTERVAL '1 hour 30 minutes', '192.168.1.101', 'Mozilla/5.0 (iPhone; CPU iPhone OS 17_2 like Mac OS X)', 'Safari Mobile 17.2', 'mobile', 'password', 'active'), (3, CURRENT_TIMESTAMP - INTERVAL '45 minutes', '192.168.1.102', 'Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7)', 'Firefox 121.0', 'desktop', 'oauth', 'active'), (5, CURRENT_TIMESTAMP - INTERVAL '30 minutes', '192.168.1.105', 'Mozilla/5.0 (X11; Linux x86_64)', 'Chrome 120.0', 'desktop', 'password', 'active'), (8, CURRENT_TIMESTAMP - INTERVAL '15 minutes', '192.168.1.108', 'Mozilla/5.0 (iPad; CPU OS 17_2 like Mac OS X)', 'Safari Mobile 17.2', 'tablet', 'mfa', 'active');

INSERT INTO activity_tracking (employee_id, session_id, activity_type, activity_description, activity_table_name, activity_record_id, activity_status) VALUES (1, 1, 'LOGIN', 'Employee logged in successfully with MFA authentication', 'user_session_details', 1, 'success'), (2, 2, 'VIEW', 'Employee viewed employee records report', 'employee_records', NULL, 'success'), (3, 3, 'EXPORT', 'Employee exported department information to CSV', 'department_info', NULL, 'success'), (5, 4, 'UPDATE', 'Employee updated project status', 'activity_tracking', NULL, 'success'), (8, 5, 'APPROVE', 'Employee approved budget allocation request', 'audit_log', NULL, 'success');

INSERT INTO audit_log (audited_table_name, audited_record_id, audit_operation, audit_changed_by_employee_id, audit_timestamp, audit_reason_description) VALUES ('company_metadata', 1, 'INSERT', 1, CURRENT_TIMESTAMP, 'Initial company registration'), ('department_info', 1, 'INSERT', 1, CURRENT_TIMESTAMP, 'New department created'), ('employee_records', 1, 'INSERT', 1, CURRENT_TIMESTAMP, 'New employee onboarded'), ('role_definition', 1, 'INSERT', 1, CURRENT_TIMESTAMP, 'System role definition created'), ('permission_mapping', 1, 'INSERT', 1, CURRENT_TIMESTAMP, 'Permission assigned to employee');