DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS department_budgets CASCADE;
DROP TABLE IF EXISTS employee_projects CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS app_finance;
CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  hire_date DATE NOT NULL,
  salary NUMERIC(10, 2) NOT NULL CHECK (salary > 0),
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(150) NOT NULL UNIQUE,
  description TEXT,
  manager_id INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
  budget_allocated NUMERIC(15, 2) DEFAULT 0 CHECK (budget_allocated >= 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(200) NOT NULL,
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
  project_status VARCHAR(50) DEFAULT 'PLANNING' CHECK (project_status IN ('PLANNING', 'ACTIVE', 'PAUSED', 'COMPLETED', 'CANCELLED')),
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2) NOT NULL CHECK (budget >= 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employee_projects (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE RESTRICT,
  role_on_project VARCHAR(100) NOT NULL,
  allocation_percentage NUMERIC(5, 2) CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
  assignment_date DATE DEFAULT CURRENT_DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, project_id)
);
CREATE TABLE department_budgets (
  budget_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
  fiscal_year INTEGER NOT NULL,
  allocated_amount NUMERIC(15, 2) NOT NULL CHECK (allocated_amount > 0),
  spent_amount NUMERIC(15, 2) DEFAULT 0 CHECK (spent_amount >= 0),
  remaining_amount NUMERIC(15, 2) GENERATED ALWAYS AS (allocated_amount - spent_amount) STORED,
  budget_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (budget_status IN ('ACTIVE', 'FROZEN', 'CLOSED')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(department_id, fiscal_year)
);
CREATE TABLE role_assignments (
  role_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  role_name VARCHAR(100) NOT NULL,
  permission_level VARCHAR(50) NOT NULL CHECK (permission_level IN ('VIEWER', 'EDITOR', 'ADMIN', 'SUPER_ADMIN')),
  assigned_date DATE DEFAULT CURRENT_DATE,
  expiry_date DATE,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES role_assignments(role_id) ON DELETE RESTRICT,
  permission_name VARCHAR(100) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  can_read BOOLEAN DEFAULT false,
  can_write BOOLEAN DEFAULT false,
  can_delete BOOLEAN DEFAULT false,
  can_execute BOOLEAN DEFAULT false,
  granted_date DATE DEFAULT CURRENT_DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_id, permission_name, resource_type)
);
CREATE TABLE audit_log (
  log_id SERIAL PRIMARY KEY,
  user_name VARCHAR(100) NOT NULL,
  action_performed VARCHAR(255) NOT NULL,
  table_affected VARCHAR(100) NOT NULL,
  old_values TEXT,
  new_values TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255)
);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_departments_manager_id ON departments(manager_id);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_employee_projects_employee_id ON employee_projects(employee_id);
CREATE INDEX idx_employee_projects_project_id ON employee_projects(project_id);
CREATE INDEX idx_department_budgets_fiscal_year ON department_budgets(fiscal_year);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_permission_level ON role_assignments(permission_level);
CREATE INDEX idx_user_permissions_role_id ON user_permissions(role_id);
CREATE INDEX idx_audit_log_user_name ON audit_log(user_name);
CREATE INDEX idx_audit_log_action_timestamp ON audit_log(action_timestamp);
CREATE INDEX idx_audit_log_table_affected ON audit_log(table_affected);
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_finance WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_readonly;
GRANT CONNECT ON DATABASE postgres TO app_developer;
GRANT CONNECT ON DATABASE postgres TO app_finance;
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_developer;
GRANT USAGE ON SCHEMA public TO app_finance;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;
GRANT SELECT, INSERT, UPDATE ON employees, projects, departments, employee_projects TO app_developer;
GRANT SELECT ON role_assignments, user_permissions, audit_log TO app_developer;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_developer;
GRANT SELECT, UPDATE ON department_budgets TO app_finance;
GRANT SELECT ON employees, departments, projects, employee_projects TO app_finance;
GRANT INSERT, SELECT ON audit_log TO app_finance;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_finance;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO app_admin;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_developer;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, UPDATE ON TABLES TO app_finance;
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES
  ('John', 'Doe', 'john.doe@company.com', '2020-01-15', 85000),
  ('Jane', 'Smith', 'jane.smith@company.com', '2021-03-22', 92000),
  ('Robert', 'Johnson', 'robert.johnson@company.com', '2019-07-10', 78000);
INSERT INTO departments (department_name, description, manager_id, budget_allocated) VALUES
  ('Engineering', 'Software and hardware development', 1, 500000),
  ('Finance', 'Financial operations and analysis', 2, 250000),
  ('Human Resources', 'Recruitment and employee management', 3, 150000);
INSERT INTO projects (project_name, department_id, project_status, start_date, end_date, budget) VALUES
  ('Mobile App Redesign', 1, 'ACTIVE', '2024-01-10', '2024-06-30', 75000),
  ('Financial Dashboard', 2, 'PLANNING', '2024-02-01', '2024-09-15', 120000),
  ('HR Portal Upgrade', 3, 'ACTIVE', '2024-01-20', '2024-05-30', 95000);
INSERT INTO employee_projects (employee_id, project_id, role_on_project, allocation_percentage) VALUES
  (1, 1, 'Lead Developer', 80),
  (2, 2, 'Project Manager', 60),
  (3, 3, 'Technical Lead', 75);
INSERT INTO department_budgets (department_id, fiscal_year, allocated_amount, spent_amount, budget_status) VALUES
  (1, 2024, 500000, 125000, 'ACTIVE'),
  (2, 2024, 250000, 45000, 'ACTIVE'),
  (3, 2024, 150000, 28000, 'ACTIVE');
INSERT INTO role_assignments (employee_id, role_name, permission_level, assigned_date, is_active) VALUES
  (1, 'Senior Developer', 'ADMIN', CURRENT_DATE, true),
  (2, 'Finance Manager', 'EDITOR', CURRENT_DATE, true),
  (3, 'HR Director', 'ADMIN', CURRENT_DATE, true);
INSERT INTO user_permissions (role_id, permission_name, resource_type, can_read, can_write, can_delete, can_execute) VALUES
  (1, 'manage_projects', 'projects', true, true, true, false),
  (1, 'manage_employees', 'employees', true, true, false, false),
  (2, 'manage_budgets', 'budgets', true, true, false, false),
  (2, 'view_reports', 'reports', true, false, false, true),
  (3, 'manage_roles', 'roles', true, true, true, false),
  (3, 'manage_permissions', 'permissions', true, true, true, false);
INSERT INTO audit_log (user_name, action_performed, table_affected, new_values, ip_address, session_id) VALUES
  ('app_admin', 'CREATE_TABLE', 'employees', '{"employee_id":1}', '192.168.1.100', 'session_001'),
  ('app_developer', 'INSERT_RECORD', 'projects', '{"project_id":1}', '192.168.1.101', 'session_002'),
  ('app_finance', 'UPDATE_RECORD', 'department_budgets', '{"spent_amount":125000}', '192.168.1.102', 'session_003');