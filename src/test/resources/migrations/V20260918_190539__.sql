DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_hierarchy CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS resource_allocations CASCADE;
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
  department_code VARCHAR(10) NOT NULL UNIQUE,
  manager_id INTEGER,
  budget_allocation NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  description TEXT
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  job_title VARCHAR(150) NOT NULL,
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(20) NOT NULL UNIQUE,
  description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  project_lead_id INTEGER REFERENCES employees(employee_id),
  budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
  status VARCHAR(50) NOT NULL CHECK (status IN ('Planning', 'Active', 'OnHold', 'Completed', 'Cancelled')),
  priority VARCHAR(20) NOT NULL CHECK (priority IN ('Low', 'Medium', 'High', 'Critical')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  assigned_date DATE NOT NULL,
  end_date DATE,
  role_on_project VARCHAR(100) NOT NULL,
  allocation_percentage NUMERIC(5, 2) NOT NULL CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE role_hierarchy (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  parent_role_id INTEGER REFERENCES role_hierarchy(role_id),
  role_level INTEGER NOT NULL,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES role_hierarchy(role_id),
  resource_name VARCHAR(255) NOT NULL,
  action VARCHAR(50) NOT NULL CHECK (action IN ('SELECT', 'INSERT', 'UPDATE', 'DELETE', 'EXECUTE')),
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by VARCHAR(100),
  is_granted BOOLEAN DEFAULT TRUE,
  UNIQUE(role_id, resource_name, action)
);

CREATE TABLE resource_allocations (
  allocation_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  resource_type VARCHAR(100) NOT NULL,
  quantity NUMERIC(10, 2) NOT NULL CHECK (quantity > 0),
  unit_cost NUMERIC(12, 2) NOT NULL,
  allocation_date DATE NOT NULL,
  deallocation_date DATE,
  status VARCHAR(50) NOT NULL CHECK (status IN ('Allocated', 'InUse', 'Released', 'Returned')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE performance_metrics (
  metric_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  metric_date DATE NOT NULL,
  tasks_completed INTEGER NOT NULL DEFAULT 0,
  tasks_pending INTEGER NOT NULL DEFAULT 0,
  quality_score NUMERIC(5, 2) CHECK (quality_score >= 0 AND quality_score <= 100),
  productivity_score NUMERIC(5, 2) CHECK (productivity_score >= 0 AND productivity_score <= 100),
  comments TEXT,
  reviewed_by INTEGER REFERENCES employees(employee_id),
  review_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, project_id, metric_date)
);

CREATE TABLE audit_logs (
  log_id SERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  operation_type VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE', 'TRUNCATE')),
  record_id INTEGER NOT NULL,
  old_values JSONB,
  new_values JSONB,
  changed_by VARCHAR(255) NOT NULL,
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255)
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_projects_priority ON projects(priority);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_permissions_role ON user_permissions(role_id);
CREATE INDEX idx_allocations_employee ON resource_allocations(employee_id);
CREATE INDEX idx_allocations_project ON resource_allocations(project_id);
CREATE INDEX idx_metrics_employee ON performance_metrics(employee_id);
CREATE INDEX idx_metrics_project ON performance_metrics(project_id);
CREATE INDEX idx_audit_table ON audit_logs(table_name);
CREATE INDEX idx_audit_timestamp ON audit_logs(changed_at);

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON resource_allocations TO app_user;
GRANT SELECT, INSERT, UPDATE ON performance_metrics TO app_user;
GRANT SELECT ON audit_logs TO app_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO app_admin;

INSERT INTO role_hierarchy (role_name, role_level, description) VALUES ('Administrator', 1, 'Full system access') ON CONFLICT DO NOTHING;
INSERT INTO role_hierarchy (role_name, parent_role_id, role_level, description) SELECT 'Manager', role_id, 2, 'Department and project management' FROM role_hierarchy WHERE role_name = 'Administrator' ON CONFLICT DO NOTHING;
INSERT INTO role_hierarchy (role_name, parent_role_id, role_level, description) SELECT 'TeamMember', role_id, 3, 'Standard employee access' FROM role_hierarchy WHERE role_name = 'Manager' ON CONFLICT DO NOTHING;
INSERT INTO role_hierarchy (role_name, parent_role_id, role_level, description) SELECT 'Viewer', role_id, 4, 'Read-only access' FROM role_hierarchy WHERE role_name = 'TeamMember' ON CONFLICT DO NOTHING;

INSERT INTO user_permissions (role_id, resource_name, action, granted_by, is_granted)
SELECT role_id, 'employees', 'SELECT', 'system', TRUE FROM role_hierarchy WHERE role_name = 'Administrator' ON CONFLICT DO NOTHING;
INSERT INTO user_permissions (role_id, resource_name, action, granted_by, is_granted)
SELECT role_id, 'employees', 'INSERT', 'system', TRUE FROM role_hierarchy WHERE role_name = 'Administrator' ON CONFLICT DO NOTHING;
INSERT INTO user_permissions (role_id, resource_name, action, granted_by, is_granted)
SELECT role_id, 'employees', 'UPDATE', 'system', TRUE FROM role_hierarchy WHERE role_name = 'Administrator' ON CONFLICT DO NOTHING;
INSERT INTO user_permissions (role_id, resource_name, action, granted_by, is_granted)
SELECT role_id, 'employees', 'DELETE', 'system', TRUE FROM role_hierarchy WHERE role_name = 'Administrator' ON CONFLICT DO NOTHING;

INSERT INTO user_permissions (role_id, resource_name, action, granted_by, is_granted)
SELECT role_id, 'projects', 'SELECT', 'system', TRUE FROM role_hierarchy WHERE role_name = 'Manager' ON CONFLICT DO NOTHING;
INSERT INTO user_permissions (role_id, resource_name, action, granted_by, is_granted)
SELECT role_id, 'projects', 'INSERT', 'system', TRUE FROM role_hierarchy WHERE role_name = 'Manager' ON CONFLICT DO NOTHING;
INSERT INTO user_permissions (role_id, resource_name, action, granted_by, is_granted)
SELECT role_id, 'projects', 'UPDATE', 'system', TRUE FROM role_hierarchy WHERE role_name = 'Manager' ON CONFLICT DO NOTHING;

INSERT INTO user_permissions (role_id, resource_name, action, granted_by, is_granted)
SELECT role_id, 'employees', 'SELECT', 'system', TRUE FROM role_hierarchy WHERE role_name = 'Viewer' ON CONFLICT DO NOTHING;
INSERT INTO user_permissions (role_id, resource_name, action, granted_by, is_granted)
SELECT role_id, 'projects', 'SELECT', 'system', TRUE FROM role_hierarchy WHERE role_name = 'Viewer' ON CONFLICT DO NOTHING;

COMMIT;