DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_hierarchy CASCADE;
DROP TABLE IF EXISTS department_budgets CASCADE;
DROP TABLE IF EXISTS employee_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS reporting_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(255) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  last_login TIMESTAMP,
  account_status VARCHAR(50) DEFAULT 'pending' CHECK (account_status IN ('pending', 'active', 'suspended', 'deactivated')),
  profile_data TEXT,
  verification_token VARCHAR(500),
  password_hash VARCHAR(500)
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(user_id) ON DELETE RESTRICT,
  first_name VARCHAR(255) NOT NULL,
  last_name VARCHAR(255) NOT NULL,
  middle_name VARCHAR(255),
  date_of_birth DATE,
  hire_date DATE NOT NULL,
  employee_code VARCHAR(50) UNIQUE NOT NULL,
  ssn_encrypted VARCHAR(500),
  phone_number VARCHAR(20),
  address_street VARCHAR(500),
  address_city VARCHAR(255),
  address_state VARCHAR(100),
  address_zip VARCHAR(20),
  address_country VARCHAR(100),
  employment_status VARCHAR(50) DEFAULT 'active' CHECK (employment_status IN ('active', 'on_leave', 'terminated', 'retired')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) UNIQUE NOT NULL,
  description TEXT,
  manager_id INTEGER REFERENCES employees(employee_id) ON DELETE SET NULL,
  budget_allocation DECIMAL(15, 2),
  fiscal_year INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
  position_title VARCHAR(255) NOT NULL,
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  is_primary BOOLEAN DEFAULT FALSE,
  salary DECIMAL(15, 2),
  salary_currency VARCHAR(3) DEFAULT 'USD',
  assignment_status VARCHAR(50) DEFAULT 'active' CHECK (assignment_status IN ('active', 'pending', 'completed', 'paused')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budgets (
  budget_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
  fiscal_year INTEGER NOT NULL,
  total_budget DECIMAL(15, 2) NOT NULL,
  allocated_amount DECIMAL(15, 2) DEFAULT 0,
  spent_amount DECIMAL(15, 2) DEFAULT 0,
  remaining_amount DECIMAL(15, 2) DEFAULT 0,
  budget_status VARCHAR(50) DEFAULT 'draft' CHECK (budget_status IN ('draft', 'submitted', 'approved', 'executed', 'closed')),
  approved_by INTEGER REFERENCES users(user_id) ON DELETE SET NULL,
  approval_date TIMESTAMP,
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(department_id, fiscal_year)
);

CREATE TABLE role_hierarchy (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(255) NOT NULL UNIQUE,
  role_code VARCHAR(50) UNIQUE NOT NULL,
  role_description TEXT,
  parent_role_id INTEGER REFERENCES role_hierarchy(role_id) ON DELETE SET NULL,
  permission_level INTEGER DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_system_role BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(user_id) ON DELETE RESTRICT,
  role_id INTEGER NOT NULL REFERENCES role_hierarchy(role_id) ON DELETE RESTRICT,
  resource_type VARCHAR(255) NOT NULL,
  resource_id INTEGER,
  can_read BOOLEAN DEFAULT FALSE,
  can_write BOOLEAN DEFAULT FALSE,
  can_delete BOOLEAN DEFAULT FALSE,
  can_execute BOOLEAN DEFAULT FALSE,
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by INTEGER REFERENCES users(user_id) ON DELETE SET NULL,
  expires_at TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  revocation_reason TEXT,
  revoked_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(user_id, role_id, resource_type, resource_id)
);

CREATE TABLE audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(user_id) ON DELETE SET NULL,
  action_type VARCHAR(100) NOT NULL,
  table_name VARCHAR(255),
  record_id INTEGER,
  old_values JSONB,
  new_values JSONB,
  ip_address VARCHAR(45),
  user_agent TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  query_text TEXT,
  error_message TEXT,
  transaction_id VARCHAR(255),
  session_id VARCHAR(255),
  duration_ms INTEGER,
  rows_affected INTEGER,
  status VARCHAR(50) DEFAULT 'success' CHECK (status IN ('success', 'failure', 'partial'))
);

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_created_at ON users(created_at);
CREATE INDEX idx_users_account_status ON users(account_status);
CREATE INDEX idx_employees_user_id ON employees(user_id);
CREATE INDEX idx_employees_employee_code ON employees(employee_code);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_departments_manager_id ON departments(manager_id);
CREATE INDEX idx_assignments_employee_id ON employee_assignments(employee_id);
CREATE INDEX idx_assignments_department_id ON employee_assignments(department_id);
CREATE INDEX idx_assignments_status ON employee_assignments(assignment_status);
CREATE INDEX idx_budgets_department_id ON department_budgets(department_id);
CREATE INDEX idx_budgets_fiscal_year ON department_budgets(fiscal_year);
CREATE INDEX idx_budgets_status ON department_budgets(budget_status);
CREATE INDEX idx_permissions_user_id ON user_permissions(user_id);
CREATE INDEX idx_permissions_role_id ON user_permissions(role_id);
CREATE INDEX idx_permissions_resource ON user_permissions(resource_type, resource_id);
CREATE INDEX idx_permissions_active ON user_permissions(is_active, expires_at);
CREATE INDEX idx_audit_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_action_type ON audit_logs(action_type);
CREATE INDEX idx_audit_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_audit_transaction ON audit_logs(transaction_id);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT SELECT, INSERT, UPDATE ON users, employees, departments, employee_assignments TO app_user;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq, employees_employee_id_seq TO app_user;

GRANT CONNECT ON DATABASE postgres TO reporting_user;
GRANT USAGE ON SCHEMA public TO reporting_user;
GRANT SELECT ON users, employees, departments, employee_assignments, department_budgets, audit_logs, user_permissions, role_hierarchy TO reporting_user;

GRANT CONNECT ON DATABASE postgres TO admin_user;
GRANT USAGE ON SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

INSERT INTO role_hierarchy (role_name, role_code, role_description, permission_level, is_system_role) VALUES
  ('system_admin', 'SYS_ADMIN', 'System Administrator with full access', 100, TRUE),
  ('department_manager', 'DEPT_MGR', 'Department Manager with departmental access', 50, TRUE),
  ('employee', 'EMP', 'Regular Employee with limited access', 10, TRUE),
  ('guest', 'GUEST', 'Guest User with read-only access', 1, TRUE),
  ('budget_officer', 'BUDGET_OFF', 'Budget Officer with budget management rights', 60, TRUE),
  ('hr_specialist', 'HR_SPEC', 'HR Specialist with human resources access', 55, TRUE);

ALTER TABLE role_hierarchy ADD CONSTRAINT chk_permission_level CHECK (permission_level >= 0 AND permission_level <= 100);
ALTER TABLE department_budgets ADD CONSTRAINT chk_budget_amounts CHECK (total_budget > 0 AND allocated_amount >= 0 AND spent_amount >= 0);
ALTER TABLE employee_assignments ADD CONSTRAINT chk_assignment_dates CHECK (assignment_end_date IS NULL OR assignment_end_date >= assignment_start_date);
ALTER TABLE employees ADD CONSTRAINT chk_hire_date CHECK (hire_date <= CURRENT_DATE);