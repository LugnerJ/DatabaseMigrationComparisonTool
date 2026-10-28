DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_members CASCADE;
DROP TABLE IF EXISTS task_assignments CASCADE;
DROP TABLE IF EXISTS tasks CASCADE;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;
DROP ROLE IF EXISTS app_developer;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  budget_allocation NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
  manager_notes TEXT
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  hire_date DATE NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  salary NUMERIC(12, 2),
  employment_type VARCHAR(50) NOT NULL DEFAULT 'FULL_TIME'
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
  status VARCHAR(50) NOT NULL DEFAULT 'PLANNING',
  priority_level VARCHAR(50) NOT NULL DEFAULT 'MEDIUM'
);

CREATE TABLE project_members (
  project_member_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_in_project VARCHAR(100) NOT NULL,
  assigned_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  allocation_percentage NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE tasks (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  task_title VARCHAR(255) NOT NULL,
  task_description TEXT,
  task_status VARCHAR(50) NOT NULL DEFAULT 'TODO',
  priority_level VARCHAR(50) NOT NULL DEFAULT 'MEDIUM',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  due_date DATE,
  estimated_hours NUMERIC(8, 2),
  actual_hours NUMERIC(8, 2) DEFAULT 0.00,
  completion_percentage NUMERIC(5, 2) NOT NULL DEFAULT 0.00
);

CREATE TABLE task_assignments (
  task_assignment_id SERIAL PRIMARY KEY,
  task_id INTEGER NOT NULL REFERENCES tasks(task_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  assigned_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  due_date DATE,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  assignment_status VARCHAR(50) NOT NULL DEFAULT 'ASSIGNED',
  notes TEXT,
  UNIQUE(task_id, employee_id)
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  assigned_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  expiry_date DATE,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  assigned_by INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  resource_name VARCHAR(255) NOT NULL,
  permission_type VARCHAR(50) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  granted_by INTEGER REFERENCES employees(employee_id),
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  UNIQUE(role_name, resource_name, permission_type)
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  operation_type VARCHAR(50) NOT NULL,
  record_id INTEGER NOT NULL,
  changed_by INTEGER REFERENCES employees(employee_id),
  changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  old_values TEXT,
  new_values TEXT,
  change_reason VARCHAR(500),
  ip_address VARCHAR(45)
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_developer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, project_members, tasks, task_assignments, role_assignments, user_permissions TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON departments, employees, projects, project_members, tasks, task_assignments, role_assignments, user_permissions, audit_logs TO app_readonly;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments, employees, projects, project_members, tasks, task_assignments TO app_developer;
GRANT SELECT ON audit_logs TO app_developer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_developer;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO app_admin;

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_members_employee_id ON project_members(employee_id);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_task_assignments_employee_id ON task_assignments(employee_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_audit_logs_changed_at ON audit_logs(changed_at);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);

GRANT CONNECT ON DATABASE postgres TO app_admin, app_user, app_readonly, app_developer;