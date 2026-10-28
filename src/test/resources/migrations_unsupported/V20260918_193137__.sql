DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS department_budgets CASCADE;
DROP TABLE IF EXISTS employee_salaries CASCADE;
DROP TABLE IF EXISTS company_departments CASCADE;
DROP TABLE IF EXISTS system_users CASCADE;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_readwrite;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(255) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  first_name VARCHAR(128) NOT NULL,
  last_name VARCHAR(128) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  last_login TIMESTAMP,
  login_count INTEGER DEFAULT 0,
  failed_login_attempts INTEGER DEFAULT 0
);

CREATE TABLE company_departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  description TEXT,
  manager_id INTEGER REFERENCES system_users(user_id),
  budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_salaries (
  salary_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES system_users(user_id),
  department_id INTEGER NOT NULL REFERENCES company_departments(department_id),
  base_salary NUMERIC(12, 2) NOT NULL,
  bonus_amount NUMERIC(12, 2) DEFAULT 0.00,
  tax_deduction NUMERIC(12, 2) DEFAULT 0.00,
  net_salary NUMERIC(12, 2) GENERATED ALWAYS AS (base_salary + bonus_amount - tax_deduction) STORED,
  salary_currency VARCHAR(3) DEFAULT 'USD',
  payment_frequency VARCHAR(50) DEFAULT 'MONTHLY',
  effective_date DATE NOT NULL,
  end_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT salary_positive CHECK (base_salary > 0)
);

CREATE TABLE department_budgets (
  budget_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES company_departments(department_id),
  fiscal_year INTEGER NOT NULL,
  total_budget NUMERIC(15, 2) NOT NULL,
  spent_amount NUMERIC(15, 2) DEFAULT 0.00,
  remaining_budget NUMERIC(15, 2) GENERATED ALWAYS AS (total_budget - spent_amount) STORED,
  budget_status VARCHAR(50) DEFAULT 'ACTIVE',
  approval_status VARCHAR(50) DEFAULT 'PENDING',
  approved_by INTEGER REFERENCES system_users(user_id),
  approved_date TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(department_id, fiscal_year),
  CONSTRAINT budget_positive CHECK (total_budget > 0 AND spent_amount >= 0)
);

CREATE TABLE role_assignments (
  assignment_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES system_users(user_id),
  role_name VARCHAR(128) NOT NULL,
  role_description TEXT,
  assigned_by INTEGER REFERENCES system_users(user_id),
  assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expiration_date TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES system_users(user_id),
  resource_name VARCHAR(255) NOT NULL,
  permission_type VARCHAR(128) NOT NULL,
  permission_level VARCHAR(50) DEFAULT 'READ',
  granted_by INTEGER REFERENCES system_users(user_id),
  grant_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  revoke_date TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(user_id, resource_name, permission_type)
);

CREATE TABLE audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES system_users(user_id),
  action_type VARCHAR(128) NOT NULL,
  resource_type VARCHAR(128) NOT NULL,
  resource_id INTEGER,
  resource_identifier VARCHAR(255),
  old_values TEXT,
  new_values TEXT,
  change_description TEXT,
  ip_address VARCHAR(45),
  user_agent TEXT,
  request_id VARCHAR(255),
  status_code INTEGER,
  execution_time_ms INTEGER,
  error_message TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_system_users_email ON system_users(email);
CREATE INDEX idx_system_users_username ON system_users(username);
CREATE INDEX idx_system_users_is_active ON system_users(is_active);
CREATE INDEX idx_company_departments_manager ON company_departments(manager_id);
CREATE INDEX idx_company_departments_is_active ON company_departments(is_active);
CREATE INDEX idx_employee_salaries_user_id ON employee_salaries(user_id);
CREATE INDEX idx_employee_salaries_department_id ON employee_salaries(department_id);
CREATE INDEX idx_employee_salaries_effective_date ON employee_salaries(effective_date);
CREATE INDEX idx_department_budgets_department_id ON department_budgets(department_id);
CREATE INDEX idx_department_budgets_fiscal_year ON department_budgets(fiscal_year);
CREATE INDEX idx_department_budgets_status ON department_budgets(budget_status);
CREATE INDEX idx_role_assignments_user_id ON role_assignments(user_id);
CREATE INDEX idx_role_assignments_is_active ON role_assignments(is_active);
CREATE INDEX idx_user_permissions_user_id ON user_permissions(user_id);
CREATE INDEX idx_user_permissions_resource_name ON user_permissions(resource_name);
CREATE INDEX idx_user_permissions_is_active ON user_permissions(is_active);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_action_type ON audit_logs(action_type);
CREATE INDEX idx_audit_logs_resource_type ON audit_logs(resource_type);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at);

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_readwrite;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_readwrite;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO migration_admin;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_readwrite;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE, SELECT ON SEQUENCES TO migration_admin;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE, SELECT ON SEQUENCES TO app_readwrite;

REVOKE DELETE ON ALL TABLES IN SCHEMA public FROM app_readwrite;
REVOKE TRUNCATE ON ALL TABLES IN SCHEMA public FROM app_readonly;
REVOKE TRUNCATE ON ALL TABLES IN SCHEMA public FROM app_readwrite;

INSERT INTO system_users (username, email, first_name, last_name, is_active, login_count) VALUES ('admin_user', 'admin@company.local', 'Admin', 'User', TRUE, 0);
INSERT INTO system_users (username, email, first_name, last_name, is_active, login_count) VALUES ('data_analyst', 'analyst@company.local', 'Data', 'Analyst', TRUE, 0);
INSERT INTO system_users (username, email, first_name, last_name, is_active, login_count) VALUES ('finance_manager', 'finance@company.local', 'Finance', 'Manager', TRUE, 0);

INSERT INTO company_departments (department_name, department_code, description, manager_id, budget_allocation, is_active) VALUES ('Engineering', 'ENG', 'Software Engineering Department', 1, 500000.00, TRUE);
INSERT INTO company_departments (department_name, department_code, description, manager_id, budget_allocation, is_active) VALUES ('Finance', 'FIN', 'Finance and Accounting Department', 3, 300000.00, TRUE);
INSERT INTO company_departments (department_name, department_code, description, manager_id, budget_allocation, is_active) VALUES ('Human Resources', 'HR', 'Human Resources Department', NULL, 200000.00, TRUE);

INSERT INTO role_assignments (user_id, role_name, role_description, assigned_by, is_active) VALUES (1, 'SYSTEM_ADMIN', 'System Administrator with full privileges', NULL, TRUE);
INSERT INTO role_assignments (user_id, role_name, role_description, assigned_by, is_active) VALUES (2, 'ANALYST', 'Data Analyst with reporting capabilities', 1, TRUE);
INSERT INTO role_assignments (user_id, role_name, role_description, assigned_by, is_active) VALUES (3, 'FINANCE_MANAGER', 'Finance Manager with budget approval rights', 1, TRUE);

INSERT INTO user_permissions (user_id, resource_name, permission_type, permission_level, granted_by, is_active) VALUES (1, 'SYSTEM_CONFIG', 'MANAGE', 'ADMIN', NULL, TRUE);
INSERT INTO user_permissions (user_id, resource_name, permission_type, permission_level, granted_by, is_active) VALUES (1, 'USER_MANAGEMENT', 'MANAGE', 'ADMIN', NULL, TRUE);
INSERT INTO user_permissions (user_id, resource_name, permission_type, permission_level, granted_by, is_active) VALUES (2, 'REPORTS', 'VIEW', 'READ', 1, TRUE);
INSERT INTO user_permissions (user_id, resource_name, permission_type, permission_level, granted_by, is_active) VALUES (2, 'ANALYTICS', 'VIEW', 'READ', 1, TRUE);
INSERT INTO user_permissions (user_id, resource_name, permission_type, permission_level, granted_by, is_active) VALUES (3, 'BUDGET_MANAGEMENT', 'MANAGE', 'WRITE', 1, TRUE);
INSERT INTO user_permissions (user_id, resource_name, permission_type, permission_level, granted_by, is_active) VALUES (3, 'FINANCIAL_REPORTS', 'VIEW', 'READ', 1, TRUE);

COMMIT;