DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_definitions CASCADE;
DROP TABLE IF EXISTS department_assignments CASCADE;
DROP TABLE IF EXISTS employee_records CASCADE;
DROP TABLE IF EXISTS organization_units CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS readonly_user;

CREATE TABLE organization_units (
    unit_id SERIAL PRIMARY KEY,
    unit_name VARCHAR(255) NOT NULL UNIQUE,
    unit_code VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    parent_unit_id INTEGER REFERENCES organization_units(unit_id),
    established_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    termination_date DATE,
    employment_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'ON_LEAVE', 'TERMINATED')),
    salary_amount NUMERIC(12, 2),
    unit_id INTEGER NOT NULL REFERENCES organization_units(unit_id),
    manager_id INTEGER REFERENCES employee_records(employee_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_definitions (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL UNIQUE,
    role_description TEXT NOT NULL,
    permission_level INTEGER CHECK (permission_level >= 0 AND permission_level <= 10),
    is_system_role BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
    role_id INTEGER NOT NULL REFERENCES role_definitions(role_id),
    assignment_start_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    assignment_end_date TIMESTAMP WITH TIME ZONE,
    is_primary_assignment BOOLEAN DEFAULT TRUE,
    assignment_notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(employee_id, role_id, assignment_start_date)
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    role_id INTEGER NOT NULL REFERENCES role_definitions(role_id),
    resource_name VARCHAR(255) NOT NULL,
    permission_type VARCHAR(50) NOT NULL CHECK (permission_type IN ('READ', 'WRITE', 'DELETE', 'EXECUTE', 'ADMIN')),
    granted_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    expiry_date TIMESTAMP WITH TIME ZONE,
    is_granted BOOLEAN DEFAULT TRUE,
    grant_reason TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(255) NOT NULL,
    operation_type VARCHAR(50) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE', 'TRUNCATE')),
    record_id INTEGER,
    old_values JSONB,
    new_values JSONB,
    changed_by VARCHAR(255),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address INET,
    session_id VARCHAR(255),
    affected_rows INTEGER DEFAULT 1
);

CREATE INDEX idx_employee_unit ON employee_records(unit_id);
CREATE INDEX idx_employee_manager ON employee_records(manager_id);
CREATE INDEX idx_employee_status ON employee_records(employment_status);
CREATE INDEX idx_department_employee ON department_assignments(employee_id);
CREATE INDEX idx_department_role ON department_assignments(role_id);
CREATE INDEX idx_permissions_role ON user_permissions(role_id);
CREATE INDEX idx_permissions_resource ON user_permissions(resource_name);
CREATE INDEX idx_audit_table ON audit_logs(table_name);
CREATE INDEX idx_audit_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_audit_operation ON audit_logs(operation_type);
CREATE INDEX idx_organization_parent ON organization_units(parent_unit_id);
CREATE INDEX idx_organization_code ON organization_units(unit_code);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO data_analyst;
GRANT CONNECT ON DATABASE postgres TO readonly_user;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO data_analyst;
GRANT USAGE ON SCHEMA public TO readonly_user;

GRANT ALL PRIVILEGES ON TABLE organization_units TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employee_records TO app_admin;
GRANT ALL PRIVILEGES ON TABLE role_definitions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE department_assignments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;

GRANT ALL PRIVILEGES ON SEQUENCE organization_units_unit_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE employee_records_employee_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE role_definitions_role_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE department_assignments_assignment_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_permissions_permission_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_audit_id_seq TO app_admin;

GRANT SELECT ON TABLE organization_units TO data_analyst;
GRANT SELECT ON TABLE employee_records TO data_analyst;
GRANT SELECT ON TABLE role_definitions TO data_analyst;
GRANT SELECT ON TABLE department_assignments TO data_analyst;
GRANT SELECT ON TABLE user_permissions TO data_analyst;
GRANT SELECT ON TABLE audit_logs TO data_analyst;

GRANT INSERT, UPDATE ON TABLE audit_logs TO data_analyst;

GRANT SELECT ON TABLE organization_units TO readonly_user;
GRANT SELECT ON TABLE employee_records TO readonly_user;
GRANT SELECT ON TABLE role_definitions TO readonly_user;
GRANT SELECT ON TABLE department_assignments TO readonly_user;

INSERT INTO organization_units (unit_name, unit_code, description, is_active) VALUES
('Executive Office', 'EXO', 'Top-level executive department', TRUE),
('Human Resources', 'HR', 'Human Resources and Personnel Management', TRUE),
('Information Technology', 'IT', 'Information Technology and Infrastructure', TRUE),
('Finance', 'FIN', 'Financial Planning and Analysis', TRUE),
('Operations', 'OPS', 'Operations and Supply Chain Management', TRUE);

INSERT INTO role_definitions (role_name, role_description, permission_level, is_system_role) VALUES
('System Administrator', 'Full system access and control', 10, TRUE),
('Database Administrator', 'Database management and maintenance', 9, TRUE),
('Data Analyst', 'Data analysis and reporting', 6, FALSE),
('Department Manager', 'Department management and supervision', 5, FALSE),
('Employee', 'Standard employee access', 3, FALSE);

INSERT INTO user_permissions (role_id, resource_name, permission_type, is_granted, grant_reason) VALUES
(1, 'organization_units', 'ADMIN', TRUE, 'System administrator full access'),
(1, 'employee_records', 'ADMIN', TRUE, 'System administrator full access'),
(1, 'role_definitions', 'ADMIN', TRUE, 'System administrator full access'),
(1, 'user_permissions', 'ADMIN', TRUE, 'System administrator full access'),
(2, 'audit_logs', 'READ', TRUE, 'Database administrator audit access'),
(2, 'audit_logs', 'DELETE', TRUE, 'Database administrator archive access'),
(3, 'employee_records', 'READ', TRUE, 'Data analyst reporting access'),
(3, 'audit_logs', 'READ', TRUE, 'Data analyst audit review access'),
(4, 'department_assignments', 'READ', TRUE, 'Manager team visibility'),
(4, 'department_assignments', 'WRITE', TRUE, 'Manager assignment updates'),
(5, 'employee_records', 'READ', TRUE, 'Employee profile access');

ALTER TABLE organization_units OWNER TO app_admin;
ALTER TABLE employee_records OWNER TO app_admin;
ALTER TABLE role_definitions OWNER TO app_admin;
ALTER TABLE department_assignments OWNER TO app_admin;
ALTER TABLE user_permissions OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;