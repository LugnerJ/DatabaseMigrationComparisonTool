DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS task_management CASCADE;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_developer;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOINHERIT;
CREATE ROLE app_readonly WITH NOINHERIT;
CREATE ROLE app_developer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' INHERIT;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  description TEXT,
  budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
  manager_id INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER REFERENCES departments(department_id),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE,
  project_status VARCHAR(50) DEFAULT 'PLANNING',
  budget_allocated NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
  created_by INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_in_project VARCHAR(100) NOT NULL,
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  allocation_percentage NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE task_management (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  assigned_to INTEGER REFERENCES employees(employee_id),
  task_title VARCHAR(255) NOT NULL,
  task_description TEXT,
  task_priority VARCHAR(50) DEFAULT 'MEDIUM',
  task_status VARCHAR(50) DEFAULT 'OPEN',
  due_date DATE NOT NULL,
  estimated_hours NUMERIC(8, 2),
  actual_hours NUMERIC(8, 2),
  completion_percentage NUMERIC(5, 2) DEFAULT 0.00,
  created_by INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  assigned_date DATE NOT NULL,
  expiry_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  assigned_by INTEGER REFERENCES employees(employee_id),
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
  UNIQUE(role_name, resource_name, permission_type)
);

CREATE TABLE audit_log (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  record_id INTEGER NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  old_values JSON,
  new_values JSON,
  changed_by VARCHAR(255),
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent TEXT
);

GRANT CONNECT ON DATABASE postgres TO app_admin, app_user, app_developer;

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly, app_developer;

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_management TO app_admin;
GRANT ALL PRIVILEGES ON TABLE role_assignments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_log TO app_admin;

GRANT ALL PRIVILEGES ON SEQUENCE departments_department_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE employees_employee_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE projects_project_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE project_assignments_assignment_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE task_management_task_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE role_assignments_role_assignment_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_permissions_permission_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_log_audit_id_seq TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_management TO app_user;
GRANT SELECT ON TABLE role_assignments TO app_user;
GRANT SELECT ON TABLE user_permissions TO app_user;
GRANT SELECT ON TABLE audit_log TO app_user;

GRANT USAGE ON SEQUENCE departments_department_id_seq TO app_user;
GRANT USAGE ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT USAGE ON SEQUENCE projects_project_id_seq TO app_user;
GRANT USAGE ON SEQUENCE project_assignments_assignment_id_seq TO app_user;
GRANT USAGE ON SEQUENCE task_management_task_id_seq TO app_user;
GRANT USAGE ON SEQUENCE role_assignments_role_assignment_id_seq TO app_user;
GRANT USAGE ON SEQUENCE user_permissions_permission_id_seq TO app_user;
GRANT USAGE ON SEQUENCE audit_log_audit_id_seq TO app_user;

GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE employees TO app_readonly;
GRANT SELECT ON TABLE projects TO app_readonly;
GRANT SELECT ON TABLE project_assignments TO app_readonly;
GRANT SELECT ON TABLE task_management TO app_readonly;
GRANT SELECT ON TABLE role_assignments TO app_readonly;
GRANT SELECT ON TABLE user_permissions TO app_readonly;
GRANT SELECT ON TABLE audit_log TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_developer;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_management TO app_developer;
GRANT SELECT, INSERT, UPDATE ON TABLE role_assignments TO app_developer;
GRANT SELECT, INSERT, UPDATE ON TABLE user_permissions TO app_developer;
GRANT SELECT, INSERT ON TABLE audit_log TO app_developer;

GRANT USAGE ON SEQUENCE departments_department_id_seq TO app_developer;
GRANT USAGE ON SEQUENCE employees_employee_id_seq TO app_developer;
GRANT USAGE ON SEQUENCE projects_project_id_seq TO app_developer;
GRANT USAGE ON SEQUENCE project_assignments_assignment_id_seq TO app_developer;
GRANT USAGE ON SEQUENCE task_management_task_id_seq TO app_developer;
GRANT USAGE ON SEQUENCE role_assignments_role_assignment_id_seq TO app_developer;
GRANT USAGE ON SEQUENCE user_permissions_permission_id_seq TO app_developer;
GRANT USAGE ON SEQUENCE audit_log_audit_id_seq TO app_developer;

INSERT INTO user_permissions (role_name, resource_name, permission_type, can_create, can_read, can_update, can_delete) VALUES ('app_admin', 'departments', 'full_access', TRUE, TRUE, TRUE, TRUE);
INSERT INTO user_permissions (role_name, resource_name, permission_type, can_create, can_read, can_update, can_delete) VALUES ('app_admin', 'employees', 'full_access', TRUE, TRUE, TRUE, TRUE);
INSERT INTO user_permissions (role_name, resource_name, permission_type, can_create, can_read, can_update, can_delete) VALUES ('app_admin', 'projects', 'full_access', TRUE, TRUE, TRUE, TRUE);
INSERT INTO user_permissions (role_name, resource_name, permission_type, can_create, can_read, can_update, can_delete) VALUES ('app_user', 'projects', 'standard_access', TRUE, TRUE, TRUE, FALSE);
INSERT INTO user_permissions (role_name, resource_name, permission_type, can_create, can_read, can_update, can_delete) VALUES ('app_user', 'tasks', 'standard_access', TRUE, TRUE, TRUE, TRUE);
INSERT INTO user_permissions (role_name, resource_name, permission_type, can_create, can_read, can_update, can_delete) VALUES ('app_readonly', 'all_resources', 'read_only', FALSE, TRUE, FALSE, FALSE);
INSERT INTO user_permissions (role_name, resource_name, permission_type, can_create, can_read, can_update, can_delete) VALUES ('app_developer', 'projects', 'developer_access', TRUE, TRUE, TRUE, TRUE);
INSERT INTO user_permissions (role_name, resource_name, permission_type, can_create, can_read, can_update, can_delete) VALUES ('app_developer', 'tasks', 'developer_access', TRUE, TRUE, TRUE, TRUE);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_task_management_project_id ON task_management(project_id);
CREATE INDEX idx_task_management_assigned_to ON task_management(assigned_to);
CREATE INDEX idx_task_management_status ON task_management(task_status);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);
CREATE INDEX idx_audit_log_action_type ON audit_log(action_type);
CREATE INDEX idx_audit_log_changed_at ON audit_log(changed_at);