DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_activity_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS permission_categories CASCADE;
DROP TABLE IF EXISTS department_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS user_profiles CASCADE;
DROP TABLE IF EXISTS system_users CASCADE;
DROP USER IF EXISTS app_read_user;
DROP USER IF EXISTS app_write_user;
DROP USER IF EXISTS app_admin_user;
DROP SCHEMA IF EXISTS audit_schema CASCADE;
DROP SCHEMA IF EXISTS user_management_schema CASCADE;

CREATE SCHEMA audit_schema;
CREATE SCHEMA user_management_schema;

CREATE TABLE user_management_schema.system_users (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(128) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  last_login TIMESTAMP,
  password_hash VARCHAR(512) NOT NULL,
  failed_login_attempts INTEGER NOT NULL DEFAULT 0 CHECK (failed_login_attempts >= 0),
  account_locked_until TIMESTAMP
);

CREATE TABLE user_management_schema.user_profiles (
  profile_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL UNIQUE REFERENCES user_management_schema.system_users(user_id) ON DELETE CASCADE,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  phone_number VARCHAR(20),
  address VARCHAR(512),
  city VARCHAR(100),
  country VARCHAR(100),
  postal_code VARCHAR(20),
  bio TEXT,
  profile_picture_url VARCHAR(512),
  timezone VARCHAR(50) DEFAULT 'UTC',
  language_preference VARCHAR(10) DEFAULT 'en',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_management_schema.departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(256) NOT NULL UNIQUE,
  description TEXT,
  parent_department_id INTEGER REFERENCES user_management_schema.departments(department_id) ON DELETE CASCADE,
  budget_allocation NUMERIC(15,2),
  head_user_id INTEGER REFERENCES user_management_schema.system_users(user_id) ON DELETE SET NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE user_management_schema.department_assignments (
  assignment_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES user_management_schema.system_users(user_id) ON DELETE CASCADE,
  department_id INTEGER NOT NULL REFERENCES user_management_schema.departments(department_id) ON DELETE CASCADE,
  position_title VARCHAR(256),
  assignment_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  end_date TIMESTAMP,
  is_primary BOOLEAN NOT NULL DEFAULT FALSE,
  UNIQUE(user_id, department_id)
);

CREATE TABLE user_management_schema.permission_categories (
  category_id SERIAL PRIMARY KEY,
  category_name VARCHAR(128) NOT NULL UNIQUE,
  category_code VARCHAR(50) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_management_schema.user_permissions (
  permission_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES user_management_schema.system_users(user_id) ON DELETE CASCADE,
  category_id INTEGER NOT NULL REFERENCES user_management_schema.permission_categories(category_id) ON DELETE CASCADE,
  permission_code VARCHAR(128) NOT NULL,
  permission_level INTEGER NOT NULL DEFAULT 1 CHECK (permission_level >= 0 AND permission_level <= 10),
  granted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  granted_by_user_id INTEGER REFERENCES user_management_schema.system_users(user_id) ON DELETE SET NULL,
  expiration_date TIMESTAMP,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  UNIQUE(user_id, category_id, permission_code)
);

CREATE TABLE audit_schema.audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(256) NOT NULL,
  operation_type VARCHAR(50) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE', 'SELECT')),
  user_id INTEGER REFERENCES user_management_schema.system_users(user_id) ON DELETE SET NULL,
  record_id INTEGER,
  old_values JSONB,
  new_values JSONB,
  change_reason TEXT,
  ip_address VARCHAR(45),
  user_agent TEXT,
  operation_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  affected_rows INTEGER NOT NULL DEFAULT 1 CHECK (affected_rows > 0)
);

CREATE TABLE audit_schema.user_activity_logs (
  activity_id BIGSERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES user_management_schema.system_users(user_id) ON DELETE CASCADE,
  activity_type VARCHAR(128) NOT NULL,
  activity_description TEXT,
  resource_type VARCHAR(128),
  resource_id INTEGER,
  status VARCHAR(50) DEFAULT 'COMPLETED' CHECK (status IN ('PENDING', 'IN_PROGRESS', 'COMPLETED', 'FAILED', 'CANCELLED')),
  duration_milliseconds INTEGER CHECK (duration_milliseconds >= 0),
  error_message TEXT,
  ip_address VARCHAR(45),
  session_id VARCHAR(256),
  activity_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  metadata JSONB
);

CREATE INDEX idx_system_users_username ON user_management_schema.system_users(username);
CREATE INDEX idx_system_users_email ON user_management_schema.system_users(email);
CREATE INDEX idx_system_users_is_active ON user_management_schema.system_users(is_active);
CREATE INDEX idx_user_profiles_user_id ON user_management_schema.user_profiles(user_id);
CREATE INDEX idx_departments_parent_id ON user_management_schema.departments(parent_department_id);
CREATE INDEX idx_department_assignments_user_id ON user_management_schema.department_assignments(user_id);
CREATE INDEX idx_department_assignments_department_id ON user_management_schema.department_assignments(department_id);
CREATE INDEX idx_user_permissions_user_id ON user_management_schema.user_permissions(user_id);
CREATE INDEX idx_user_permissions_category_id ON user_management_schema.user_permissions(category_id);
CREATE INDEX idx_user_permissions_expiration ON user_management_schema.user_permissions(expiration_date);
CREATE INDEX idx_audit_logs_timestamp ON audit_schema.audit_logs(operation_timestamp);
CREATE INDEX idx_audit_logs_user_id ON audit_schema.audit_logs(user_id);
CREATE INDEX idx_audit_logs_table_name ON audit_schema.audit_logs(table_name);
CREATE INDEX idx_user_activity_logs_timestamp ON audit_schema.user_activity_logs(activity_timestamp);
CREATE INDEX idx_user_activity_logs_user_id ON audit_schema.user_activity_logs(user_id);
CREATE INDEX idx_user_activity_logs_status ON audit_schema.user_activity_logs(status);

CREATE USER app_read_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_write_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA user_management_schema TO app_read_user;
GRANT USAGE ON SCHEMA user_management_schema TO app_write_user;
GRANT USAGE ON SCHEMA user_management_schema TO app_admin_user;
GRANT USAGE ON SCHEMA audit_schema TO app_read_user;
GRANT USAGE ON SCHEMA audit_schema TO app_write_user;
GRANT USAGE ON SCHEMA audit_schema TO app_admin_user;

GRANT SELECT ON ALL TABLES IN SCHEMA user_management_schema TO app_read_user;
GRANT SELECT ON ALL TABLES IN SCHEMA audit_schema TO app_read_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA user_management_schema TO app_write_user;
GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA audit_schema TO app_write_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA user_management_schema TO app_admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA audit_schema TO app_admin_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA user_management_schema TO app_admin_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA audit_schema TO app_admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA user_management_schema TO app_write_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA audit_schema TO app_write_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA user_management_schema TO app_read_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA audit_schema TO app_read_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA user_management_schema GRANT SELECT ON TABLES TO app_read_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA user_management_schema GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO app_write_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA user_management_schema GRANT ALL PRIVILEGES ON TABLES TO app_admin_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA audit_schema GRANT SELECT ON TABLES TO app_read_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA audit_schema GRANT SELECT, INSERT ON TABLES TO app_write_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA audit_schema GRANT ALL PRIVILEGES ON TABLES TO app_admin_user;

INSERT INTO user_management_schema.system_users (username, email, password_hash) VALUES
('admin_user', 'admin@system.local', 'hash_admin_secure_password_bcrypt_format'),
('system_monitor', 'monitor@system.local', 'hash_monitor_secure_password_bcrypt_format');

INSERT INTO user_management_schema.permission_categories (category_name, category_code, description) VALUES
('User Management', 'USER_MGMT', 'Permissions related to user account management and lifecycle'),
('Department Management', 'DEPT_MGMT', 'Permissions for managing departments and organizational structure'),
('Audit Access', 'AUDIT_ACCESS', 'Permissions for accessing audit logs and activity records'),
('System Configuration', 'SYS_CONFIG', 'Permissions for system-wide configuration changes'),
('Report Generation', 'REPORTING', 'Permissions for generating and accessing reports');

INSERT INTO user_management_schema.departments (department_name, description, budget_allocation, is_active) VALUES
('Executive Leadership', 'Top-level executive management department', 500000.00, TRUE),
('Information Technology', 'Technology and infrastructure department', 750000.00, TRUE),
('Human Resources', 'Personnel and organizational management', 300000.00, TRUE),
('Finance', 'Financial planning and accounting', 400000.00, TRUE),
('Operations', 'Business operations and logistics', 600000.00, TRUE);

INSERT INTO user_management_schema.user_permissions (user_id, category_id, permission_code, permission_level, granted_by_user_id) VALUES
(1, 1, 'CREATE_USER', 10, 1),
(1, 1, 'MODIFY_USER', 10, 1),
(1, 1, 'DELETE_USER', 10, 1),
(1, 2, 'MANAGE_DEPARTMENTS', 10, 1),
(1, 3, 'VIEW_AUDIT_LOGS', 10, 1),
(1, 4, 'MODIFY_SYSTEM_CONFIG', 10, 1),
(1, 5, 'GENERATE_REPORTS', 10, 1),
(2, 3, 'VIEW_AUDIT_LOGS', 8, 1),
(2, 5, 'GENERATE_REPORTS', 7, 1);

INSERT INTO user_management_schema.user_profiles (user_id, first_name, last_name, phone_number, timezone) VALUES
(1, 'Administrator', 'System', '+1-555-0001', 'America/New_York'),
(2, 'Monitor', 'System', '+1-555-0002', 'America/New_York');

INSERT INTO user_management_schema.department_assignments (user_id, department_id, position_title, is_primary) VALUES
(1, 1, 'Chief Information Officer', TRUE),
(2, 2, 'System Monitoring Specialist', TRUE);