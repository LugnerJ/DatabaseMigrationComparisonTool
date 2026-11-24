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
  department_code VARCHAR(50) NOT NULL UNIQUE,
  budget_allocation NUMERIC(15, 2) NOT NULL CHECK (budget_allocation >= 0),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  employee_email VARCHAR(255) NOT NULL UNIQUE,
  employee_name VARCHAR(255) NOT NULL,
  employee_phone VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) NOT NULL CHECK (salary > 0),
  job_title VARCHAR(100) NOT NULL,
  manager_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE NOT NULL CHECK (end_date >= start_date),
  budget NUMERIC(15, 2) NOT NULL CHECK (budget > 0),
  status VARCHAR(50) NOT NULL DEFAULT 'pending',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_on_project VARCHAR(100) NOT NULL,
  allocation_percentage NUMERIC(5, 2) NOT NULL CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
  assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  unassigned_date TIMESTAMP WITH TIME ZONE,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  role_description TEXT,
  assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  revoked_date TIMESTAMP WITH TIME ZONE,
  is_current BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  permission_name VARCHAR(100) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  can_create BOOLEAN DEFAULT FALSE,
  can_read BOOLEAN DEFAULT FALSE,
  can_update BOOLEAN DEFAULT FALSE,
  can_delete BOOLEAN DEFAULT FALSE,
  granted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  expires_at TIMESTAMP WITH TIME ZONE,
  UNIQUE(role_name, permission_name, resource_type)
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation VARCHAR(10) NOT NULL CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE')),
  record_id INTEGER NOT NULL,
  old_values TEXT,
  new_values TEXT,
  changed_by VARCHAR(100),
  changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45)
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_is_current ON role_assignments(is_current);
CREATE INDEX idx_user_permissions_role_name ON user_permissions(role_name);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_changed_at ON audit_logs(changed_at);
CREATE INDEX idx_audit_logs_changed_by ON audit_logs(changed_by);

GRANT USAGE ON SCHEMA public TO app_user, readonly_user, admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user, admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO readonly_user;

ALTER TABLE departments OWNER TO admin_user;
ALTER TABLE employees OWNER TO admin_user;
ALTER TABLE projects OWNER TO admin_user;
ALTER TABLE project_assignments OWNER TO admin_user;
ALTER TABLE role_assignments OWNER TO admin_user;
ALTER TABLE user_permissions OWNER TO admin_user;
ALTER TABLE audit_logs OWNER TO admin_user;

INSERT INTO departments (department_name, department_code, budget_allocation) VALUES
('Human Resources', 'HR', 500000.00),
('Information Technology', 'IT', 1500000.00),
('Finance', 'FIN', 800000.00),
('Operations', 'OPS', 600000.00);

INSERT INTO user_permissions (role_name, permission_name, resource_type, can_create, can_read, can_update, can_delete) VALUES
('admin', 'full_access', 'all_resources', TRUE, TRUE, TRUE, TRUE),
('manager', 'department_management', 'employees', TRUE, TRUE, TRUE, FALSE),
('manager', 'project_management', 'projects', TRUE, TRUE, TRUE, FALSE),
('employee', 'self_view', 'employee_profile', FALSE, TRUE, FALSE, FALSE),
('employee', 'project_view', 'projects', FALSE, TRUE, FALSE, FALSE),
('readonly', 'view_all', 'all_resources', FALSE, TRUE, FALSE, FALSE);