DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS expense_items;
DROP TABLE IF EXISTS expense_reports;
DROP TABLE IF EXISTS time_tracking;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS role_permissions;
DROP TABLE IF EXISTS permissions;
DROP TABLE IF EXISTS user_roles;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_developer;
CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
  manager_id INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  salary NUMERIC(15, 2) NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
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
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  priority_level INTEGER DEFAULT 100,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE role_permissions (
  role_permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES user_roles(role_id),
  permission_id INTEGER NOT NULL REFERENCES permissions(permission_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_id, permission_id)
);
CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(50) NOT NULL UNIQUE,
  description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
  status VARCHAR(50) DEFAULT 'PLANNING',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_on_project VARCHAR(100) NOT NULL,
  allocation_percentage NUMERIC(5, 2) DEFAULT 100.00,
  assigned_date DATE NOT NULL,
  end_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);
CREATE TABLE time_tracking (
  time_entry_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  entry_date DATE NOT NULL,
  hours_worked NUMERIC(5, 2) NOT NULL,
  description TEXT,
  billable BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE expense_reports (
  expense_report_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  project_id INTEGER REFERENCES projects(project_id),
  report_date DATE NOT NULL,
  status VARCHAR(50) DEFAULT 'DRAFT',
  submitted_date TIMESTAMP,
  approved_date TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE expense_items (
  expense_item_id SERIAL PRIMARY KEY,
  expense_report_id INTEGER NOT NULL REFERENCES expense_reports(expense_report_id),
  category VARCHAR(100) NOT NULL,
  description TEXT NOT NULL,
  amount NUMERIC(15, 2) NOT NULL,
  expense_date DATE NOT NULL,
  receipt_url VARCHAR(500),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
  audit_log_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(20) NOT NULL,
  record_id INTEGER NOT NULL,
  old_values JSON,
  new_values JSON,
  changed_by VARCHAR(255),
  operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45)
);
CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_project_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_time_tracking_employee ON time_tracking(employee_id);
CREATE INDEX idx_time_tracking_project ON time_tracking(project_id);
CREATE INDEX idx_time_tracking_date ON time_tracking(entry_date);
CREATE INDEX idx_expense_reports_employee ON expense_reports(employee_id);
CREATE INDEX idx_expense_reports_status ON expense_reports(status);
CREATE INDEX idx_expense_items_report ON expense_items(expense_report_id);
CREATE INDEX idx_role_permissions_role ON role_permissions(role_id);
CREATE INDEX idx_role_permissions_permission ON role_permissions(permission_id);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(operation_timestamp);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL FUNCTIONS IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON time_tracking TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON expense_reports TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON expense_items TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_roles TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON permissions TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON role_permissions TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_assignments TO app_readonly;
GRANT SELECT ON time_tracking TO app_readonly;
GRANT SELECT ON expense_reports TO app_readonly;
GRANT SELECT ON expense_items TO app_readonly;
GRANT SELECT ON user_roles TO app_readonly;
GRANT SELECT ON permissions TO app_readonly;
GRANT SELECT ON role_permissions TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;
GRANT SELECT, INSERT, UPDATE ON departments TO app_developer;
GRANT SELECT, INSERT, UPDATE ON employees TO app_developer;
GRANT SELECT, INSERT, UPDATE ON projects TO app_developer;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_developer;
GRANT SELECT, INSERT, UPDATE ON time_tracking TO app_developer;
GRANT SELECT, INSERT, UPDATE ON expense_reports TO app_developer;
GRANT SELECT, INSERT, UPDATE ON expense_items TO app_developer;
GRANT SELECT ON user_roles TO app_developer;
GRANT SELECT ON permissions TO app_developer;
GRANT SELECT ON role_permissions TO app_developer;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_developer;
INSERT INTO departments (department_name, department_code, budget) VALUES ('Engineering', 'ENG', 500000.00), ('Human Resources', 'HR', 150000.00), ('Finance', 'FIN', 200000.00), ('Sales', 'SAL', 300000.00), ('Marketing', 'MKT', 180000.00);
INSERT INTO user_roles (role_name, role_description, priority_level) VALUES ('Administrator', 'Full system access', 1), ('Manager', 'Department management', 25), ('Developer', 'Development and technical', 50), ('Employee', 'Standard employee', 100), ('Viewer', 'Read-only access', 150);
INSERT INTO permissions (permission_name, permission_description, resource_type, action_type) VALUES ('create_department', 'Can create new departments', 'department', 'CREATE'), ('edit_department', 'Can edit department details', 'department', 'UPDATE'), ('delete_department', 'Can delete departments', 'department', 'DELETE'), ('view_department', 'Can view department information', 'department', 'READ'), ('create_employee', 'Can create new employees', 'employee', 'CREATE'), ('edit_employee', 'Can edit employee information', 'employee', 'UPDATE'), ('delete_employee', 'Can delete employees', 'employee', 'DELETE'), ('view_employee', 'Can view employee information', 'employee', 'READ'), ('create_project', 'Can create new projects', 'project', 'CREATE'), ('edit_project', 'Can edit project details', 'project', 'UPDATE'), ('delete_project', 'Can delete projects', 'project', 'DELETE'), ('view_project', 'Can view project information', 'project', 'READ'), ('submit_timesheet', 'Can submit time entries', 'timesheet', 'CREATE'), ('approve_timesheet', 'Can approve time entries', 'timesheet', 'UPDATE'), ('view_expense', 'Can view expenses', 'expense', 'READ'), ('submit_expense', 'Can submit expense reports', 'expense', 'CREATE'), ('approve_expense', 'Can approve expenses', 'expense', 'UPDATE');
INSERT INTO role_permissions (role_id, permission_id) SELECT 1, permission_id FROM permissions WHERE permission_id IN (SELECT permission_id FROM permissions);
INSERT INTO role_permissions (role_id, permission_id) SELECT 2, permission_id FROM permissions WHERE resource_type IN ('department', 'employee', 'project', 'timesheet');
INSERT INTO role_permissions (role_id, permission_id) SELECT 3, permission_id FROM permissions WHERE resource_type IN ('project', 'timesheet') AND action_type IN ('READ', 'CREATE', 'UPDATE');
INSERT INTO role_permissions (role_id, permission_id) SELECT 4, permission_id FROM permissions WHERE resource_type IN ('project', 'timesheet', 'expense') AND action_type IN ('READ', 'CREATE');
INSERT INTO role_permissions (role_id, permission_id) SELECT 5, permission_id FROM permissions WHERE action_type = 'READ';