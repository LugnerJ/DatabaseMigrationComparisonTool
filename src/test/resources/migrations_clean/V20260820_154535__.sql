DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_tasks CASCADE;
DROP TABLE IF EXISTS task_assignments CASCADE;
DROP TABLE IF EXISTS performance_metrics CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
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
  email VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  salary NUMERIC(12, 2) NOT NULL,
  hire_date DATE NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  project_lead_id INTEGER NOT NULL REFERENCES employees(employee_id),
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
  status VARCHAR(50) CHECK (status IN ('planning', 'active', 'paused', 'completed', 'archived')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  task_name VARCHAR(255) NOT NULL,
  description TEXT,
  priority VARCHAR(50) CHECK (priority IN ('low', 'medium', 'high', 'critical')),
  status VARCHAR(50) CHECK (status IN ('not_started', 'in_progress', 'completed', 'on_hold')),
  due_date DATE,
  estimated_hours NUMERIC(10, 2),
  actual_hours NUMERIC(10, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
  assignment_id SERIAL PRIMARY KEY,
  task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  completion_date TIMESTAMP,
  completion_percentage NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE performance_metrics (
  metric_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  metric_period DATE NOT NULL,
  tasks_completed INTEGER DEFAULT 0,
  tasks_on_time INTEGER DEFAULT 0,
  quality_score NUMERIC(5, 2),
  attendance_percentage NUMERIC(5, 2),
  feedback_score NUMERIC(5, 2),
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  revoked_date TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  resource_name VARCHAR(255) NOT NULL,
  permission_type VARCHAR(50) NOT NULL CHECK (permission_type IN ('CREATE', 'READ', 'UPDATE', 'DELETE', 'EXECUTE')),
  granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_name, resource_name, permission_type)
);

CREATE TABLE audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  user_name VARCHAR(255) NOT NULL,
  action VARCHAR(100) NOT NULL,
  table_name VARCHAR(255) NOT NULL,
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_lead ON projects(project_lead_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_assignments_task ON task_assignments(task_id);
CREATE INDEX idx_assignments_employee ON task_assignments(employee_id);
CREATE INDEX idx_performance_employee ON performance_metrics(employee_id);
CREATE INDEX idx_permissions_role ON user_permissions(role_name);
CREATE INDEX idx_audit_timestamp ON audit_logs(action_timestamp);

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_assignments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE performance_metrics TO app_admin;
GRANT ALL PRIVILEGES ON TABLE role_assignments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;

GRANT ALL PRIVILEGES ON SEQUENCE departments_department_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE employees_employee_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE projects_project_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE project_tasks_task_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE task_assignments_assignment_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE performance_metrics_metric_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE role_assignments_role_assignment_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_permissions_permission_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_log_id_seq TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE task_assignments TO app_user;
GRANT SELECT, INSERT ON TABLE performance_metrics TO app_user;
GRANT SELECT ON TABLE role_assignments TO app_user;
GRANT SELECT ON TABLE user_permissions TO app_user;
GRANT INSERT ON TABLE audit_logs TO app_user;

GRANT USAGE ON SEQUENCE departments_department_id_seq TO app_user;
GRANT USAGE ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT USAGE ON SEQUENCE projects_project_id_seq TO app_user;
GRANT USAGE ON SEQUENCE project_tasks_task_id_seq TO app_user;
GRANT USAGE ON SEQUENCE task_assignments_assignment_id_seq TO app_user;
GRANT USAGE ON SEQUENCE performance_metrics_metric_id_seq TO app_user;
GRANT USAGE ON SEQUENCE audit_logs_log_id_seq TO app_user;

GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE employees TO app_readonly;
GRANT SELECT ON TABLE projects TO app_readonly;
GRANT SELECT ON TABLE project_tasks TO app_readonly;
GRANT SELECT ON TABLE task_assignments TO app_readonly;
GRANT SELECT ON TABLE performance_metrics TO app_readonly;
GRANT SELECT ON TABLE role_assignments TO app_readonly;
GRANT SELECT ON TABLE user_permissions TO app_readonly;
GRANT SELECT ON TABLE audit_logs TO app_readonly;

INSERT INTO user_permissions (role_name, resource_name, permission_type) VALUES
('admin', 'departments', 'CREATE'),
('admin', 'departments', 'READ'),
('admin', 'departments', 'UPDATE'),
('admin', 'departments', 'DELETE'),
('admin', 'employees', 'CREATE'),
('admin', 'employees', 'READ'),
('admin', 'employees', 'UPDATE'),
('admin', 'employees', 'DELETE'),
('admin', 'projects', 'CREATE'),
('admin', 'projects', 'READ'),
('admin', 'projects', 'UPDATE'),
('admin', 'projects', 'DELETE'),
('user', 'departments', 'READ'),
('user', 'employees', 'READ'),
('user', 'employees', 'UPDATE'),
('user', 'projects', 'READ'),
('user', 'projects', 'UPDATE'),
('user', 'project_tasks', 'CREATE'),
('user', 'project_tasks', 'READ'),
('user', 'project_tasks', 'UPDATE'),
('readonly', 'departments', 'READ'),
('readonly', 'employees', 'READ'),
('readonly', 'projects', 'READ'),
('readonly', 'project_tasks', 'READ'),
('readonly', 'performance_metrics', 'READ');

ALTER TABLE departments ADD CONSTRAINT fk_departments_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

COMMIT;