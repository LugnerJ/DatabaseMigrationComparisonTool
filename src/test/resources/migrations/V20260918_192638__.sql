DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS department_assignments CASCADE;
DROP TABLE IF EXISTS project_members CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_developer;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH NOLOGIN;
CREATE ROLE app_developer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT app_readonly TO app_user;
GRANT app_readonly TO app_developer;

CREATE TABLE users (
  user_id BIGSERIAL PRIMARY KEY,
  username VARCHAR(128) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  full_name VARCHAR(255) NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_login TIMESTAMP,
  password_hash VARCHAR(512) NOT NULL,
  account_status VARCHAR(50) DEFAULT 'active',
  CONSTRAINT email_format CHECK (email LIKE '%@%.%')
);

CREATE TABLE departments (
  department_id BIGSERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  description TEXT,
  budget NUMERIC(15, 2) DEFAULT 0.00,
  manager_id BIGINT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
  project_id BIGSERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  department_id BIGINT NOT NULL REFERENCES departments(department_id),
  start_date DATE,
  end_date DATE,
  status VARCHAR(50) DEFAULT 'planning',
  budget NUMERIC(15, 2) DEFAULT 0.00,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  created_by BIGINT REFERENCES users(user_id)
);

CREATE TABLE project_members (
  project_member_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES projects(project_id),
  user_id BIGINT NOT NULL REFERENCES users(user_id),
  role VARCHAR(100) NOT NULL DEFAULT 'contributor',
  joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  hours_allocated NUMERIC(10, 2) DEFAULT 0.00,
  is_lead BOOLEAN DEFAULT FALSE,
  UNIQUE(project_id, user_id)
);

CREATE TABLE department_assignments (
  assignment_id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES users(user_id),
  department_id BIGINT NOT NULL REFERENCES departments(department_id),
  position_title VARCHAR(255) NOT NULL,
  assignment_date DATE DEFAULT CURRENT_DATE,
  end_date DATE,
  is_primary BOOLEAN DEFAULT TRUE,
  salary NUMERIC(12, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(user_id, department_id)
);

CREATE TABLE user_permissions (
  permission_id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES users(user_id),
  resource_type VARCHAR(100) NOT NULL,
  resource_id BIGINT,
  permission_level VARCHAR(50) NOT NULL DEFAULT 'read',
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by BIGINT REFERENCES users(user_id),
  expires_at TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  UNIQUE(user_id, resource_type, resource_id)
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  user_id BIGINT REFERENCES users(user_id),
  action VARCHAR(255) NOT NULL,
  table_name VARCHAR(128) NOT NULL,
  record_id BIGINT,
  old_values JSONB,
  new_values JSONB,
  timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address INET,
  user_agent VARCHAR(512)
);

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_is_active ON users(is_active);
CREATE INDEX idx_departments_code ON departments(department_code);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_members_project ON project_members(project_id);
CREATE INDEX idx_project_members_user ON project_members(user_id);
CREATE INDEX idx_department_assignments_user ON department_assignments(user_id);
CREATE INDEX idx_department_assignments_department ON department_assignments(department_id);
CREATE INDEX idx_user_permissions_user ON user_permissions(user_id);
CREATE INDEX idx_user_permissions_resource ON user_permissions(resource_type, resource_id);
CREATE INDEX idx_audit_logs_user ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp DESC);

ALTER TABLE departments ADD CONSTRAINT fk_department_manager FOREIGN KEY (manager_id) REFERENCES users(user_id);

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_developer, app_readonly;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON users, departments, projects, project_members, department_assignments, user_permissions TO app_developer;
GRANT SELECT ON users, departments, projects, project_members, department_assignments TO app_readonly;
GRANT SELECT ON users, departments, projects, project_members, department_assignments, user_permissions TO app_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_developer, app_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_developer;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;

INSERT INTO users (username, email, full_name, password_hash) VALUES 
  ('admin_user', 'admin@company.com', 'Administrator User', 'hashed_password_admin_12345'),
  ('john_dev', 'john.developer@company.com', 'John Developer', 'hashed_password_john_12345'),
  ('jane_manager', 'jane.manager@company.com', 'Jane Manager', 'hashed_password_jane_12345');

INSERT INTO departments (department_name, department_code, description, manager_id) VALUES 
  ('Engineering', 'ENG', 'Software Engineering Department', 1),
  ('Sales', 'SAL', 'Sales and Business Development', 3),
  ('Operations', 'OPS', 'Operations and Support', NULL);

INSERT INTO projects (project_name, project_code, description, department_id, start_date, status, created_by) VALUES 
  ('Mobile App Development', 'MOBILE-2024', 'Development of new mobile application', 1, CURRENT_DATE, 'active', 1),
  ('CRM System Implementation', 'CRM-2024', 'Customer Relationship Management System', 2, CURRENT_DATE, 'planning', 1);

INSERT INTO project_members (project_id, user_id, role, is_lead, hours_allocated) VALUES 
  (1, 2, 'developer', FALSE, 40.00),
  (1, 1, 'architect', TRUE, 20.00),
  (2, 3, 'project_manager', TRUE, 35.00);

INSERT INTO department_assignments (user_id, department_id, position_title, salary) VALUES 
  (1, 1, 'Lead Engineer', 120000.00),
  (2, 1, 'Junior Developer', 75000.00),
  (3, 2, 'Sales Manager', 95000.00);

INSERT INTO user_permissions (user_id, resource_type, resource_id, permission_level, granted_by) VALUES 
  (1, 'project', 1, 'admin', 1),
  (2, 'project', 1, 'write', 1),
  (3, 'project', 2, 'admin', 1);

REVOKE CREATE ON SCHEMA public FROM public;
GRANT CREATE ON SCHEMA public TO app_admin;

INSERT INTO audit_logs (user_id, action, table_name, record_id, new_values) VALUES 
  (1, 'INITIAL_SETUP', 'users', 1, '{"username": "admin_user", "email": "admin@company.com"}'),
  (1, 'INITIAL_SETUP', 'departments', 1, '{"department_name": "Engineering", "department_code": "ENG"}'),
  (1, 'INITIAL_SETUP', 'projects', 1, '{"project_name": "Mobile App Development", "project_code": "MOBILE-2024"}');