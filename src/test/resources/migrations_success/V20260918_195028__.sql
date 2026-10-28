DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS role_permissions;
DROP TABLE IF EXISTS permissions;
DROP TABLE IF EXISTS roles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE TABLE organizations (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  description TEXT,
  status VARCHAR(50) DEFAULT 'active',
  country VARCHAR(100),
  city VARCHAR(100),
  postal_code VARCHAR(20),
  email VARCHAR(255),
  phone VARCHAR(20),
  website VARCHAR(255),
  tax_id VARCHAR(50),
  employee_count INTEGER,
  founded_year INTEGER,
  industry VARCHAR(100),
  revenue NUMERIC(15, 2)
);

CREATE TABLE departments (
  id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(id),
  name VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  description TEXT,
  budget NUMERIC(12, 2),
  manager_id INTEGER,
  location VARCHAR(255),
  status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(id),
  department_id INTEGER REFERENCES departments(id),
  username VARCHAR(255) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  password_hash VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_login TIMESTAMP,
  status VARCHAR(50) DEFAULT 'active',
  phone VARCHAR(20),
  job_title VARCHAR(100),
  employment_date DATE,
  termination_date DATE,
  is_verified BOOLEAN DEFAULT false,
  two_factor_enabled BOOLEAN DEFAULT false,
  failed_login_attempts INTEGER DEFAULT 0,
  locked_until TIMESTAMP
);

CREATE TABLE roles (
  id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(id),
  name VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  description TEXT,
  status VARCHAR(50) DEFAULT 'active',
  priority INTEGER DEFAULT 0,
  is_system_role BOOLEAN DEFAULT false
);

CREATE TABLE permissions (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  description TEXT,
  resource VARCHAR(100),
  action VARCHAR(100),
  status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE role_permissions (
  id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES roles(id),
  permission_id INTEGER NOT NULL REFERENCES permissions(id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by INTEGER REFERENCES users(id)
);

CREATE TABLE user_roles (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id),
  role_id INTEGER NOT NULL REFERENCES roles(id),
  organization_id INTEGER NOT NULL REFERENCES organizations(id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  assigned_by INTEGER REFERENCES users(id),
  expires_at TIMESTAMP
);

CREATE TABLE audit_logs (
  id SERIAL PRIMARY KEY,
  organization_id INTEGER NOT NULL REFERENCES organizations(id),
  user_id INTEGER REFERENCES users(id),
  action VARCHAR(255) NOT NULL,
  resource_type VARCHAR(100),
  resource_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  user_agent TEXT,
  status VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  description TEXT,
  severity VARCHAR(50) DEFAULT 'info',
  error_message TEXT
);

CREATE INDEX idx_organizations_status ON organizations(status);
CREATE INDEX idx_organizations_created_at ON organizations(created_at);
CREATE INDEX idx_departments_organization_id ON departments(organization_id);
CREATE INDEX idx_departments_manager_id ON departments(manager_id);
CREATE INDEX idx_users_organization_id ON users(organization_id);
CREATE INDEX idx_users_department_id ON users(department_id);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_status ON users(status);
CREATE INDEX idx_users_created_at ON users(created_at);
CREATE INDEX idx_roles_organization_id ON roles(organization_id);
CREATE INDEX idx_role_permissions_role_id ON role_permissions(role_id);
CREATE INDEX idx_role_permissions_permission_id ON role_permissions(permission_id);
CREATE INDEX idx_user_roles_user_id ON user_roles(user_id);
CREATE INDEX idx_user_roles_role_id ON user_roles(role_id);
CREATE INDEX idx_user_roles_organization_id ON user_roles(organization_id);
CREATE INDEX idx_audit_logs_organization_id ON audit_logs(organization_id);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at);
CREATE INDEX idx_audit_logs_resource_type ON audit_logs(resource_type);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE organizations TO app_admin;
GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE roles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE role_permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_roles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;

GRANT ALL PRIVILEGES ON SEQUENCE organizations_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE departments_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE users_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE roles_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE permissions_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE role_permissions_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_roles_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_id_seq TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE users TO app_user;
GRANT SELECT ON TABLE roles TO app_user;
GRANT SELECT ON TABLE permissions TO app_user;
GRANT SELECT ON TABLE role_permissions TO app_user;
GRANT SELECT ON TABLE user_roles TO app_user;
GRANT INSERT ON TABLE audit_logs TO app_user;

GRANT USAGE ON SEQUENCE organizations_id_seq TO app_user;
GRANT USAGE ON SEQUENCE departments_id_seq TO app_user;
GRANT USAGE ON SEQUENCE users_id_seq TO app_user;
GRANT USAGE ON SEQUENCE audit_logs_id_seq TO app_user;

GRANT SELECT ON TABLE organizations TO app_readonly;
GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE users TO app_readonly;
GRANT SELECT ON TABLE roles TO app_readonly;
GRANT SELECT ON TABLE permissions TO app_readonly;
GRANT SELECT ON TABLE role_permissions TO app_readonly;
GRANT SELECT ON TABLE user_roles TO app_readonly;
GRANT SELECT ON TABLE audit_logs TO app_readonly;

GRANT USAGE ON SEQUENCE organizations_id_seq TO app_readonly;
GRANT USAGE ON SEQUENCE departments_id_seq TO app_readonly;
GRANT USAGE ON SEQUENCE users_id_seq TO app_readonly;
GRANT USAGE ON SEQUENCE roles_id_seq TO app_readonly;
GRANT USAGE ON SEQUENCE permissions_id_seq TO app_readonly;
GRANT USAGE ON SEQUENCE role_permissions_id_seq TO app_readonly;
GRANT USAGE ON SEQUENCE user_roles_id_seq TO app_readonly;
GRANT USAGE ON SEQUENCE audit_logs_id_seq TO app_readonly;