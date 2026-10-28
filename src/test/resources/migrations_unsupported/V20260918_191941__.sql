DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS permission_roles CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS system_users CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_developer;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(255) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  last_login TIMESTAMP
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  budget NUMERIC(15, 2) DEFAULT 0.00,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  manager_id INTEGER REFERENCES system_users(user_id) ON DELETE RESTRICT
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL UNIQUE REFERENCES system_users(user_id) ON DELETE CASCADE,
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
  salary NUMERIC(12, 2) NOT NULL,
  hire_date DATE NOT NULL,
  position_title VARCHAR(255) NOT NULL,
  phone_number VARCHAR(20),
  address TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permission_roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT NOT NULL,
  permission_level INTEGER NOT NULL CHECK (permission_level BETWEEN 1 AND 10),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_system_role BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES system_users(user_id) ON DELETE CASCADE,
  role_id INTEGER NOT NULL REFERENCES permission_roles(role_id) ON DELETE CASCADE,
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by INTEGER REFERENCES system_users(user_id) ON DELETE SET NULL,
  expires_at TIMESTAMP,
  UNIQUE(user_id, role_id)
);

CREATE TABLE audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES system_users(user_id) ON DELETE SET NULL,
  action_type VARCHAR(100) NOT NULL,
  table_name VARCHAR(255) NOT NULL,
  record_id INTEGER,
  old_values JSONB,
  new_values JSONB,
  ip_address INET,
  user_agent TEXT,
  timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  status VARCHAR(50) DEFAULT 'completed'
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_user ON employees(user_id);
CREATE INDEX idx_user_permissions_user ON user_permissions(user_id);
CREATE INDEX idx_user_permissions_role ON user_permissions(role_id);
CREATE INDEX idx_audit_logs_user ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp);
CREATE INDEX idx_audit_logs_table_record ON audit_logs(table_name, record_id);
CREATE INDEX idx_departments_manager ON departments(manager_id);
CREATE INDEX idx_system_users_email ON system_users(email);
CREATE INDEX idx_system_users_active ON system_users(is_active);
CREATE INDEX idx_audit_logs_status ON audit_logs(status);

INSERT INTO permission_roles (role_name, description, permission_level, is_system_role) VALUES ('Administrator', 'Full system access with all permissions', 10, TRUE);
INSERT INTO permission_roles (role_name, description, permission_level, is_system_role) VALUES ('Developer', 'Development team member with elevated permissions', 7, TRUE);
INSERT INTO permission_roles (role_name, description, permission_level, is_system_role) VALUES ('Read Only', 'View-only access to system resources', 2, TRUE);
INSERT INTO permission_roles (role_name, description, permission_level, is_system_role) VALUES ('Manager', 'Department manager with moderate permissions', 5, FALSE);
INSERT INTO permission_roles (role_name, description, permission_level, is_system_role) VALUES ('Auditor', 'Access to audit logs and compliance reports', 4, FALSE);

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT USAGE ON SCHEMA public TO app_admin, app_readonly, app_developer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON permission_roles TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin;
GRANT SELECT ON system_users TO app_readonly;
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON permission_roles TO app_readonly;
GRANT SELECT ON user_permissions TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;
GRANT SELECT, INSERT, UPDATE ON system_users TO app_developer;
GRANT SELECT, INSERT, UPDATE ON departments TO app_developer;
GRANT SELECT, INSERT, UPDATE ON employees TO app_developer;
GRANT SELECT, INSERT, UPDATE ON permission_roles TO app_developer;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_developer;
GRANT SELECT, INSERT ON audit_logs TO app_developer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin, app_developer;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_admin, app_developer;