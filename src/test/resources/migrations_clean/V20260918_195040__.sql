DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS department_assignments CASCADE;
DROP TABLE IF EXISTS employee_roles CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP USER IF EXISTS app_readonly_user;
DROP USER IF EXISTS app_readwrite_user;
DROP USER IF EXISTS app_admin_user;

CREATE USER app_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(255) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  last_login TIMESTAMP,
  account_status VARCHAR(50) NOT NULL DEFAULT 'active' CHECK (account_status IN ('active', 'inactive', 'suspended', 'pending_verification', 'deleted'))
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  description TEXT,
  location VARCHAR(255),
  budget NUMERIC(15, 2),
  manager_id INTEGER REFERENCES users(user_id) ON UPDATE CASCADE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE employee_roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  access_level INTEGER NOT NULL CHECK (access_level BETWEEN 1 AND 10),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_system_role BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE department_assignments (
  assignment_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(user_id) ON UPDATE CASCADE,
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON UPDATE CASCADE,
  role_id INTEGER NOT NULL REFERENCES employee_roles(role_id) ON UPDATE CASCADE,
  assignment_date DATE NOT NULL DEFAULT CURRENT_DATE,
  end_date DATE,
  is_primary BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(user_id, department_id, role_id)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(user_id) ON UPDATE CASCADE,
  permission_name VARCHAR(255) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  resource_id INTEGER,
  can_read BOOLEAN NOT NULL DEFAULT FALSE,
  can_write BOOLEAN NOT NULL DEFAULT FALSE,
  can_delete BOOLEAN NOT NULL DEFAULT FALSE,
  can_execute BOOLEAN NOT NULL DEFAULT FALSE,
  granted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  granted_by INTEGER REFERENCES users(user_id) ON UPDATE CASCADE,
  expires_at TIMESTAMP,
  is_temporary BOOLEAN NOT NULL DEFAULT FALSE,
  UNIQUE(user_id, permission_name, resource_type, resource_id)
);

CREATE TABLE audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(user_id) ON UPDATE CASCADE,
  action_type VARCHAR(50) NOT NULL CHECK (action_type IN ('CREATE', 'READ', 'UPDATE', 'DELETE', 'LOGIN', 'LOGOUT', 'PERMISSION_GRANT', 'PERMISSION_REVOKE', 'ROLE_ASSIGNMENT', 'ROLE_REVOCATION')),
  table_name VARCHAR(100),
  record_id INTEGER,
  old_values JSONB,
  new_values JSONB,
  ip_address VARCHAR(45),
  user_agent TEXT,
  action_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status VARCHAR(20) NOT NULL DEFAULT 'success' CHECK (status IN ('success', 'failure', 'pending')),
  error_message TEXT,
  duration_ms INTEGER
);

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_active ON users(is_active);
CREATE INDEX idx_users_created_at ON users(created_at);
CREATE INDEX idx_departments_manager ON departments(manager_id);
CREATE INDEX idx_departments_active ON departments(is_active);
CREATE INDEX idx_department_assignments_user ON department_assignments(user_id);
CREATE INDEX idx_department_assignments_department ON department_assignments(department_id);
CREATE INDEX idx_department_assignments_role ON department_assignments(role_id);
CREATE INDEX idx_department_assignments_date ON department_assignments(assignment_date);
CREATE INDEX idx_user_permissions_user ON user_permissions(user_id);
CREATE INDEX idx_user_permissions_resource ON user_permissions(resource_type, resource_id);
CREATE INDEX idx_user_permissions_expires ON user_permissions(expires_at);
CREATE INDEX idx_audit_logs_user ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_action ON audit_logs(action_type);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(action_timestamp);

GRANT USAGE ON SCHEMA public TO app_readonly_user;
GRANT USAGE ON SCHEMA public TO app_readwrite_user;
GRANT USAGE ON SCHEMA public TO app_admin_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly_user;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_readwrite_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readwrite_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin_user;
GRANT USAGE, SELECT, UPDATE ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;

REVOKE DELETE ON users FROM app_readwrite_user;
REVOKE DELETE ON departments FROM app_readwrite_user;
REVOKE DELETE ON employee_roles FROM app_readwrite_user;

INSERT INTO users (username, email, first_name, last_name, account_status) VALUES
('system_admin', 'admin@company.com', 'System', 'Administrator', 'active'),
('john_doe', 'john.doe@company.com', 'John', 'Doe', 'active'),
('jane_smith', 'jane.smith@company.com', 'Jane', 'Smith', 'active');

INSERT INTO employee_roles (role_name, role_description, access_level, is_system_role) VALUES
('Super Administrator', 'Full system access', 10, TRUE),
('Department Manager', 'Manage department and staff', 7, TRUE),
('Team Lead', 'Manage team members', 5, FALSE),
('Senior Developer', 'Develop and review code', 6, FALSE),
('Junior Developer', 'Develop code under supervision', 3, FALSE),
('Analyst', 'Analyze data and prepare reports', 4, FALSE),
('Viewer', 'Read-only access', 1, TRUE);

INSERT INTO departments (department_name, department_code, description, location, budget, manager_id, is_active) VALUES
('Engineering', 'ENG', 'Software development team', 'Building A', 500000.00, 1, TRUE),
('Human Resources', 'HR', 'Human resources management', 'Building B', 150000.00, 2, TRUE),
('Finance', 'FIN', 'Financial operations', 'Building C', 200000.00, 3, TRUE);