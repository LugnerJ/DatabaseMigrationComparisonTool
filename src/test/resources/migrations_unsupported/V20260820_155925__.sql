DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_definitions CASCADE;
DROP TABLE IF EXISTS department_budget CASCADE;
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS project_milestones CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS readonly_user;
CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  location VARCHAR(255),
  budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
  manager_id INTEGER,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  description TEXT
);
CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2),
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
  job_title VARCHAR(150),
  manager_id INTEGER REFERENCES employees(employee_id) ON DELETE SET NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  start_date DATE NOT NULL,
  expected_end_date DATE,
  actual_end_date DATE,
  budget NUMERIC(15, 2) NOT NULL,
  status VARCHAR(50) DEFAULT 'Planning',
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
  lead_employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  priority_level VARCHAR(50) DEFAULT 'Medium',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_milestones (
  milestone_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
  milestone_name VARCHAR(255) NOT NULL,
  planned_completion_date DATE NOT NULL,
  actual_completion_date DATE,
  completion_percentage NUMERIC(5, 2) DEFAULT 0.00,
  milestone_status VARCHAR(50) DEFAULT 'Not Started',
  description TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_projects (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
  project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE CASCADE,
  assignment_date DATE DEFAULT CURRENT_DATE,
  role_on_project VARCHAR(100),
  hours_allocated NUMERIC(10, 2),
  completion_percentage NUMERIC(5, 2) DEFAULT 0.00,
  is_active BOOLEAN DEFAULT TRUE,
  UNIQUE(employee_id, project_id)
);
CREATE TABLE role_definitions (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  permission_level VARCHAR(50),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES role_definitions(role_id) ON DELETE CASCADE,
  resource_type VARCHAR(100) NOT NULL,
  permission_action VARCHAR(50) NOT NULL,
  can_create BOOLEAN DEFAULT FALSE,
  can_read BOOLEAN DEFAULT FALSE,
  can_update BOOLEAN DEFAULT FALSE,
  can_delete BOOLEAN DEFAULT FALSE,
  can_execute BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE department_budget (
  budget_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE CASCADE,
  fiscal_year INTEGER NOT NULL,
  allocated_amount NUMERIC(15, 2) NOT NULL,
  spent_amount NUMERIC(15, 2) DEFAULT 0.00,
  remaining_amount NUMERIC(15, 2) GENERATED ALWAYS AS (allocated_amount - spent_amount) STORED,
  budget_status VARCHAR(50) DEFAULT 'Active',
  last_reviewed_date DATE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(department_id, fiscal_year)
);
CREATE TABLE audit_log (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  operation_type VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE', 'SELECT')),
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  changed_by VARCHAR(255) NOT NULL,
  change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  ip_address INET,
  user_agent TEXT,
  affected_rows INTEGER DEFAULT 1
);
CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_lead_employee ON projects(lead_employee_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_milestones_project ON project_milestones(project_id);
CREATE INDEX idx_employee_projects_employee ON employee_projects(employee_id);
CREATE INDEX idx_employee_projects_project ON employee_projects(project_id);
CREATE INDEX idx_audit_table_record ON audit_log(table_name, record_id);
CREATE INDEX idx_audit_timestamp ON audit_log(change_timestamp);
CREATE INDEX idx_user_permissions_role ON user_permissions(role_id);
CREATE INDEX idx_department_budget_fiscal ON department_budget(fiscal_year);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO data_analyst;
GRANT CONNECT ON DATABASE postgres TO project_manager;
GRANT CONNECT ON DATABASE postgres TO readonly_user;
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO data_analyst;
GRANT USAGE ON SCHEMA public TO project_manager;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employee_projects TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_milestones TO data_analyst;
GRANT SELECT ON employee_projects TO data_analyst;
GRANT SELECT ON department_budget TO data_analyst;
GRANT SELECT ON audit_log TO data_analyst;
GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON project_milestones TO readonly_user;
GRANT SELECT ON employee_projects TO readonly_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO readonly_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO data_analyst;
INSERT INTO role_definitions (role_name, description, permission_level) VALUES ('Administrator', 'Full system access with all permissions', 'Super') ON CONFLICT DO NOTHING;
INSERT INTO role_definitions (role_name, description, permission_level) VALUES ('Project Manager', 'Can manage projects and team assignments', 'High') ON CONFLICT DO NOTHING;
INSERT INTO role_definitions (role_name, description, permission_level) VALUES ('Data Analyst', 'Can view and analyze data', 'Medium') ON CONFLICT DO NOTHING;
INSERT INTO role_definitions (role_name, description, permission_level) VALUES ('Read Only User', 'Can only view data', 'Low') ON CONFLICT DO NOTHING;
INSERT INTO user_permissions (role_id, resource_type, permission_action, can_create, can_read, can_update, can_delete, can_execute)
SELECT r.role_id, 'projects', 'all', TRUE, TRUE, TRUE, TRUE, TRUE
FROM role_definitions r
WHERE r.role_name = 'Administrator' ON CONFLICT DO NOTHING;
INSERT INTO user_permissions (role_id, resource_type, permission_action, can_create, can_read, can_update, can_delete, can_execute)
SELECT r.role_id, 'employees', 'manage', TRUE, TRUE, TRUE, FALSE, FALSE
FROM role_definitions r
WHERE r.role_name = 'Project Manager' ON CONFLICT DO NOTHING;
INSERT INTO user_permissions (role_id, resource_type, permission_action, can_create, can_read, can_update, can_delete, can_execute)
SELECT r.role_id, 'reports', 'view', FALSE, TRUE, FALSE, FALSE, FALSE
FROM role_definitions r
WHERE r.role_name = 'Data Analyst' ON CONFLICT DO NOTHING;