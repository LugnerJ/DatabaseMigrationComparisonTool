DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  budget_allocation DECIMAL(15,2) DEFAULT 0.00,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  hire_date DATE NOT NULL,
  salary DECIMAL(12,2),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(50) NOT NULL UNIQUE,
  description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE,
  budget DECIMAL(15,2),
  status VARCHAR(50) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  role_on_project VARCHAR(100),
  allocation_percentage DECIMAL(5,2) CHECK (allocation_percentage >= 0 AND allocation_percentage <= 100),
  assigned_date DATE DEFAULT CURRENT_DATE,
  removed_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, project_id)
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  role_description TEXT,
  assigned_date DATE DEFAULT CURRENT_DATE,
  removed_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  resource_name VARCHAR(255) NOT NULL,
  permission_type VARCHAR(50) NOT NULL,
  can_create BOOLEAN DEFAULT FALSE,
  can_read BOOLEAN DEFAULT FALSE,
  can_update BOOLEAN DEFAULT FALSE,
  can_delete BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_name, resource_name)
);

CREATE TABLE audit_logs (
  audit_id SERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  record_id INTEGER NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  old_values TEXT,
  new_values TEXT,
  changed_by VARCHAR(255),
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45)
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_project_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_project_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_role_assignments_employee ON role_assignments(employee_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_changed_at ON audit_logs(changed_at);
CREATE INDEX idx_user_permissions_role ON user_permissions(role_name);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;

GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON project_assignments TO readonly_user;
GRANT SELECT ON role_assignments TO readonly_user;
GRANT SELECT ON user_permissions TO readonly_user;
GRANT SELECT ON audit_logs TO readonly_user;

GRANT ALL PRIVILEGES ON departments TO admin_user;
GRANT ALL PRIVILEGES ON employees TO admin_user;
GRANT ALL PRIVILEGES ON projects TO admin_user;
GRANT ALL PRIVILEGES ON project_assignments TO admin_user;
GRANT ALL PRIVILEGES ON role_assignments TO admin_user;
GRANT ALL PRIVILEGES ON user_permissions TO admin_user;
GRANT ALL PRIVILEGES ON audit_logs TO admin_user;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE project_assignments_assignment_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE role_assignments_role_assignment_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_audit_id_seq TO app_user;

GRANT ALL PRIVILEGES ON SEQUENCE departments_department_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE employees_employee_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE projects_project_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE project_assignments_assignment_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE role_assignments_role_assignment_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE user_permissions_permission_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_audit_id_seq TO admin_user;

INSERT INTO departments (department_name, description, budget_allocation) VALUES
  ('Engineering', 'Software and systems engineering department', 500000.00),
  ('Human Resources', 'Human resources and talent management', 200000.00),
  ('Finance', 'Financial planning and analysis', 300000.00);

INSERT INTO user_permissions (role_name, resource_name, permission_type, can_create, can_read, can_update, can_delete) VALUES
  ('admin', 'employees', 'full', TRUE, TRUE, TRUE, TRUE),
  ('admin', 'projects', 'full', TRUE, TRUE, TRUE, TRUE),
  ('manager', 'employees', 'read_write', FALSE, TRUE, TRUE, FALSE),
  ('manager', 'projects', 'read_write', FALSE, TRUE, TRUE, FALSE),
  ('developer', 'projects', 'read_only', FALSE, TRUE, FALSE, FALSE),
  ('developer', 'employees', 'read_only', FALSE, TRUE, FALSE, FALSE);

COMMENT ON TABLE departments IS 'Stores organizational department information';
COMMENT ON TABLE employees IS 'Stores employee records and basic information';
COMMENT ON TABLE projects IS 'Stores project details and metadata';
COMMENT ON TABLE project_assignments IS 'Tracks employee assignments to projects';
COMMENT ON TABLE role_assignments IS 'Tracks roles assigned to employees';
COMMENT ON TABLE user_permissions IS 'Defines permission matrix for roles';
COMMENT ON TABLE audit_logs IS 'Audit trail for all data modifications';