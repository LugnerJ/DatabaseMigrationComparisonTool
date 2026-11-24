DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS tasks CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS analytics_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  budget_allocation DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
  manager_id INTEGER,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary DECIMAL(12, 2) NOT NULL,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  employment_type VARCHAR(50) CHECK (employment_type IN ('full_time', 'part_time', 'contract', 'intern')),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  budget DECIMAL(15, 2) NOT NULL DEFAULT 0.00,
  status VARCHAR(50) CHECK (status IN ('planning', 'active', 'on_hold', 'completed', 'cancelled')) NOT NULL DEFAULT 'planning',
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  lead_employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
  task_id SERIAL PRIMARY KEY,
  task_title VARCHAR(255) NOT NULL,
  task_description TEXT,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  assigned_to_employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  priority_level VARCHAR(50) CHECK (priority_level IN ('low', 'medium', 'high', 'critical')) NOT NULL DEFAULT 'medium',
  status VARCHAR(50) CHECK (status IN ('pending', 'in_progress', 'completed', 'blocked', 'cancelled')) NOT NULL DEFAULT 'pending',
  estimated_hours DECIMAL(8, 2),
  actual_hours DECIMAL(8, 2),
  due_date DATE NOT NULL,
  completion_date DATE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  assigned_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  revoked_date TIMESTAMP,
  is_current BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_assignment_id INTEGER NOT NULL REFERENCES role_assignments(role_assignment_id),
  resource_type VARCHAR(100) NOT NULL,
  action_name VARCHAR(100) NOT NULL,
  permission_level VARCHAR(50) CHECK (permission_level IN ('read', 'write', 'delete', 'execute', 'admin')) NOT NULL,
  granted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  expires_at TIMESTAMP,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
  audit_log_id SERIAL PRIMARY KEY,
  user_name VARCHAR(255) NOT NULL,
  action_performed VARCHAR(255) NOT NULL,
  affected_table VARCHAR(100) NOT NULL,
  affected_record_id INTEGER,
  old_value TEXT,
  new_value TEXT,
  ip_address VARCHAR(50),
  user_agent TEXT,
  action_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status VARCHAR(50) CHECK (status IN ('success', 'failure', 'pending')) NOT NULL DEFAULT 'success'
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_lead_employee_id ON projects(lead_employee_id);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to_employee_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_user_permissions_role_assignment_id ON user_permissions(role_assignment_id);
CREATE INDEX idx_audit_logs_action_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_audit_logs_affected_table ON audit_logs(affected_table);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT ON role_assignments TO app_user;
GRANT SELECT ON user_permissions TO app_user;
GRANT SELECT ON audit_logs TO app_user;

GRANT CONNECT ON DATABASE postgres TO analytics_user;
GRANT USAGE ON SCHEMA public TO analytics_user;
GRANT SELECT ON departments TO analytics_user;
GRANT SELECT ON employees TO analytics_user;
GRANT SELECT ON projects TO analytics_user;
GRANT SELECT ON tasks TO analytics_user;
GRANT SELECT ON role_assignments TO analytics_user;
GRANT SELECT ON user_permissions TO analytics_user;
GRANT SELECT ON audit_logs TO analytics_user;

GRANT CONNECT ON DATABASE postgres TO admin_user;
GRANT USAGE ON SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON departments TO admin_user;
GRANT ALL PRIVILEGES ON employees TO admin_user;
GRANT ALL PRIVILEGES ON projects TO admin_user;
GRANT ALL PRIVILEGES ON tasks TO admin_user;
GRANT ALL PRIVILEGES ON role_assignments TO admin_user;
GRANT ALL PRIVILEGES ON user_permissions TO admin_user;
GRANT ALL PRIVILEGES ON audit_logs TO admin_user;

GRANT ALL PRIVILEGES ON SEQUENCE departments_department_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE employees_employee_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE projects_project_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE tasks_task_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE role_assignments_role_assignment_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE user_permissions_permission_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_audit_log_id_seq TO admin_user;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE tasks_task_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE role_assignments_role_assignment_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_audit_log_id_seq TO app_user;

ALTER TABLE departments ADD FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

COMMENT ON TABLE departments IS 'Stores information about organizational departments with budget allocation and management hierarchy';
COMMENT ON TABLE employees IS 'Contains detailed employee records including contact information, salary, and employment type';
COMMENT ON TABLE projects IS 'Tracks all projects with their status, timeline, budget, and assigned department and lead';
COMMENT ON TABLE tasks IS 'Manages individual tasks assigned to employees with priority and progress tracking';
COMMENT ON TABLE role_assignments IS 'Maintains historical and current role assignments for employees with temporal tracking';
COMMENT ON TABLE user_permissions IS 'Defines granular permissions for roles on specific resources with expiration support';
COMMENT ON TABLE audit_logs IS 'Records all system actions for compliance and audit trail purposes with detailed metadata';

COMMENT ON COLUMN departments.department_id IS 'Unique identifier for each department';
COMMENT ON COLUMN departments.budget_allocation IS 'Annual budget allocated to the department in decimal format';
COMMENT ON COLUMN employees.employment_type IS 'Type of employment relationship with the organization';
COMMENT ON COLUMN projects.status IS 'Current lifecycle status of the project';
COMMENT ON COLUMN tasks.priority_level IS 'Business priority classification for task execution order';
COMMENT ON COLUMN user_permissions.expires_at IS 'Optional expiration date for temporary permission grants';
COMMENT ON COLUMN audit_logs.status IS 'Outcome status of the recorded action';