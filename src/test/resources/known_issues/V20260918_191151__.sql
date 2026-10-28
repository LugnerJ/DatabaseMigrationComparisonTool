DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS role_permissions CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS time_tracking CASCADE;
DROP TABLE IF EXISTS performance_reviews CASCADE;
DROP TABLE IF EXISTS salary_history CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  budget_allocation NUMERIC(15,2) NOT NULL CHECK (budget_allocation >= 0),
  manager_notes TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
  hire_date DATE NOT NULL,
  job_title VARCHAR(150) NOT NULL,
  salary_amount NUMERIC(12,2) NOT NULL CHECK (salary_amount > 0),
  employment_status VARCHAR(50) NOT NULL DEFAULT 'active',
  address_line1 VARCHAR(255),
  address_line2 VARCHAR(255),
  city_name VARCHAR(100),
  state_code VARCHAR(2),
  postal_code VARCHAR(10),
  country_code VARCHAR(2),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_email CHECK (email_address LIKE '%@%.%'),
  CONSTRAINT valid_employment_status CHECK (employment_status IN ('active', 'inactive', 'on_leave', 'terminated'))
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
  start_date DATE NOT NULL,
  end_date DATE,
  budget_amount NUMERIC(15,2) NOT NULL CHECK (budget_amount > 0),
  project_status VARCHAR(50) NOT NULL DEFAULT 'planning',
  priority_level INTEGER NOT NULL DEFAULT 3 CHECK (priority_level BETWEEN 1 AND 5),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_project_status CHECK (project_status IN ('planning', 'active', 'on_hold', 'completed', 'cancelled')),
  CONSTRAINT valid_date_range CHECK (end_date IS NULL OR end_date > start_date)
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE RESTRICT,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  assignment_role VARCHAR(100) NOT NULL,
  allocation_percentage NUMERIC(5,2) NOT NULL CHECK (allocation_percentage BETWEEN 0 AND 100),
  assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
  unassigned_date DATE,
  notes TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id),
  CONSTRAINT valid_unassign_date CHECK (unassigned_date IS NULL OR unassigned_date >= assigned_date)
);

CREATE TABLE permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(150) NOT NULL UNIQUE,
  permission_description TEXT,
  resource_type VARCHAR(100) NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_permissions (
  role_permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  permission_id INTEGER NOT NULL REFERENCES permissions(permission_id) ON DELETE RESTRICT,
  granted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  granted_by VARCHAR(100),
  UNIQUE(role_name, permission_id)
);

CREATE TABLE user_roles (
  user_role_id SERIAL PRIMARY KEY,
  username VARCHAR(100) NOT NULL,
  role_name VARCHAR(100) NOT NULL,
  assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
  assigned_by VARCHAR(100) NOT NULL,
  expiration_date DATE,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(username, role_name)
);

CREATE TABLE time_tracking (
  tracking_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE RESTRICT,
  work_date DATE NOT NULL,
  hours_worked NUMERIC(5,2) NOT NULL CHECK (hours_worked BETWEEN 0 AND 24),
  task_description TEXT NOT NULL,
  status VARCHAR(50) NOT NULL DEFAULT 'pending',
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_tracking_status CHECK (status IN ('pending', 'submitted', 'approved', 'rejected'))
);

CREATE TABLE performance_reviews (
  review_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  review_date DATE NOT NULL,
  reviewer_name VARCHAR(150) NOT NULL,
  rating_score NUMERIC(3,1) NOT NULL CHECK (rating_score BETWEEN 1.0 AND 5.0),
  technical_skills_rating NUMERIC(3,1) NOT NULL CHECK (technical_skills_rating BETWEEN 1.0 AND 5.0),
  communication_rating NUMERIC(3,1) NOT NULL CHECK (communication_rating BETWEEN 1.0 AND 5.0),
  teamwork_rating NUMERIC(3,1) NOT NULL CHECK (teamwork_rating BETWEEN 1.0 AND 5.0),
  review_comments TEXT,
  improvement_areas TEXT,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, review_date)
);

CREATE TABLE salary_history (
  salary_record_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  previous_salary NUMERIC(12,2) NOT NULL CHECK (previous_salary > 0),
  new_salary NUMERIC(12,2) NOT NULL CHECK (new_salary > 0),
  effective_date DATE NOT NULL,
  salary_change_reason VARCHAR(255) NOT NULL,
  approved_by VARCHAR(150) NOT NULL,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, effective_date)
);

CREATE TABLE audit_logs (
  log_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(20) NOT NULL,
  record_id INTEGER NOT NULL,
  changed_by VARCHAR(100) NOT NULL,
  change_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  old_values TEXT,
  new_values TEXT,
  change_description TEXT
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_employees_status ON employees(employment_status);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_projects_start_date ON projects(start_date);
CREATE INDEX idx_project_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_time_tracking_employee ON time_tracking(employee_id);
CREATE INDEX idx_time_tracking_project ON time_tracking(project_id);
CREATE INDEX idx_time_tracking_date ON time_tracking(work_date);
CREATE INDEX idx_time_tracking_status ON time_tracking(status);
CREATE INDEX idx_performance_reviews_employee ON performance_reviews(employee_id);
CREATE INDEX idx_performance_reviews_date ON performance_reviews(review_date);
CREATE INDEX idx_salary_history_employee ON salary_history(employee_id);
CREATE INDEX idx_salary_history_date ON salary_history(effective_date);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_audit_logs_changed_by ON audit_logs(changed_by);
CREATE INDEX idx_role_permissions_role ON role_permissions(role_name);
CREATE INDEX idx_user_roles_username ON user_roles(username);
CREATE INDEX idx_user_roles_role ON user_roles(role_name);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1' NOCREATEDB;
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1' NOCREATEDB NOINHERIT;

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE role_permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_roles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE time_tracking TO app_admin;
GRANT ALL PRIVILEGES ON TABLE performance_reviews TO app_admin;
GRANT ALL PRIVILEGES ON TABLE salary_history TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE time_tracking TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE performance_reviews TO app_user;

GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE employees TO app_readonly;
GRANT SELECT ON TABLE projects TO app_readonly;
GRANT SELECT ON TABLE project_assignments TO app_readonly;
GRANT SELECT ON TABLE permissions TO app_readonly;
GRANT SELECT ON TABLE role_permissions TO app_readonly;
GRANT SELECT ON TABLE user_roles TO app_readonly;
GRANT SELECT ON TABLE time_tracking TO app_readonly;
GRANT SELECT ON TABLE performance_reviews TO app_readonly;
GRANT SELECT ON TABLE salary_history TO app_readonly;
GRANT SELECT ON TABLE audit_logs TO app_readonly;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

INSERT INTO permissions (permission_name, permission_description, resource_type, action_type) VALUES
('view_employees', 'Permission to view employee records', 'employees', 'read'),
('edit_employees', 'Permission to modify employee records', 'employees', 'write'),
('delete_employees', 'Permission to delete employee records', 'employees', 'delete'),
('view_projects', 'Permission to view project information', 'projects', 'read'),
('edit_projects', 'Permission to modify project information', 'projects', 'write'),
('delete_projects', 'Permission to delete project records', 'projects', 'delete'),
('view_time_tracking', 'Permission to view time tracking records', 'time_tracking', 'read'),
('submit_time_tracking', 'Permission to submit time tracking entries', 'time_tracking', 'write'),
('approve_time_tracking', 'Permission to approve time tracking entries', 'time_tracking', 'approve'),
('view_salary', 'Permission to view salary information', 'salary', 'read'),
('edit_salary', 'Permission to modify salary information', 'salary', 'write'),
('view_performance_reviews', 'Permission to view performance reviews', 'performance_reviews', 'read'),
('create_performance_reviews', 'Permission to create performance reviews', 'performance_reviews', 'write'),
('view_audit_logs', 'Permission to view audit logs', 'audit_logs', 'read');

INSERT INTO role_permissions (role_name, permission_id, granted_by) VALUES
('administrator', (SELECT permission_id FROM permissions WHERE permission_name = 'view_employees'), 'system'),
('administrator', (SELECT permission_id FROM permissions WHERE permission_name = 'edit_employees'), 'system'),
('administrator', (SELECT permission_id FROM permissions WHERE permission_name = 'delete_employees'), 'system'),
('administrator', (SELECT permission_id FROM permissions WHERE permission_name = 'view_projects'), 'system'),
('administrator', (SELECT permission_id FROM permissions WHERE permission_name = 'edit_projects'), 'system'),
('administrator', (SELECT permission_id FROM permissions WHERE permission_name = 'delete_projects'), 'system'),
('administrator', (SELECT permission_id FROM permissions WHERE permission_name = 'view_time_tracking'), 'system'),
('administrator', (SELECT permission_id FROM permissions WHERE permission_name = 'approve_time_tracking'), 'system'),
('administrator', (SELECT permission_id FROM permissions WHERE permission_name = 'view_salary'), 'system'),
('administrator', (SELECT permission_id FROM permissions WHERE permission_name = 'edit_salary'), 'system'),
('administrator', (SELECT permission_id FROM permissions WHERE permission_name = 'view_performance_reviews'), 'system'),
('administrator', (SELECT permission_id FROM permissions WHERE permission_name = 'create_performance_reviews'), 'system'),
('administrator', (SELECT permission_id FROM permissions WHERE permission_name = 'view_audit_logs'), 'system'),
('manager', (SELECT permission_id FROM permissions WHERE permission_name = 'view_employees'), 'system'),
('manager', (SELECT permission_id FROM permissions WHERE permission_name = 'view_projects'), 'system'),
('manager', (SELECT permission_id FROM permissions WHERE permission_name = 'edit_projects'), 'system'),
('manager', (SELECT permission_id FROM permissions WHERE permission_name = 'view_time_tracking'), 'system'),
('manager', (SELECT permission_id FROM permissions WHERE permission_name = 'approve_time_tracking'), 'system'),
('manager', (SELECT permission_id FROM permissions WHERE permission_name = 'view_performance_reviews'), 'system'),
('manager', (SELECT permission_id FROM permissions WHERE permission_name = 'create_performance_reviews'), 'system'),
('employee', (SELECT permission_id FROM permissions WHERE permission_name = 'view_employees'), 'system'),
('employee', (SELECT permission_id FROM permissions WHERE permission_name = 'view_projects'), 'system'),
('employee', (SELECT permission_id FROM permissions WHERE permission_name = 'submit_time_tracking'), 'system'),
('employee', (SELECT permission_id FROM permissions WHERE permission_name = 'view_time_tracking'), 'system');

INSERT INTO user_roles (username, role_name, assigned_by) VALUES
('app_admin', 'administrator', 'system'),
('app_user', 'employee', 'system'),
('app_readonly', 'viewer', 'system');