DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS role_definitions CASCADE;
DROP TABLE IF EXISTS department_assignments CASCADE;
DROP TABLE IF EXISTS employee_records CASCADE;
DROP TABLE IF EXISTS company_divisions CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS report_viewer;

CREATE TABLE company_divisions (
    division_id SERIAL PRIMARY KEY,
    division_name VARCHAR(255) NOT NULL UNIQUE,
    division_code CHAR(3) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
    manager_contact VARCHAR(100),
    headquarters_location VARCHAR(255)
);

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    division_id INTEGER NOT NULL REFERENCES company_divisions(division_id),
    employment_status VARCHAR(50) DEFAULT 'ACTIVE',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    social_security_number VARCHAR(50),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE department_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
    department_name VARCHAR(100) NOT NULL,
    assignment_start_date DATE NOT NULL,
    assignment_end_date DATE,
    is_primary_assignment BOOLEAN DEFAULT TRUE,
    assignment_notes TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    supervisor_name VARCHAR(100),
    cost_center_code VARCHAR(20)
);

CREATE TABLE role_definitions (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL UNIQUE,
    role_description TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_system_role BOOLEAN DEFAULT FALSE,
    priority_level INTEGER DEFAULT 100,
    can_manage_users BOOLEAN DEFAULT FALSE,
    can_delete_data BOOLEAN DEFAULT FALSE,
    can_export_reports BOOLEAN DEFAULT FALSE,
    max_concurrent_sessions INTEGER DEFAULT 5
);

CREATE TABLE permissions (
    permission_id SERIAL PRIMARY KEY,
    permission_name VARCHAR(100) NOT NULL UNIQUE,
    permission_description TEXT NOT NULL,
    resource_type VARCHAR(50) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_deprecated BOOLEAN DEFAULT FALSE,
    required_privilege_level INTEGER DEFAULT 1,
    applies_to_role_id INTEGER REFERENCES role_definitions(role_id)
);

CREATE TABLE user_roles (
    user_role_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    role_id INTEGER NOT NULL REFERENCES role_definitions(role_id),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    assignment_expiry_date TIMESTAMP,
    assigned_by VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT,
    UNIQUE(username, role_id)
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    action_type VARCHAR(50) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER,
    username VARCHAR(100) NOT NULL,
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    ip_address VARCHAR(45),
    session_id VARCHAR(255),
    is_sensitive_operation BOOLEAN DEFAULT FALSE,
    affected_column_names TEXT,
    status_code VARCHAR(10)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO app_admin, data_analyst, report_viewer;

GRANT USAGE ON SCHEMA public TO app_admin, data_analyst, report_viewer;

GRANT ALL PRIVILEGES ON TABLE company_divisions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employee_records TO app_admin;
GRANT ALL PRIVILEGES ON TABLE department_assignments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE role_definitions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_roles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;

GRANT ALL PRIVILEGES ON SEQUENCE company_divisions_division_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE employee_records_employee_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE department_assignments_assignment_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE role_definitions_role_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE permissions_permission_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_roles_user_role_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_audit_id_seq TO app_admin;

GRANT SELECT ON TABLE company_divisions TO data_analyst;
GRANT SELECT ON TABLE employee_records TO data_analyst;
GRANT SELECT ON TABLE department_assignments TO data_analyst;
GRANT SELECT ON TABLE role_definitions TO data_analyst;
GRANT SELECT ON TABLE permissions TO data_analyst;
GRANT SELECT ON TABLE audit_logs TO data_analyst;

GRANT INSERT ON TABLE employee_records TO data_analyst;
GRANT UPDATE ON TABLE employee_records TO data_analyst;

GRANT SELECT ON TABLE company_divisions TO report_viewer;
GRANT SELECT ON TABLE employee_records TO report_viewer;
GRANT SELECT ON TABLE department_assignments TO report_viewer;
GRANT SELECT ON TABLE audit_logs TO report_viewer;

INSERT INTO role_definitions (role_name, role_description, is_system_role, priority_level, can_manage_users, can_delete_data, can_export_reports, max_concurrent_sessions) 
VALUES 
    ('SYSTEM_ADMINISTRATOR', 'Full system access with all permissions', TRUE, 1, TRUE, TRUE, TRUE, 100),
    ('DATA_MANAGER', 'Can manage employee records and department assignments', FALSE, 25, TRUE, FALSE, TRUE, 50),
    ('ANALYST', 'Can view and analyze data with limited modification rights', FALSE, 50, FALSE, FALSE, TRUE, 20),
    ('REPORT_GENERATOR', 'Can generate and export reports from existing data', FALSE, 75, FALSE, FALSE, TRUE, 10),
    ('VIEWER', 'Read-only access to public information', FALSE, 100, FALSE, FALSE, FALSE, 5);

INSERT INTO permissions (permission_name, permission_description, resource_type, action_type, required_privilege_level, applies_to_role_id) 
VALUES 
    ('CREATE_EMPLOYEE', 'Permission to create new employee records', 'employee_records', 'CREATE', 25, 2),
    ('MODIFY_EMPLOYEE', 'Permission to modify existing employee records', 'employee_records', 'UPDATE', 25, 2),
    ('DELETE_EMPLOYEE', 'Permission to delete employee records', 'employee_records', 'DELETE', 5, 1),
    ('VIEW_EMPLOYEE_SENSITIVE', 'Permission to view sensitive employee data', 'employee_records', 'READ', 25, 2),
    ('EXPORT_REPORTS', 'Permission to export data and generate reports', 'audit_logs', 'EXPORT', 50, 3),
    ('MANAGE_ROLES', 'Permission to manage user roles and assignments', 'user_roles', 'MANAGE', 10, 1),
    ('VIEW_AUDIT_LOGS', 'Permission to view system audit logs', 'audit_logs', 'READ', 25, 2),
    ('MODIFY_PERMISSIONS', 'Permission to modify system permissions', 'permissions', 'UPDATE', 5, 1);

INSERT INTO user_roles (username, role_id, assigned_by, is_active) 
SELECT 'app_admin', role_id, 'system', TRUE FROM role_definitions WHERE role_name = 'SYSTEM_ADMINISTRATOR';

INSERT INTO user_roles (username, role_id, assigned_by, is_active) 
SELECT 'data_analyst', role_id, 'system', TRUE FROM role_definitions WHERE role_name = 'ANALYST';

INSERT INTO user_roles (username, role_id, assigned_by, is_active) 
SELECT 'report_viewer', role_id, 'system', TRUE FROM role_definitions WHERE role_name = 'VIEWER';

CREATE INDEX idx_employee_records_division_id ON employee_records(division_id);
CREATE INDEX idx_employee_records_email ON employee_records(email_address);
CREATE INDEX idx_employee_records_hire_date ON employee_records(hire_date);
CREATE INDEX idx_department_assignments_employee_id ON department_assignments(employee_id);
CREATE INDEX idx_department_assignments_dates ON department_assignments(assignment_start_date, assignment_end_date);
CREATE INDEX idx_user_roles_username ON user_roles(username);
CREATE INDEX idx_user_roles_role_id ON user_roles(role_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_username ON audit_logs(username);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_audit_logs_record_id ON audit_logs(record_id);
CREATE INDEX idx_permissions_role_id ON permissions(applies_to_role_id);

ALTER TABLE company_divisions OWNER TO app_admin;
ALTER TABLE employee_records OWNER TO app_admin;
ALTER TABLE department_assignments OWNER TO app_admin;
ALTER TABLE role_definitions OWNER TO app_admin;
ALTER TABLE permissions OWNER TO app_admin;
ALTER TABLE user_roles OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;