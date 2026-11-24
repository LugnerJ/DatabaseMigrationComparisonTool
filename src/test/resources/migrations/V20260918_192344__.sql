DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_readwrite;
DROP USER IF EXISTS app_admin;

CREATE TABLE departments (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  budget NUMERIC(15, 2) DEFAULT 0.00,
  manager_id INTEGER,
  location VARCHAR(255),
  phone_number VARCHAR(20),
  email VARCHAR(255) UNIQUE
);

CREATE TABLE employees (
  id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) NOT NULL,
  department_id INTEGER REFERENCES departments(id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  position_title VARCHAR(150),
  ssn VARCHAR(11) UNIQUE,
  address VARCHAR(500),
  city VARCHAR(100),
  state VARCHAR(50),
  zip_code VARCHAR(10),
  country VARCHAR(100),
  emergency_contact_name VARCHAR(150),
  emergency_contact_phone VARCHAR(20)
);

CREATE TABLE projects (
  id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2) DEFAULT 0.00,
  department_id INTEGER NOT NULL REFERENCES departments(id),
  lead_employee_id INTEGER REFERENCES employees(id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  priority_level VARCHAR(50),
  status VARCHAR(100) DEFAULT 'PLANNING',
  completion_percentage NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE project_assignments (
  id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(id),
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  role_on_project VARCHAR(150),
  assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  estimated_hours NUMERIC(10, 2),
  actual_hours NUMERIC(10, 2),
  is_active BOOLEAN DEFAULT TRUE,
  notes TEXT,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE user_permissions (
  id SERIAL PRIMARY KEY,
  permission_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  resource_type VARCHAR(100),
  action_type VARCHAR(100),
  is_system_permission BOOLEAN DEFAULT FALSE
);

CREATE TABLE role_assignments (
  id SERIAL PRIMARY KEY,
  user_name VARCHAR(255) NOT NULL,
  permission_id INTEGER NOT NULL REFERENCES user_permissions(id),
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  assigned_by VARCHAR(255),
  is_active BOOLEAN DEFAULT TRUE,
  expiration_date TIMESTAMP,
  notes TEXT
);

CREATE TABLE audit_logs (
  id BIGSERIAL PRIMARY KEY,
  action_type VARCHAR(100) NOT NULL,
  table_name VARCHAR(255) NOT NULL,
  record_id INTEGER,
  user_name VARCHAR(255),
  old_values TEXT,
  new_values TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255),
  affected_rows INTEGER DEFAULT 1,
  query_text TEXT,
  error_message TEXT
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_is_active ON employees(is_active);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_lead ON projects(lead_employee_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_departments_manager ON departments(manager_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_action_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_audit_logs_user_name ON audit_logs(user_name);
CREATE INDEX idx_role_assignments_user_name ON role_assignments(user_name);
CREATE INDEX idx_role_assignments_permission ON role_assignments(permission_id);

CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO app_readonly, app_readwrite, app_admin;

GRANT SELECT ON departments, employees, projects, project_assignments, user_permissions, role_assignments, audit_logs TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, project_assignments TO app_readwrite;
GRANT SELECT ON user_permissions, role_assignments, audit_logs TO app_readwrite;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, project_assignments, user_permissions, role_assignments, audit_logs TO app_admin;

GRANT USAGE, SELECT ON SEQUENCE departments_id_seq, employees_id_seq, projects_id_seq, project_assignments_id_seq, user_permissions_id_seq, role_assignments_id_seq, audit_logs_id_seq TO app_readwrite, app_admin;

INSERT INTO user_permissions (permission_name, description, resource_type, action_type, is_system_permission) 
VALUES 
  ('view_all_employees', 'Permission to view all employee records', 'employees', 'SELECT', TRUE),
  ('edit_employee_salary', 'Permission to edit employee salary information', 'employees', 'UPDATE', TRUE),
  ('delete_employee_record', 'Permission to delete employee records', 'employees', 'DELETE', TRUE),
  ('create_new_project', 'Permission to create new projects', 'projects', 'INSERT', TRUE),
  ('manage_project_budget', 'Permission to manage project budgets', 'projects', 'UPDATE', TRUE),
  ('view_audit_logs', 'Permission to view system audit logs', 'audit_logs', 'SELECT', TRUE),
  ('manage_user_permissions', 'Permission to manage user roles and permissions', 'role_assignments', 'UPDATE', TRUE);

ALTER TABLE departments ADD CONSTRAINT fk_departments_manager FOREIGN KEY (manager_id) REFERENCES employees(id);

GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_readonly, app_readwrite, app_admin;