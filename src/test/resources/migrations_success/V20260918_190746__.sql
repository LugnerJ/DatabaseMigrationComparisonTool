DROP TABLE IF EXISTS secure_operations.audit_logs;
DROP TABLE IF EXISTS secure_operations.user_permissions;
DROP TABLE IF EXISTS secure_operations.resource_access_control;
DROP TABLE IF EXISTS secure_operations.department_assignments;
DROP TABLE IF EXISTS secure_operations.employee_records;
DROP TABLE IF EXISTS secure_operations.company_divisions;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS system_admin;
DROP USER IF EXISTS content_manager;
DROP SCHEMA IF EXISTS secure_operations;

CREATE SCHEMA secure_operations;

CREATE TABLE secure_operations.company_divisions (
  division_id SERIAL PRIMARY KEY,
  division_name VARCHAR(255) NOT NULL UNIQUE,
  division_code VARCHAR(50) NOT NULL UNIQUE,
  established_date DATE NOT NULL DEFAULT CURRENT_DATE,
  budget_allocation NUMERIC(15, 2) NOT NULL,
  department_count INTEGER NOT NULL DEFAULT 0,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE secure_operations.employee_records (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  division_id INTEGER NOT NULL REFERENCES secure_operations.company_divisions(division_id),
  employment_status VARCHAR(50) NOT NULL DEFAULT 'active',
  salary_amount NUMERIC(12, 2) NOT NULL,
  position_title VARCHAR(150) NOT NULL,
  manager_id INTEGER REFERENCES secure_operations.employee_records(employee_id),
  date_of_birth DATE,
  is_manager BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE secure_operations.department_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES secure_operations.employee_records(employee_id),
  division_id INTEGER NOT NULL REFERENCES secure_operations.company_divisions(division_id),
  assignment_start_date DATE NOT NULL DEFAULT CURRENT_DATE,
  assignment_end_date DATE,
  department_role VARCHAR(150) NOT NULL,
  is_primary_assignment BOOLEAN NOT NULL DEFAULT TRUE,
  allocation_percentage NUMERIC(5, 2) NOT NULL DEFAULT 100,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE secure_operations.resource_access_control (
  access_control_id SERIAL PRIMARY KEY,
  resource_identifier VARCHAR(255) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  access_level VARCHAR(50) NOT NULL DEFAULT 'read',
  is_restricted BOOLEAN NOT NULL DEFAULT FALSE,
  restriction_reason TEXT,
  owner_employee_id INTEGER NOT NULL REFERENCES secure_operations.employee_records(employee_id),
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE secure_operations.user_permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(255) NOT NULL UNIQUE,
  permission_description TEXT NOT NULL,
  permission_category VARCHAR(100) NOT NULL,
  requires_approval BOOLEAN NOT NULL DEFAULT FALSE,
  permission_level INTEGER NOT NULL DEFAULT 1,
  is_deprecated BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE secure_operations.audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES secure_operations.employee_records(employee_id),
  action_performed VARCHAR(255) NOT NULL,
  resource_accessed VARCHAR(255) NOT NULL,
  action_timestamp TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  action_status VARCHAR(50) NOT NULL DEFAULT 'success',
  ip_address VARCHAR(45),
  session_identifier UUID,
  action_details TEXT,
  affected_rows INTEGER DEFAULT 0,
  execution_duration_ms INTEGER,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER content_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA secure_operations TO data_analyst, system_admin, content_manager;

GRANT SELECT ON secure_operations.company_divisions TO data_analyst;
GRANT SELECT ON secure_operations.employee_records TO data_analyst;
GRANT SELECT ON secure_operations.department_assignments TO data_analyst;
GRANT SELECT ON secure_operations.audit_logs TO data_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON secure_operations.company_divisions TO system_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON secure_operations.employee_records TO system_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON secure_operations.department_assignments TO system_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON secure_operations.resource_access_control TO system_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON secure_operations.user_permissions TO system_admin;
GRANT SELECT, INSERT, UPDATE ON secure_operations.audit_logs TO system_admin;

GRANT SELECT, INSERT, UPDATE ON secure_operations.resource_access_control TO content_manager;
GRANT SELECT ON secure_operations.user_permissions TO content_manager;
GRANT SELECT ON secure_operations.audit_logs TO content_manager;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA secure_operations TO data_analyst, system_admin, content_manager;

CREATE INDEX idx_employee_division ON secure_operations.employee_records(division_id);
CREATE INDEX idx_employee_status ON secure_operations.employee_records(employment_status);
CREATE INDEX idx_employee_manager ON secure_operations.employee_records(manager_id);
CREATE INDEX idx_department_employee ON secure_operations.department_assignments(employee_id);
CREATE INDEX idx_department_division ON secure_operations.department_assignments(division_id);
CREATE INDEX idx_access_control_resource ON secure_operations.resource_access_control(resource_identifier, resource_type);
CREATE INDEX idx_access_control_owner ON secure_operations.resource_access_control(owner_employee_id);
CREATE INDEX idx_audit_employee ON secure_operations.audit_logs(employee_id);
CREATE INDEX idx_audit_timestamp ON secure_operations.audit_logs(action_timestamp DESC);
CREATE INDEX idx_audit_status ON secure_operations.audit_logs(action_status);

INSERT INTO secure_operations.user_permissions (permission_name, permission_description, permission_category, requires_approval, permission_level) VALUES
('read_employee_data', 'Permission to read employee records and personal information', 'read', TRUE, 5),
('write_employee_data', 'Permission to modify employee records and related information', 'write', TRUE, 7),
('delete_employee_data', 'Permission to delete employee records from the system', 'delete', TRUE, 10),
('read_financial_reports', 'Permission to access financial and budget reports', 'read', TRUE, 6),
('write_financial_reports', 'Permission to create and modify financial reports', 'write', TRUE, 8),
('audit_system_logs', 'Permission to view and analyze audit logs', 'audit', FALSE, 4),
('manage_permissions', 'Permission to assign and revoke user permissions', 'admin', TRUE, 9),
('access_api_endpoints', 'Permission to access API endpoints for system integration', 'read', FALSE, 3),
('execute_batch_operations', 'Permission to execute batch processing operations', 'execute', TRUE, 6),
('generate_reports', 'Permission to generate and export reports', 'reporting', FALSE, 3);

INSERT INTO secure_operations.company_divisions (division_name, division_code, established_date, budget_allocation, department_count) VALUES
('Technology Innovation Division', 'TID-001', '2020-01-15', 5000000.00, 8),
('Human Resources and Operations', 'HRO-002', '2019-06-20', 2500000.00, 5),
('Sales and Business Development', 'SBD-003', '2018-03-10', 3500000.00, 6),
('Finance and Accounting', 'FAC-004', '2017-09-05', 1800000.00, 4),
('Marketing and Communications', 'MAC-005', '2021-02-14', 2200000.00, 5);

ALTER TABLE secure_operations.company_divisions OWNER TO system_admin;
ALTER TABLE secure_operations.employee_records OWNER TO system_admin;
ALTER TABLE secure_operations.department_assignments OWNER TO system_admin;
ALTER TABLE secure_operations.resource_access_control OWNER TO system_admin;
ALTER TABLE secure_operations.user_permissions OWNER TO system_admin;
ALTER TABLE secure_operations.audit_logs OWNER TO system_admin;
ALTER SCHEMA secure_operations OWNER TO system_admin;