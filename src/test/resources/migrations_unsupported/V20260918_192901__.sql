DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS department_employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS roles CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS audit_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(150) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  budget NUMERIC(15, 2) DEFAULT 0.00,
  manager_id INTEGER,
  location VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_archived BOOLEAN DEFAULT FALSE
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2),
  role_id INTEGER NOT NULL REFERENCES roles(role_id) ON DELETE RESTRICT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_login TIMESTAMP,
  employment_status VARCHAR(50) DEFAULT 'ACTIVE'
);

CREATE TABLE department_employees (
  department_employee_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE CASCADE,
  start_date DATE NOT NULL,
  end_date DATE,
  is_primary BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, department_id, start_date)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES roles(role_id) ON DELETE CASCADE,
  permission_name VARCHAR(255) NOT NULL,
  permission_description TEXT,
  resource_type VARCHAR(100),
  action_type VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_granted BOOLEAN DEFAULT TRUE,
  UNIQUE(role_id, permission_name, resource_type, action_type)
);

CREATE TABLE audit_log (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  operation VARCHAR(10) NOT NULL,
  record_id INTEGER,
  old_values JSON,
  new_values JSON,
  changed_by VARCHAR(255),
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent TEXT,
  audit_status VARCHAR(50) DEFAULT 'LOGGED'
);

CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_role_id ON employees(role_id);
CREATE INDEX idx_employees_is_active ON employees(is_active);
CREATE INDEX idx_department_employees_employee_id ON department_employees(employee_id);
CREATE INDEX idx_department_employees_department_id ON department_employees(department_id);
CREATE INDEX idx_user_permissions_role_id ON user_permissions(role_id);
CREATE INDEX idx_user_permissions_permission_name ON user_permissions(permission_name);
CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);
CREATE INDEX idx_audit_log_changed_at ON audit_log(changed_at);
CREATE INDEX idx_audit_log_changed_by ON audit_log(changed_by);
CREATE INDEX idx_departments_is_archived ON departments(is_archived);
CREATE INDEX idx_roles_is_active ON roles(is_active);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO audit_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON roles TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON department_employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT SELECT ON audit_log TO app_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON roles TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_log TO admin_user;

GRANT SELECT ON audit_log TO audit_user;
GRANT SELECT ON roles TO audit_user;
GRANT SELECT ON departments TO audit_user;
GRANT SELECT ON employees TO audit_user;
GRANT SELECT ON user_permissions TO audit_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO audit_user;

INSERT INTO roles (role_name, role_description, is_active) VALUES ('Administrator', 'System Administrator with full access privileges', TRUE);
INSERT INTO roles (role_name, role_description, is_active) VALUES ('Manager', 'Department Manager with supervisory permissions', TRUE);
INSERT INTO roles (role_name, role_description, is_active) VALUES ('Employee', 'Regular employee with standard permissions', TRUE);
INSERT INTO roles (role_name, role_description, is_active) VALUES ('Auditor', 'Audit role for compliance and monitoring', TRUE);

INSERT INTO departments (department_name, department_code, budget, location, is_archived) VALUES ('Human Resources', 'HR', 500000.00, 'Building A Floor 1', FALSE);
INSERT INTO departments (department_name, department_code, budget, location, is_archived) VALUES ('Information Technology', 'IT', 1200000.00, 'Building B Floor 3', FALSE);
INSERT INTO departments (department_name, department_code, budget, location, is_archived) VALUES ('Finance', 'FIN', 800000.00, 'Building A Floor 2', FALSE);
INSERT INTO departments (department_name, department_code, budget, location, is_archived) VALUES ('Operations', 'OPS', 650000.00, 'Building C Floor 1', FALSE);

INSERT INTO user_permissions (role_id, permission_name, permission_description, resource_type, action_type, is_granted) SELECT role_id, 'view_employees', 'Permission to view employee records', 'employee', 'READ', TRUE FROM roles WHERE role_name = 'Manager';
INSERT INTO user_permissions (role_id, permission_name, permission_description, resource_type, action_type, is_granted) SELECT role_id, 'edit_employees', 'Permission to edit employee information', 'employee', 'WRITE', TRUE FROM roles WHERE role_name = 'Manager';
INSERT INTO user_permissions (role_id, permission_name, permission_description, resource_type, action_type, is_granted) SELECT role_id, 'view_departments', 'Permission to view department information', 'department', 'READ', TRUE FROM roles WHERE role_name = 'Employee';
INSERT INTO user_permissions (role_id, permission_name, permission_description, resource_type, action_type, is_granted) SELECT role_id, 'manage_all', 'Full administrative permissions', 'system', 'ADMIN', TRUE FROM roles WHERE role_name = 'Administrator';

ALTER TABLE departments ADD CONSTRAINT fk_department_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id) ON DELETE SET NULL;