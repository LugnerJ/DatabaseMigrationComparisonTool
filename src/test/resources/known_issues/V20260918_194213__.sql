DROP TABLE IF EXISTS user_activity_logs CASCADE;
DROP TABLE IF EXISTS user_sessions CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_permissions CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS roles CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_viewer;

CREATE TABLE roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(128) NOT NULL UNIQUE,
  role_description TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  location VARCHAR(255),
  budget NUMERIC(15, 2),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(128) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  first_name VARCHAR(128),
  last_name VARCHAR(128),
  department_id INTEGER REFERENCES departments(department_id),
  is_active BOOLEAN DEFAULT TRUE,
  last_login TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_roles (
  user_role_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  role_id INTEGER NOT NULL REFERENCES roles(role_id),
  assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(user_id, role_id)
);

CREATE TABLE role_permissions (
  role_permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES roles(role_id),
  permission_name VARCHAR(255) NOT NULL,
  permission_description TEXT,
  is_granted BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_id, permission_name)
);

CREATE TABLE user_permissions (
  user_permission_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  permission_name VARCHAR(255) NOT NULL,
  permission_scope VARCHAR(128),
  is_granted BOOLEAN DEFAULT TRUE,
  expires_at TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(user_id, permission_name, permission_scope)
);

CREATE TABLE user_sessions (
  session_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  session_token VARCHAR(512) NOT NULL UNIQUE,
  ip_address VARCHAR(45),
  user_agent VARCHAR(512),
  login_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  last_activity TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  logout_timestamp TIMESTAMP WITH TIME ZONE,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_activity_logs (
  activity_id BIGSERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(user_id),
  session_id INTEGER REFERENCES user_sessions(session_id),
  activity_type VARCHAR(128),
  activity_description TEXT,
  resource_type VARCHAR(128),
  resource_id INTEGER,
  status_code INTEGER,
  timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT activity_timestamp_check CHECK (timestamp <= CURRENT_TIMESTAMP)
);

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_department_id ON users(department_id);
CREATE INDEX idx_user_roles_user_id ON user_roles(user_id);
CREATE INDEX idx_user_roles_role_id ON user_roles(role_id);
CREATE INDEX idx_role_permissions_role_id ON role_permissions(role_id);
CREATE INDEX idx_user_permissions_user_id ON user_permissions(user_id);
CREATE INDEX idx_user_sessions_user_id ON user_sessions(user_id);
CREATE INDEX idx_user_sessions_token ON user_sessions(session_token);
CREATE INDEX idx_activity_logs_user_id ON user_activity_logs(user_id);
CREATE INDEX idx_activity_logs_timestamp ON user_activity_logs(timestamp);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO app_admin, app_user, app_viewer;
GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_viewer;

GRANT ALL PRIVILEGES ON roles TO app_admin;
GRANT ALL PRIVILEGES ON departments TO app_admin;
GRANT ALL PRIVILEGES ON users TO app_admin;
GRANT ALL PRIVILEGES ON user_roles TO app_admin;
GRANT ALL PRIVILEGES ON role_permissions TO app_admin;
GRANT ALL PRIVILEGES ON user_permissions TO app_admin;
GRANT ALL PRIVILEGES ON user_sessions TO app_admin;
GRANT ALL PRIVILEGES ON user_activity_logs TO app_admin;

GRANT ALL PRIVILEGES ON roles_role_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON departments_department_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON users_user_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON user_roles_user_role_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON role_permissions_role_permission_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON user_permissions_user_permission_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON user_sessions_session_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON user_activity_logs_activity_id_seq TO app_admin;

GRANT SELECT, INSERT, UPDATE ON roles TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON users TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_roles TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_permissions TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_sessions TO app_user;
GRANT SELECT, INSERT ON user_activity_logs TO app_user;

GRANT SELECT ON roles TO app_viewer;
GRANT SELECT ON departments TO app_viewer;
GRANT SELECT ON users TO app_viewer;
GRANT SELECT ON user_roles TO app_viewer;
GRANT SELECT ON role_permissions TO app_viewer;
GRANT SELECT ON user_permissions TO app_viewer;
GRANT SELECT ON user_sessions TO app_viewer;
GRANT SELECT ON user_activity_logs TO app_viewer;

INSERT INTO roles (role_name, role_description) VALUES ('Administrator', 'Full system access with all permissions') ON CONFLICT DO NOTHING;
INSERT INTO roles (role_name, role_description) VALUES ('Manager', 'Department-level access and reporting capabilities') ON CONFLICT DO NOTHING;
INSERT INTO roles (role_name, role_description) VALUES ('User', 'Standard user with limited access') ON CONFLICT DO NOTHING;
INSERT INTO roles (role_name, role_description) VALUES ('Viewer', 'Read-only access to reports and data') ON CONFLICT DO NOTHING;

INSERT INTO departments (department_name, department_code, location, budget) VALUES ('Executive Leadership', 'EXEC', 'Headquarters', 500000.00) ON CONFLICT DO NOTHING;
INSERT INTO departments (department_name, department_code, location, budget) VALUES ('Information Technology', 'IT', 'Headquarters', 750000.00) ON CONFLICT DO NOTHING;
INSERT INTO departments (department_name, department_code, location, budget) VALUES ('Human Resources', 'HR', 'Headquarters', 400000.00) ON CONFLICT DO NOTHING;
INSERT INTO departments (department_name, department_code, location, budget) VALUES ('Finance', 'FIN', 'Downtown Office', 600000.00) ON CONFLICT DO NOTHING;
INSERT INTO departments (department_name, department_code, location, budget) VALUES ('Operations', 'OPS', 'Regional Hub', 850000.00) ON CONFLICT DO NOTHING;

INSERT INTO users (username, email, first_name, last_name, department_id, is_active) 
SELECT 'admin_user', 'admin@company.local', 'System', 'Administrator', 2, TRUE 
WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'admin_user');

INSERT INTO users (username, email, first_name, last_name, department_id, is_active) 
SELECT 'manager_user', 'manager@company.local', 'John', 'Manager', 1, TRUE 
WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'manager_user');

INSERT INTO users (username, email, first_name, last_name, department_id, is_active) 
SELECT 'regular_user', 'user@company.local', 'Jane', 'User', 3, TRUE 
WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'regular_user');

INSERT INTO users (username, email, first_name, last_name, department_id, is_active) 
SELECT 'viewer_user', 'viewer@company.local', 'Robert', 'Viewer', 4, TRUE 
WHERE NOT EXISTS (SELECT 1 FROM users WHERE username = 'viewer_user');

INSERT INTO role_permissions (role_id, permission_name, permission_description, is_granted) 
SELECT r.role_id, 'create_users', 'Permission to create new users in the system', TRUE 
FROM roles r WHERE r.role_name = 'Administrator' 
AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id = r.role_id AND rp.permission_name = 'create_users');

INSERT INTO role_permissions (role_id, permission_name, permission_description, is_granted) 
SELECT r.role_id, 'edit_users', 'Permission to edit existing user accounts', TRUE 
FROM roles r WHERE r.role_name = 'Administrator' 
AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id = r.role_id AND rp.permission_name = 'edit_users');

INSERT INTO role_permissions (role_id, permission_name, permission_description, is_granted) 
SELECT r.role_id, 'delete_users', 'Permission to delete user accounts from system', TRUE 
FROM roles r WHERE r.role_name = 'Administrator' 
AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id = r.role_id AND rp.permission_name = 'delete_users');

INSERT INTO role_permissions (role_id, permission_name, permission_description, is_granted) 
SELECT r.role_id, 'view_reports', 'Permission to access and view system reports', TRUE 
FROM roles r WHERE r.role_name = 'Manager' 
AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id = r.role_id AND rp.permission_name = 'view_reports');

INSERT INTO role_permissions (role_id, permission_name, permission_description, is_granted) 
SELECT r.role_id, 'view_reports', 'Permission to access and view system reports', TRUE 
FROM roles r WHERE r.role_name = 'Viewer' 
AND NOT EXISTS (SELECT 1 FROM role_permissions rp WHERE rp.role_id = r.role_id AND rp.permission_name = 'view_reports');