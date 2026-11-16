DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS department_resources CASCADE;
DROP TABLE IF EXISTS employee_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS system_users CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(255) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_login TIMESTAMP,
  account_status VARCHAR(50) DEFAULT 'active' CHECK (account_status IN ('active', 'inactive', 'suspended', 'archived')),
  user_role VARCHAR(50) NOT NULL DEFAULT 'user' CHECK (user_role IN ('admin', 'moderator', 'user', 'guest', 'analyst'))
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  budget_allocation NUMERIC(15, 2) DEFAULT 0.00 CHECK (budget_allocation >= 0),
  head_of_department VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  cost_center_code VARCHAR(20) UNIQUE,
  parent_department_id INTEGER REFERENCES departments(department_id) ON DELETE RESTRICT
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  system_user_id INTEGER NOT NULL UNIQUE REFERENCES system_users(user_id) ON DELETE RESTRICT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
  employee_code VARCHAR(50) NOT NULL UNIQUE,
  position_title VARCHAR(255) NOT NULL,
  salary NUMERIC(15, 2) CHECK (salary > 0),
  hire_date DATE NOT NULL,
  termination_date DATE,
  employment_status VARCHAR(50) DEFAULT 'active' CHECK (employment_status IN ('active', 'on_leave', 'terminated', 'retired', 'suspended')),
  manager_id INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
  office_location VARCHAR(255),
  phone_number VARCHAR(20),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  assignment_type VARCHAR(100) NOT NULL,
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  assignment_hours_per_week NUMERIC(5, 2) DEFAULT 40.00 CHECK (assignment_hours_per_week > 0 AND assignment_hours_per_week <= 168),
  assignment_description TEXT,
  assignment_priority VARCHAR(50) DEFAULT 'normal' CHECK (assignment_priority IN ('low', 'normal', 'high', 'critical')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_current BOOLEAN DEFAULT TRUE
);

CREATE TABLE department_resources (
  resource_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
  resource_name VARCHAR(255) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  quantity_allocated INTEGER DEFAULT 1 CHECK (quantity_allocated > 0),
  quantity_available INTEGER DEFAULT 1 CHECK (quantity_available >= 0),
  unit_cost NUMERIC(15, 2) DEFAULT 0.00 CHECK (unit_cost >= 0),
  acquisition_date DATE,
  depreciation_value NUMERIC(15, 2),
  resource_status VARCHAR(50) DEFAULT 'active' CHECK (resource_status IN ('active', 'inactive', 'damaged', 'retired', 'maintenance')),
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES system_users(user_id) ON DELETE CASCADE,
  permission_type VARCHAR(255) NOT NULL,
  permission_scope VARCHAR(255) DEFAULT 'general',
  resource_type VARCHAR(100),
  resource_id INTEGER,
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by INTEGER REFERENCES system_users(user_id) ON DELETE SET NULL,
  revoked_at TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  permission_level VARCHAR(50) DEFAULT 'read' CHECK (permission_level IN ('read', 'write', 'delete', 'admin', 'execute', 'approve'))
);

CREATE TABLE audit_logs (
  log_id SERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES system_users(user_id) ON DELETE SET NULL,
  action_type VARCHAR(255) NOT NULL,
  table_name VARCHAR(255) NOT NULL,
  record_id INTEGER,
  old_value TEXT,
  new_value TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255),
  action_status VARCHAR(50) DEFAULT 'success' CHECK (action_status IN ('success', 'failure', 'pending', 'cancelled')),
  error_message TEXT,
  affected_rows INTEGER DEFAULT 1
);

CREATE INDEX idx_system_users_username ON system_users(username);
CREATE INDEX idx_system_users_email ON system_users(email);
CREATE INDEX idx_system_users_user_role ON system_users(user_role);
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_employee_assignments_employee_id ON employee_assignments(employee_id);
CREATE INDEX idx_employee_assignments_is_current ON employee_assignments(is_current);
CREATE INDEX idx_department_resources_department_id ON department_resources(department_id);
CREATE INDEX idx_department_resources_resource_status ON department_resources(resource_status);
CREATE INDEX idx_user_permissions_user_id ON user_permissions(user_id);
CREATE INDEX idx_user_permissions_permission_type ON user_permissions(permission_type);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_action_timestamp ON audit_logs(action_timestamp);

GRANT USAGE ON SCHEMA public TO app_admin, data_analyst, app_readonly;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO data_analyst, app_readonly;
REVOKE INSERT, UPDATE, DELETE ON audit_logs FROM data_analyst, app_readonly;