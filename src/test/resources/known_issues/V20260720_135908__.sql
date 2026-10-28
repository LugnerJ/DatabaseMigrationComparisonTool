DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS transaction_records;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS department_roles;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS organization_units;
DROP TABLE IF EXISTS system_configurations;
CREATE TABLE system_configurations (
  config_id SERIAL PRIMARY KEY,
  config_key VARCHAR(255) NOT NULL UNIQUE,
  config_value TEXT NOT NULL,
  description TEXT,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  created_by VARCHAR(100),
  updated_by VARCHAR(100)
);
CREATE TABLE organization_units (
  unit_id SERIAL PRIMARY KEY,
  unit_name VARCHAR(255) NOT NULL UNIQUE,
  unit_code VARCHAR(50) NOT NULL UNIQUE,
  parent_unit_id INTEGER REFERENCES organization_units(unit_id) ON DELETE RESTRICT,
  unit_description TEXT,
  is_active BOOLEAN DEFAULT true,
  established_date DATE,
  budget_allocation NUMERIC(15,2) DEFAULT 0.00,
  head_name VARCHAR(200),
  contact_email VARCHAR(100),
  contact_phone VARCHAR(20),
  location_address VARCHAR(500),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE department_roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  unit_id INTEGER NOT NULL REFERENCES organization_units(unit_id) ON DELETE RESTRICT,
  permission_level SMALLINT CHECK (permission_level >= 1 AND permission_level <= 10),
  is_system_role BOOLEAN DEFAULT false,
  can_approve BOOLEAN DEFAULT false,
  can_delegate BOOLEAN DEFAULT false,
  max_delegation_depth SMALLINT DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(unit_id, role_name)
);
CREATE TABLE employee_profiles (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  middle_name VARCHAR(100),
  employee_code VARCHAR(50) NOT NULL UNIQUE,
  email_address VARCHAR(100) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  unit_id INTEGER NOT NULL REFERENCES organization_units(unit_id) ON DELETE RESTRICT,
  role_id INTEGER NOT NULL REFERENCES department_roles(role_id) ON DELETE RESTRICT,
  hire_date DATE NOT NULL,
  termination_date DATE,
  is_active BOOLEAN DEFAULT true,
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  salary NUMERIC(12,2),
  manager_id INTEGER REFERENCES employee_profiles(employee_id),
  office_location VARCHAR(200),
  department_assignment VARCHAR(100),
  performance_rating NUMERIC(3,1),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_profiles(employee_id) ON DELETE CASCADE,
  role_id INTEGER NOT NULL REFERENCES department_roles(role_id) ON DELETE CASCADE,
  resource_type VARCHAR(100) NOT NULL,
  resource_id INTEGER,
  action_type VARCHAR(50) NOT NULL,
  grant_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expiry_date TIMESTAMP,
  granted_by_employee_id INTEGER REFERENCES employee_profiles(employee_id),
  is_delegated BOOLEAN DEFAULT false,
  delegation_source_permission_id INTEGER REFERENCES user_permissions(permission_id),
  approval_status VARCHAR(20) DEFAULT 'PENDING',
  rejection_reason TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, role_id, resource_type, resource_id, action_type)
);
CREATE TABLE transaction_records (
  transaction_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_profiles(employee_id) ON DELETE RESTRICT,
  transaction_type VARCHAR(100) NOT NULL,
  transaction_amount NUMERIC(15,2) NOT NULL,
  transaction_status VARCHAR(50) DEFAULT 'PENDING',
  reference_number VARCHAR(100) UNIQUE,
  description TEXT,
  approval_chain VARCHAR(500),
  current_approver_id INTEGER REFERENCES employee_profiles(employee_id),
  previous_approver_id INTEGER REFERENCES employee_profiles(employee_id),
  approval_timestamp TIMESTAMP,
  rejection_timestamp TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  completed_at TIMESTAMP,
  priority_level SMALLINT DEFAULT 5 CHECK (priority_level >= 1 AND priority_level <= 10)
);
CREATE TABLE audit_logs (
  audit_id SERIAL PRIMARY KEY,
  affected_table VARCHAR(100) NOT NULL,
  record_id INTEGER NOT NULL,
  operation_type VARCHAR(20) NOT NULL,
  old_values TEXT,
  new_values TEXT,
  changed_by_employee_id INTEGER REFERENCES employee_profiles(employee_id),
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_session_id VARCHAR(255),
  affected_fields VARCHAR(500),
  impact_level VARCHAR(20),
  reviewed BOOLEAN DEFAULT false,
  reviewed_by_employee_id INTEGER REFERENCES employee_profiles(employee_id),
  review_timestamp TIMESTAMP,
  review_notes TEXT
);
GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_admin, app_user;
CREATE INDEX idx_org_unit_parent ON organization_units(parent_unit_id);
CREATE INDEX idx_org_unit_active ON organization_units(is_active);
CREATE INDEX idx_dept_role_unit ON department_roles(unit_id);
CREATE INDEX idx_dept_role_active ON department_roles(permission_level);
CREATE INDEX idx_emp_profile_unit ON employee_profiles(unit_id);
CREATE INDEX idx_emp_profile_role ON employee_profiles(role_id);
CREATE INDEX idx_emp_profile_manager ON employee_profiles(manager_id);
CREATE INDEX idx_emp_profile_active ON employee_profiles(is_active);
CREATE INDEX idx_emp_profile_email ON employee_profiles(email_address);
CREATE INDEX idx_emp_profile_code ON employee_profiles(employee_code);
CREATE INDEX idx_user_perm_employee ON user_permissions(employee_id);
CREATE INDEX idx_user_perm_role ON user_permissions(role_id);
CREATE INDEX idx_user_perm_resource ON user_permissions(resource_type, resource_id);
CREATE INDEX idx_user_perm_action ON user_permissions(action_type);
CREATE INDEX idx_user_perm_status ON user_permissions(approval_status);
CREATE INDEX idx_transaction_employee ON transaction_records(employee_id);
CREATE INDEX idx_transaction_status ON transaction_records(transaction_status);
CREATE INDEX idx_transaction_approver ON transaction_records(current_approver_id);
CREATE INDEX idx_transaction_type ON transaction_records(transaction_type);
CREATE INDEX idx_transaction_created ON transaction_records(created_at);
CREATE INDEX idx_audit_table ON audit_logs(affected_table);
CREATE INDEX idx_audit_operation ON audit_logs(operation_type);
CREATE INDEX idx_audit_employee ON audit_logs(changed_by_employee_id);
CREATE INDEX idx_audit_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_audit_reviewed ON audit_logs(reviewed);
INSERT INTO organization_units (unit_name, unit_code, parent_unit_id, unit_description, is_active, budget_allocation, head_name, contact_email, contact_phone, location_address) VALUES ('Corporate Headquarters', 'CORP_HQ', NULL, 'Main corporate office and administrative center', true, 5000000.00, 'John Executive', 'ceo@company.com', '+1-555-0001', '100 Business Ave, Suite 1000');
INSERT INTO organization_units (unit_name, unit_code, parent_unit_id, unit_description, is_active, budget_allocation, head_name, contact_email, contact_phone, location_address) VALUES ('Finance Department', 'FIN_DEPT', 1, 'Responsible for financial operations and reporting', true, 1500000.00, 'Jane Accountant', 'finance@company.com', '+1-555-0002', '100 Business Ave, Suite 500');
INSERT INTO organization_units (unit_name, unit_code, parent_unit_id, unit_description, is_active, budget_allocation, head_name, contact_email, contact_phone, location_address) VALUES ('Human Resources', 'HR_DEPT', 1, 'Manages employee relations and recruitment', true, 800000.00, 'Michael HR', 'hr@company.com', '+1-555-0003', '100 Business Ave, Suite 400');
INSERT INTO organization_units (unit_name, unit_code, parent_unit_id, unit_description, is_active, budget_allocation, head_name, contact_email, contact_phone, location_address) VALUES ('Information Technology', 'IT_DEPT', 1, 'Handles all technology infrastructure and support', true, 2000000.00, 'Sarah Tech', 'it@company.com', '+1-555-0004', '100 Business Ave, Suite 300');
INSERT INTO department_roles (role_name, role_description, unit_id, permission_level, is_system_role, can_approve, can_delegate, max_delegation_depth) VALUES ('Chief Executive Officer', 'Executive leadership and strategic direction', 1, 10, true, true, true, 5);
INSERT INTO department_roles (role_name, role_description, unit_id, permission_level, is_system_role, can_approve, can_delegate, max_delegation_depth) VALUES ('Finance Manager', 'Manages financial operations and reporting', 2, 8, false, true, true, 3);
INSERT INTO department_roles (role_name, role_description, unit_id, permission_level, is_system_role, can_approve, can_delegate, max_delegation_depth) VALUES ('Finance Analyst', 'Analyzes financial data and prepares reports', 2, 5, false, false, false, 0);
INSERT INTO department_roles (role_name, role_description, unit_id, permission_level, is_system_role, can_approve, can_delegate, max_delegation_depth) VALUES ('HR Manager', 'Manages human resources operations', 3, 8, false, true, true, 3);
INSERT INTO department_roles (role_name, role_description, unit_id, permission_level, is_system_role, can_approve, can_delegate, max_delegation_depth) VALUES ('HR Specialist', 'Provides recruitment and employee services', 3, 5, false, false, false, 0);
INSERT INTO department_roles (role_name, role_description, unit_id, permission_level, is_system_role, can_approve, can_delegate, max_delegation_depth) VALUES ('IT Director', 'Oversees all technology infrastructure', 4, 9, false, true, true, 4);
INSERT INTO department_roles (role_name, role_description, unit_id, permission_level, is_system_role, can_approve, can_delegate, max_delegation_depth) VALUES ('Systems Administrator', 'Manages servers and network infrastructure', 4, 7, false, true, true, 2);
INSERT INTO department_roles (role_name, role_description, unit_id, permission_level, is_system_role, can_approve, can_delegate, max_delegation_depth) VALUES ('Support Technician', 'Provides technical support to end users', 4, 3, false, false, false, 0);
INSERT INTO system_configurations (config_key, config_value, description, is_active, created_by, updated_by) VALUES ('MAX_PERMISSION_DELEGATION_LEVEL', '5', 'Maximum depth for permission delegation in the system', true, 'SYSTEM', 'SYSTEM');
INSERT INTO system_configurations (config_key, config_value, description, is_active, created_by, updated_by) VALUES ('APPROVAL_TIMEOUT_HOURS', '48', 'Number of hours before approval requests timeout', true, 'SYSTEM', 'SYSTEM');
INSERT INTO system_configurations (config_key, config_value, description, is_active, created_by, updated_by) VALUES ('TRANSACTION_AUDIT_THRESHOLD', '10000', 'Minimum transaction amount requiring audit trail', true, 'SYSTEM', 'SYSTEM');
INSERT INTO system_configurations (config_key, config_value, description, is_active, created_by, updated_by) VALUES ('ENABLE_DELEGATION', 'true', 'Global flag to enable or disable permission delegation', true, 'SYSTEM', 'SYSTEM');
INSERT INTO employee_profiles (first_name, last_name, middle_name, employee_code, email_address, phone_number, unit_id, role_id, hire_date, is_active, employment_status, salary, manager_id, office_location, department_assignment, performance_rating) VALUES ('John', 'Executive', 'Corporate', 'EMP001', 'john.executive@company.com', '+1-555-1001', 1, 1, '2015-01-15', true, 'ACTIVE', 250000.00, NULL, 'Corporate HQ - Floor 10', 'Executive Leadership', 4.8);
INSERT INTO employee_profiles (first_name, last_name, middle_name, employee_code, email_address, phone_number, unit_id, role_id, hire_date, is_active, employment_status, salary, manager_id, office_location, department_assignment, performance_rating) VALUES ('Jane', 'Accountant', 'Marie', 'EMP002', 'jane.accountant@company.com', '+1-555-1002', 2, 2, '2018-03-20', true, 'ACTIVE', 95000.00, 1, 'Finance Building - Floor 5', 'Financial Management', 4.5);
INSERT INTO employee_profiles (first_name, last_name, middle_name, employee_code, email_address, phone_number, unit_id, role_id, hire_date, is_active, employment_status, salary, manager_id, office_location, department_assignment, performance_rating) VALUES ('Robert', 'Analyst', 'David', 'EMP003', 'robert.analyst@company.com', '+1-555-1003', 2, 3, '2020-06-10', true, 'ACTIVE', 65000.00, 2, 'Finance Building - Floor 5', 'Financial Analysis', 4.2);
INSERT INTO employee_profiles (first_name, last_name, middle_name, employee_code, email_address, phone_number, unit_id, role_id, hire_date, is_active, employment_status, salary, manager_id, office_location, department_assignment, performance_rating) VALUES ('Sarah', 'Tech', 'Elizabeth', 'EMP004', 'sarah.tech@company.com', '+1-555-1004', 4, 6, '2017-09-01', true, 'ACTIVE', 120000.00, 1, 'IT Center - Floor 3', 'Infrastructure', 4.6);
INSERT INTO employee_profiles (first_name, last_name, middle_name, employee_code, email_address, phone_number, unit_id, role_id, hire_date, is_active, employment_status, salary, manager_id, office_location, department_assignment, performance_rating) VALUES ('Michael', 'HR', 'James', 'EMP005', 'michael.hr@company.com', '+1-555-1005', 3, 4, '2019-02-15', true, 'ACTIVE', 88000.00, 1, 'HR Building - Floor 2', 'Human Resources', 4.3);