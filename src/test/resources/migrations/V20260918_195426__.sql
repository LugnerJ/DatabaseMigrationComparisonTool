DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_access CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_developer;
DROP SCHEMA IF EXISTS app_schema CASCADE;

CREATE SCHEMA app_schema;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE app_schema.departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(10) NOT NULL UNIQUE,
  budget_allocation NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
  created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE app_schema.employees (
  employee_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES app_schema.departments(department_id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  salary NUMERIC(12, 2) NOT NULL DEFAULT 0.00,
  hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
  employment_status VARCHAR(50) NOT NULL DEFAULT 'active',
  manager_id INTEGER REFERENCES app_schema.employees(employee_id),
  created_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  last_login TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE app_schema.resource_access (
  access_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES app_schema.employees(employee_id),
  resource_name VARCHAR(255) NOT NULL,
  resource_type VARCHAR(50) NOT NULL,
  access_level VARCHAR(50) NOT NULL CHECK (access_level IN ('read', 'write', 'execute', 'admin')),
  granted_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  expires_at TIMESTAMP WITHOUT TIME ZONE,
  granted_by INTEGER REFERENCES app_schema.employees(employee_id),
  is_revoked BOOLEAN NOT NULL DEFAULT FALSE,
  revoked_at TIMESTAMP WITHOUT TIME ZONE,
  revoked_by INTEGER REFERENCES app_schema.employees(employee_id)
);

CREATE TABLE app_schema.user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES app_schema.employees(employee_id),
  permission_name VARCHAR(255) NOT NULL,
  permission_category VARCHAR(100) NOT NULL,
  description TEXT,
  granted_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  expires_at TIMESTAMP WITHOUT TIME ZONE,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  requires_approval BOOLEAN NOT NULL DEFAULT FALSE,
  approved_by INTEGER REFERENCES app_schema.employees(employee_id),
  approval_date TIMESTAMP WITHOUT TIME ZONE
);

CREATE TABLE app_schema.audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  employee_id INTEGER REFERENCES app_schema.employees(employee_id),
  table_name VARCHAR(255) NOT NULL,
  operation_type VARCHAR(50) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE', 'SELECT')),
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  change_reason VARCHAR(500),
  performed_at TIMESTAMP WITHOUT TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  performed_by_user VARCHAR(255) NOT NULL,
  ip_address VARCHAR(45),
  session_id VARCHAR(255)
);

CREATE INDEX idx_employees_department_id ON app_schema.employees(department_id);
CREATE INDEX idx_employees_manager_id ON app_schema.employees(manager_id);
CREATE INDEX idx_employees_email ON app_schema.employees(email_address);
CREATE INDEX idx_resource_access_employee_id ON app_schema.resource_access(employee_id);
CREATE INDEX idx_resource_access_resource_name ON app_schema.resource_access(resource_name);
CREATE INDEX idx_user_permissions_employee_id ON app_schema.user_permissions(employee_id);
CREATE INDEX idx_audit_logs_employee_id ON app_schema.audit_logs(employee_id);
CREATE INDEX idx_audit_logs_table_name ON app_schema.audit_logs(table_name);
CREATE INDEX idx_audit_logs_operation_type ON app_schema.audit_logs(operation_type);
CREATE INDEX idx_audit_logs_performed_at ON app_schema.audit_logs(performed_at DESC);

GRANT USAGE ON SCHEMA app_schema TO app_admin, app_readonly, app_developer;

GRANT SELECT ON ALL TABLES IN SCHEMA app_schema TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA app_schema GRANT SELECT ON TABLES TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA app_schema TO app_developer;
ALTER DEFAULT PRIVILEGES IN SCHEMA app_schema GRANT SELECT, INSERT, UPDATE ON TABLES TO app_developer;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA app_schema TO app_admin;
ALTER DEFAULT PRIVILEGES IN SCHEMA app_schema GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO app_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_schema TO app_admin, app_developer;
ALTER DEFAULT PRIVILEGES IN SCHEMA app_schema GRANT USAGE, SELECT ON SEQUENCES TO app_admin, app_developer;

GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA app_schema TO app_admin, app_developer, app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA app_schema GRANT EXECUTE ON FUNCTIONS TO app_admin, app_developer, app_readonly;

INSERT INTO app_schema.departments (department_name, department_code, budget_allocation) VALUES ('Information Technology', 'IT', 500000.00);
INSERT INTO app_schema.departments (department_name, department_code, budget_allocation) VALUES ('Human Resources', 'HR', 250000.00);
INSERT INTO app_schema.departments (department_name, department_code, budget_allocation) VALUES ('Finance', 'FIN', 350000.00);
INSERT INTO app_schema.departments (department_name, department_code, budget_allocation) VALUES ('Operations', 'OPS', 400000.00);

INSERT INTO app_schema.employees (department_id, first_name, last_name, email_address, phone_number, salary, hire_date, employment_status) VALUES (1, 'John', 'Anderson', 'john.anderson@company.com', '+1-555-0101', 95000.00, '2020-01-15', 'active');
INSERT INTO app_schema.employees (department_id, first_name, last_name, email_address, phone_number, salary, hire_date, employment_status) VALUES (1, 'Sarah', 'Mitchell', 'sarah.mitchell@company.com', '+1-555-0102', 85000.00, '2021-03-22', 'active');
INSERT INTO app_schema.employees (department_id, first_name, last_name, email_address, phone_number, salary, hire_date, employment_status) VALUES (2, 'Michael', 'Thompson', 'michael.thompson@company.com', '+1-555-0103', 75000.00, '2019-06-10', 'active');
INSERT INTO app_schema.employees (department_id, first_name, last_name, email_address, phone_number, salary, hire_date, employment_status) VALUES (3, 'Emma', 'Davis', 'emma.davis@company.com', '+1-555-0104', 82000.00, '2020-09-05', 'active');

INSERT INTO app_schema.resource_access (employee_id, resource_name, resource_type, access_level, granted_by) VALUES (1, 'production_database', 'database', 'admin', 1);
INSERT INTO app_schema.resource_access (employee_id, resource_name, resource_type, access_level, granted_by) VALUES (2, 'staging_database', 'database', 'write', 1);
INSERT INTO app_schema.resource_access (employee_id, resource_name, resource_type, access_level, granted_by) VALUES (3, 'employee_records', 'file_system', 'read', 1);
INSERT INTO app_schema.resource_access (employee_id, resource_name, resource_type, access_level, granted_by) VALUES (4, 'financial_reports', 'file_system', 'write', 1);

INSERT INTO app_schema.user_permissions (employee_id, permission_name, permission_category, description, is_active, requires_approval) VALUES (1, 'manage_users', 'administration', 'Permission to manage user accounts and access', TRUE, FALSE);
INSERT INTO app_schema.user_permissions (employee_id, permission_name, permission_category, description, is_active, requires_approval) VALUES (2, 'deploy_code', 'development', 'Permission to deploy code to staging environment', TRUE, TRUE);
INSERT INTO app_schema.user_permissions (employee_id, permission_name, permission_category, description, is_active, requires_approval) VALUES (3, 'view_payroll', 'human_resources', 'Permission to view payroll information', TRUE, FALSE);
INSERT INTO app_schema.user_permissions (employee_id, permission_name, permission_category, description, is_active, requires_approval) VALUES (4, 'approve_budget', 'finance', 'Permission to approve budget allocations', TRUE, TRUE);

COMMIT;