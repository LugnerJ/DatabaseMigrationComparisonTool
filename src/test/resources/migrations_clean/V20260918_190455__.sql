DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS role_definitions CASCADE;
DROP TABLE IF EXISTS department_assignments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS company_branches CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE TABLE company_branches (
  branch_id SERIAL PRIMARY KEY,
  branch_name VARCHAR(255) NOT NULL UNIQUE,
  branch_code VARCHAR(50) NOT NULL UNIQUE,
  location VARCHAR(500),
  established_date DATE NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL,
  branch_id INTEGER NOT NULL REFERENCES company_branches(branch_id),
  manager_name VARCHAR(255),
  budget_allocation NUMERIC(15, 2),
  is_operational BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(department_name, branch_id)
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) NOT NULL,
  employee_status VARCHAR(50) DEFAULT 'ACTIVE',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  position_title VARCHAR(255) NOT NULL,
  is_primary_assignment BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, department_id, assignment_start_date)
);

CREATE TABLE role_definitions (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  privilege_level INTEGER NOT NULL,
  is_system_role BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(255) NOT NULL UNIQUE,
  permission_code VARCHAR(100) NOT NULL UNIQUE,
  permission_description TEXT,
  resource_type VARCHAR(100) NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_roles (
  user_role_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_id INTEGER NOT NULL REFERENCES role_definitions(role_id),
  permission_id INTEGER NOT NULL REFERENCES permissions(permission_id),
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  assigned_by VARCHAR(100),
  role_expiration_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  UNIQUE(employee_id, role_id, permission_id)
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(20) NOT NULL,
  affected_record_id INTEGER,
  changed_by_user VARCHAR(100),
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  old_values TEXT,
  new_values TEXT,
  operation_status VARCHAR(50),
  client_ip_address VARCHAR(45)
);

CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_department_assignments_employee ON department_assignments(employee_id);
CREATE INDEX idx_department_assignments_department ON department_assignments(department_id);
CREATE INDEX idx_departments_branch ON departments(branch_id);
CREATE INDEX idx_user_roles_employee ON user_roles(employee_id);
CREATE INDEX idx_user_roles_role ON user_roles(role_id);
CREATE INDEX idx_user_roles_permission ON user_roles(permission_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_audit_logs_operation_type ON audit_logs(operation_type);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO readonly_user;
GRANT CONNECT ON DATABASE postgres TO admin_user;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON company_branches TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON department_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_definitions TO app_user;
GRANT SELECT, INSERT, UPDATE ON permissions TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_roles TO app_user;
GRANT INSERT ON audit_logs TO app_user;

GRANT SELECT ON company_branches TO readonly_user;
GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON department_assignments TO readonly_user;
GRANT SELECT ON role_definitions TO readonly_user;
GRANT SELECT ON permissions TO readonly_user;
GRANT SELECT ON user_roles TO readonly_user;
GRANT SELECT ON audit_logs TO readonly_user;

GRANT ALL PRIVILEGES ON company_branches TO admin_user;
GRANT ALL PRIVILEGES ON departments TO admin_user;
GRANT ALL PRIVILEGES ON employees TO admin_user;
GRANT ALL PRIVILEGES ON department_assignments TO admin_user;
GRANT ALL PRIVILEGES ON role_definitions TO admin_user;
GRANT ALL PRIVILEGES ON permissions TO admin_user;
GRANT ALL PRIVILEGES ON user_roles TO admin_user;
GRANT ALL PRIVILEGES ON audit_logs TO admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO readonly_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;

GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_user;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO readonly_user;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO admin_user;

INSERT INTO company_branches (branch_name, branch_code, location, established_date) VALUES ('Headquarters', 'HQ-001', '123 Main Street, Downtown', '2015-01-15');
INSERT INTO company_branches (branch_name, branch_code, location, established_date) VALUES ('Regional Office', 'RO-002', '456 Business Avenue, Midtown', '2018-06-20');
INSERT INTO company_branches (branch_name, branch_code, location, established_date) VALUES ('Sales Center', 'SC-003', '789 Commerce Boulevard, Uptown', '2020-03-10');

INSERT INTO departments (department_name, branch_id, manager_name, budget_allocation) VALUES ('Engineering', 1, 'John Smith', 500000.00);
INSERT INTO departments (department_name, branch_id, manager_name, budget_allocation) VALUES ('Marketing', 1, 'Sarah Johnson', 300000.00);
INSERT INTO departments (department_name, branch_id, manager_name, budget_allocation) VALUES ('Sales', 2, 'Michael Brown', 400000.00);
INSERT INTO departments (department_name, branch_id, manager_name, budget_allocation) VALUES ('Human Resources', 1, 'Emily Davis', 250000.00);

INSERT INTO role_definitions (role_name, role_description, privilege_level, is_system_role) VALUES ('System Administrator', 'Full system access and control', 100, TRUE);
INSERT INTO role_definitions (role_name, role_description, privilege_level, is_system_role) VALUES ('Manager', 'Department management and reporting', 75, FALSE);
INSERT INTO role_definitions (role_name, role_description, privilege_level, is_system_role) VALUES ('Employee', 'Standard employee access', 50, FALSE);
INSERT INTO role_definitions (role_name, role_description, privilege_level, is_system_role) VALUES ('Contractor', 'Limited temporary access', 25, FALSE);

INSERT INTO permissions (permission_name, permission_code, permission_description, resource_type, action_type) VALUES ('View All Employees', 'PERM_VIEW_ALL_EMP', 'Permission to view all employee records', 'employees', 'SELECT');
INSERT INTO permissions (permission_name, permission_code, permission_description, resource_type, action_type) VALUES ('Edit Employee Data', 'PERM_EDIT_EMP', 'Permission to modify employee information', 'employees', 'UPDATE');
INSERT INTO permissions (permission_name, permission_code, permission_description, resource_type, action_type) VALUES ('Delete Employee Records', 'PERM_DEL_EMP', 'Permission to delete employee records', 'employees', 'DELETE');
INSERT INTO permissions (permission_name, permission_code, permission_description, resource_type, action_type) VALUES ('View Department Reports', 'PERM_VIEW_DEPT_RPT', 'Permission to access department reports', 'departments', 'SELECT');
INSERT INTO permissions (permission_name, permission_code, permission_description, resource_type, action_type) VALUES ('Manage User Roles', 'PERM_MGMT_ROLES', 'Permission to assign and manage user roles', 'user_roles', 'UPDATE');
INSERT INTO permissions (permission_name, permission_code, permission_description, resource_type, action_type) VALUES ('View Audit Logs', 'PERM_VIEW_AUDIT', 'Permission to view system audit logs', 'audit_logs', 'SELECT');

COMMIT;