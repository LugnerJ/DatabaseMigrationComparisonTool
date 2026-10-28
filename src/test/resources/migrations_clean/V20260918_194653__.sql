DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS read_only_user;
DROP USER IF EXISTS admin_user;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00 CHECK (budget >= 0),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) NOT NULL CHECK (salary > 0),
  is_active BOOLEAN NOT NULL DEFAULT true,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT NOT NULL,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2) NOT NULL CHECK (budget >= 0),
  status VARCHAR(50) NOT NULL DEFAULT 'planning' CHECK (status IN ('planning', 'active', 'on_hold', 'completed', 'cancelled')),
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_on_project VARCHAR(100) NOT NULL,
  allocation_percentage NUMERIC(5, 2) NOT NULL CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
  assigned_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  unassigned_date TIMESTAMP
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  assigned_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  revoked_date TIMESTAMP,
  assigned_by INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  resource_name VARCHAR(100) NOT NULL,
  action VARCHAR(50) NOT NULL,
  can_read BOOLEAN NOT NULL DEFAULT false,
  can_write BOOLEAN NOT NULL DEFAULT false,
  can_delete BOOLEAN NOT NULL DEFAULT false,
  can_execute BOOLEAN NOT NULL DEFAULT false,
  created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_name, resource_name, action)
);

CREATE TABLE audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  user_name VARCHAR(255) NOT NULL,
  action_type VARCHAR(100) NOT NULL,
  table_name VARCHAR(100),
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  status VARCHAR(50) NOT NULL DEFAULT 'success' CHECK (status IN ('success', 'failure', 'warning')),
  error_message TEXT
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_user_permissions_role_name ON user_permissions(role_name);
CREATE INDEX idx_audit_logs_user_name ON audit_logs(user_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO read_only_user;
GRANT CONNECT ON DATABASE postgres TO admin_user;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO read_only_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;

GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON employees TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON project_assignments TO read_only_user;
GRANT SELECT ON role_assignments TO read_only_user;
GRANT SELECT ON user_permissions TO read_only_user;
GRANT SELECT ON audit_logs TO read_only_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

INSERT INTO departments (department_name, description, budget) VALUES
  ('Engineering', 'Software and hardware development department', 500000.00),
  ('Sales', 'Sales and business development department', 300000.00),
  ('Marketing', 'Marketing and communications department', 200000.00),
  ('Human Resources', 'Human resources and recruitment department', 150000.00),
  ('Finance', 'Financial planning and accounting department', 180000.00);

INSERT INTO employees (first_name, last_name, email, phone, department_id, hire_date, salary, is_active) VALUES
  ('John', 'Smith', 'john.smith@company.com', '555-0101', 1, '2020-01-15', 95000.00, true),
  ('Jane', 'Doe', 'jane.doe@company.com', '555-0102', 2, '2019-06-20', 85000.00, true),
  ('Michael', 'Johnson', 'michael.johnson@company.com', '555-0103', 1, '2021-03-10', 105000.00, true),
  ('Sarah', 'Williams', 'sarah.williams@company.com', '555-0104', 3, '2020-09-01', 75000.00, true),
  ('David', 'Brown', 'david.brown@company.com', '555-0105', 4, '2018-11-12', 70000.00, true);

INSERT INTO projects (project_name, description, department_id, start_date, end_date, budget, status) VALUES
  ('Mobile App Development', 'Development of cross-platform mobile application with advanced features', 1, '2024-01-01', '2024-12-31', 250000.00, 'active'),
  ('Market Expansion Initiative', 'Strategic market expansion and customer acquisition campaign', 2, '2024-02-01', '2024-11-30', 150000.00, 'active'),
  ('Brand Redesign Project', 'Complete rebranding of company identity and marketing materials', 3, '2024-03-15', '2024-08-15', 75000.00, 'planning'),
  ('Infrastructure Upgrade', 'Upgrade of existing IT infrastructure and security systems', 1, '2024-04-01', '2024-09-30', 180000.00, 'planning'),
  ('Talent Acquisition Drive', 'Major recruitment and talent acquisition initiative for growth', 4, '2024-01-10', NULL, 95000.00, 'active');

INSERT INTO project_assignments (project_id, employee_id, role_on_project, allocation_percentage, assigned_date) VALUES
  (1, 1, 'Lead Developer', 100.00, CURRENT_TIMESTAMP),
  (1, 3, 'Senior Developer', 80.00, CURRENT_TIMESTAMP),
  (2, 2, 'Sales Lead', 100.00, CURRENT_TIMESTAMP),
  (3, 4, 'Marketing Manager', 90.00, CURRENT_TIMESTAMP),
  (4, 1, 'Technical Architect', 60.00, CURRENT_TIMESTAMP),
  (5, 5, 'Recruitment Manager', 85.00, CURRENT_TIMESTAMP);

INSERT INTO role_assignments (employee_id, role_name, assigned_date, assigned_by) VALUES
  (1, 'Senior Engineer', CURRENT_TIMESTAMP, NULL),
  (2, 'Sales Manager', CURRENT_TIMESTAMP, NULL),
  (3, 'Team Lead', CURRENT_TIMESTAMP, 1),
  (4, 'Marketing Specialist', CURRENT_TIMESTAMP, NULL),
  (5, 'HR Manager', CURRENT_TIMESTAMP, NULL);

INSERT INTO user_permissions (role_name, resource_name, action, can_read, can_write, can_delete, can_execute) VALUES
  ('Senior Engineer', 'projects', 'manage', true, true, false, true),
  ('Senior Engineer', 'employees', 'view', true, false, false, false),
  ('Sales Manager', 'projects', 'view', true, true, false, false),
  ('Sales Manager', 'employees', 'view', true, false, false, false),
  ('Team Lead', 'projects', 'manage', true, true, false, true),
  ('Team Lead', 'audit_logs', 'view', true, false, false, false),
  ('Marketing Specialist', 'projects', 'view', true, false, false, false),
  ('HR Manager', 'employees', 'manage', true, true, true, true),
  ('HR Manager', 'role_assignments', 'manage', true, true, false, true);