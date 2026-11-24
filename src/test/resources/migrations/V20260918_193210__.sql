DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS roles CASCADE;
DROP TABLE IF EXISTS user_profiles CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(10) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
  user_id BIGSERIAL PRIMARY KEY,
  username VARCHAR(128) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(512) NOT NULL,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  department_id INTEGER REFERENCES departments(department_id),
  is_active BOOLEAN DEFAULT TRUE,
  last_login TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  deleted_at TIMESTAMP
);

CREATE TABLE user_profiles (
  profile_id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL UNIQUE REFERENCES users(user_id),
  bio TEXT,
  phone_number VARCHAR(20),
  street_address VARCHAR(255),
  city VARCHAR(100),
  state_province VARCHAR(100),
  postal_code VARCHAR(20),
  country VARCHAR(100),
  profile_picture_url VARCHAR(500),
  last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  is_system_role BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(100) NOT NULL UNIQUE,
  permission_description TEXT,
  resource_type VARCHAR(50) NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_roles (
  user_role_id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES users(user_id),
  role_id INTEGER NOT NULL REFERENCES roles(role_id),
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  assigned_by BIGINT REFERENCES users(user_id),
  UNIQUE(user_id, role_id)
);

CREATE TABLE audit_log (
  audit_id BIGSERIAL PRIMARY KEY,
  user_id BIGINT REFERENCES users(user_id),
  action_type VARCHAR(50) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  record_id BIGINT,
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  user_agent TEXT,
  status VARCHAR(20) DEFAULT 'SUCCESS',
  error_message TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  execution_time_ms INTEGER
);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_department_id ON users(department_id);
CREATE INDEX idx_users_is_active ON users(is_active);
CREATE INDEX idx_users_created_at ON users(created_at);
CREATE INDEX idx_user_profiles_user_id ON user_profiles(user_id);
CREATE INDEX idx_user_roles_user_id ON user_roles(user_id);
CREATE INDEX idx_user_roles_role_id ON user_roles(role_id);
CREATE INDEX idx_audit_log_user_id ON audit_log(user_id);
CREATE INDEX idx_audit_log_action_type ON audit_log(action_type);
CREATE INDEX idx_audit_log_created_at ON audit_log(created_at);
CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);

ALTER TABLE users ADD CONSTRAINT check_email_format CHECK (email ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Z|a-z]{2,}$');
ALTER TABLE users ADD CONSTRAINT check_username_length CHECK (LENGTH(username) >= 3 AND LENGTH(username) <= 128);
ALTER TABLE user_profiles ADD CONSTRAINT check_phone_format CHECK (phone_number IS NULL OR phone_number ~* '^[0-9+\-\s()]{7,}$');
ALTER TABLE permissions ADD CONSTRAINT check_permission_name_length CHECK (LENGTH(permission_name) >= 3);
ALTER TABLE roles ADD CONSTRAINT check_role_name_length CHECK (LENGTH(role_name) >= 2);

REVOKE ALL ON departments FROM PUBLIC;
REVOKE ALL ON users FROM PUBLIC;
REVOKE ALL ON user_profiles FROM PUBLIC;
REVOKE ALL ON roles FROM PUBLIC;
REVOKE ALL ON permissions FROM PUBLIC;
REVOKE ALL ON user_roles FROM PUBLIC;
REVOKE ALL ON audit_log FROM PUBLIC;

GRANT SELECT ON departments TO readonly_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT ALL ON departments TO admin_user;

GRANT SELECT ON users TO readonly_user;
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT ALL ON users TO admin_user;

GRANT SELECT ON user_profiles TO readonly_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_user;
GRANT ALL ON user_profiles TO admin_user;

GRANT SELECT ON roles TO readonly_user;
GRANT SELECT ON roles TO app_user;
GRANT ALL ON roles TO admin_user;

GRANT SELECT ON permissions TO readonly_user;
GRANT SELECT ON permissions TO app_user;
GRANT ALL ON permissions TO admin_user;

GRANT SELECT ON user_roles TO readonly_user;
GRANT SELECT, INSERT, UPDATE ON user_roles TO app_user;
GRANT ALL ON user_roles TO admin_user;

GRANT SELECT ON audit_log TO readonly_user;
GRANT SELECT, INSERT ON audit_log TO app_user;
GRANT ALL ON audit_log TO admin_user;

INSERT INTO departments (department_name, department_code) VALUES ('Human Resources', 'HR'), ('Information Technology', 'IT'), ('Finance', 'FIN'), ('Operations', 'OPS'), ('Sales', 'SALES');

INSERT INTO roles (role_name, role_description, is_system_role) VALUES ('Administrator', 'Full system access with all permissions', TRUE), ('Manager', 'Management level access with team oversight', TRUE), ('User', 'Standard user access with limited permissions', TRUE), ('Viewer', 'Read-only access to view data', TRUE), ('Guest', 'Guest level access with minimal permissions', TRUE);

INSERT INTO permissions (permission_name, permission_description, resource_type, action_type) VALUES 
('view_users', 'Permission to view user list and details', 'users', 'read'),
('create_users', 'Permission to create new users', 'users', 'create'),
('edit_users', 'Permission to edit user information', 'users', 'update'),
('delete_users', 'Permission to delete users', 'users', 'delete'),
('view_departments', 'Permission to view departments', 'departments', 'read'),
('manage_departments', 'Permission to manage departments', 'departments', 'write'),
('view_audit_log', 'Permission to view audit logs', 'audit_log', 'read'),
('manage_permissions', 'Permission to manage user permissions', 'permissions', 'write');