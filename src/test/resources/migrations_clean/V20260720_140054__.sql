DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOCREATEDB NOCREATEROLE;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOCREATEDB NOCREATEROLE NOINHERIT;

DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS department_budgets CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS employee_records CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS users CASCADE;

CREATE TABLE users (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  email VARCHAR(150) NOT NULL UNIQUE,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  date_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  date_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  account_status VARCHAR(50) DEFAULT 'pending'
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(200) NOT NULL UNIQUE,
  project_description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  budget_allocated NUMERIC(15,2) NOT NULL,
  budget_spent NUMERIC(15,2) DEFAULT 0.00,
  project_status VARCHAR(50) DEFAULT 'planning',
  created_by INTEGER NOT NULL REFERENCES users(user_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(150) NOT NULL UNIQUE,
  department_code VARCHAR(20) NOT NULL UNIQUE,
  manager_id INTEGER REFERENCES users(user_id),
  headquarters_location VARCHAR(200),
  established_date DATE,
  is_operational BOOLEAN DEFAULT TRUE,
  budget_year_2024 NUMERIC(15,2) DEFAULT 0.00,
  updated_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
  employee_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  job_title VARCHAR(150) NOT NULL,
  salary NUMERIC(12,2) NOT NULL,
  hire_date DATE NOT NULL,
  termination_date DATE,
  employment_status VARCHAR(50) DEFAULT 'active',
  manager_id INTEGER REFERENCES users(user_id),
  performance_rating NUMERIC(3,2),
  last_review_date DATE,
  record_created TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  record_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  role_on_project VARCHAR(100) NOT NULL,
  hours_allocated NUMERIC(8,2) DEFAULT 0.00,
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  assignment_status VARCHAR(50) DEFAULT 'active',
  contribution_percentage NUMERIC(5,2) DEFAULT 100.00,
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
commit;
CREATE TABLE department_budgets (
  budget_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  fiscal_year INTEGER NOT NULL,
  q1_budget NUMERIC(15,2) DEFAULT 0.00,
  q2_budget NUMERIC(15,2) DEFAULT 0.00,
  q3_budget NUMERIC(15,2) DEFAULT 0.00,
  q4_budget NUMERIC(15,2) DEFAULT 0.00,
  total_annual_budget NUMERIC(15,2),
  budget_notes TEXT,
  approved_by INTEGER REFERENCES users(user_id),
  approval_date TIMESTAMP,
  budget_created_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  budget_last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  permission_name VARCHAR(100) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  resource_id INTEGER,
  can_read BOOLEAN DEFAULT FALSE,
  can_write BOOLEAN DEFAULT FALSE,
  can_delete BOOLEAN DEFAULT FALSE,
  can_execute BOOLEAN DEFAULT FALSE,
  permission_level VARCHAR(50) DEFAULT 'restricted',
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by INTEGER REFERENCES users(user_id),
  expires_at TIMESTAMP
);

CREATE TABLE audit_logs (
  log_id SERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(user_id),
  action_type VARCHAR(100) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(200),
  action_status VARCHAR(50) DEFAULT 'completed'
);

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_created_by ON projects(created_by);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_departments_manager ON departments(manager_id);
CREATE INDEX idx_employee_user ON employee_records(user_id);
CREATE INDEX idx_employee_department ON employee_records(department_id);
CREATE INDEX idx_employee_status ON employee_records(employment_status);
CREATE INDEX idx_assignment_employee ON project_assignments(employee_id);
CREATE INDEX idx_assignment_project ON project_assignments(project_id);
CREATE INDEX idx_budget_department ON department_budgets(department_id);
CREATE INDEX idx_budget_year ON department_budgets(fiscal_year);
CREATE INDEX idx_permissions_user ON user_permissions(user_id);
CREATE INDEX idx_permissions_level ON user_permissions(permission_level);
CREATE INDEX idx_audit_user ON audit_logs(user_id);
CREATE INDEX idx_audit_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_audit_table ON audit_logs(table_name);

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
commit;
GRANT SELECT, INSERT, UPDATE ON users, projects, departments, employee_records, project_assignments, department_budgets, user_permissions TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON users, projects, departments, employee_records, project_assignments, department_budgets, audit_logs TO app_readonly;

ALTER TABLE users OWNER TO app_admin;
ALTER TABLE projects OWNER TO app_admin;
ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE employee_records OWNER TO app_admin;
ALTER TABLE project_assignments OWNER TO app_admin;
ALTER TABLE department_budgets OWNER TO app_admin;
ALTER TABLE user_permissions OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;

INSERT INTO users (username, email, first_name, last_name, account_status) VALUES
('admin_user', 'admin@complex_migration_db.local', 'Admin', 'User', 'active'),
('finance_manager', 'finance@complex_migration_db.local', 'Finance', 'Manager', 'active'),
('hr_coordinator', 'hr@complex_migration_db.local', 'Human', 'Resources', 'active');

INSERT INTO departments (department_name, department_code, manager_id, headquarters_location, established_date) VALUES
('Engineering', 'ENG', 1, 'San Francisco, CA', '2015-01-15'),
('Finance', 'FIN', 2, 'New York, NY', '2016-06-01'),
('Human Resources', 'HR', 3, 'Chicago, IL', '2014-03-20');

INSERT INTO projects (project_name, project_description, start_date, end_date, budget_allocated, created_by, project_status) VALUES
('Cloud Migration Initiative', 'Migrate legacy systems to cloud infrastructure', '2024-01-01', '2024-12-31', 500000.00, 1, 'in_progress'),
('Data Analytics Platform', 'Build comprehensive analytics dashboard for stakeholders', '2024-02-15', '2024-11-30', 350000.00, 1, 'planning');

INSERT INTO employee_records (user_id, department_id, job_title, salary, hire_date, employment_status) VALUES
(1, 1, 'Senior Engineer', 150000.00, '2015-02-01', 'active'),
(2, 2, 'Finance Director', 180000.00, '2016-07-15', 'active'),
(3, 3, 'HR Manager', 120000.00, '2014-04-10', 'active');

INSERT INTO project_assignments (employee_id, project_id, role_on_project, hours_allocated, assignment_start_date, assignment_status) VALUES
(1, 1, 'Technical Lead', 40.00, '2024-01-01', 'active'),
(2, 2, 'Budget Overseer', 20.00, '2024-02-15', 'active');

INSERT INTO department_budgets (department_id, fiscal_year, q1_budget, q2_budget, q3_budget, q4_budget, total_annual_budget, approved_by) VALUES
(1, 2024, 150000.00, 150000.00, 150000.00, 150000.00, 600000.00, 2),
(2, 2024, 100000.00, 100000.00, 100000.00, 100000.00, 400000.00, 2),
(3, 2024, 80000.00, 80000.00, 80000.00, 80000.00, 320000.00, 2);
commit;
INSERT INTO user_permissions (user_id, permission_name, resource_type, can_read, can_write, can_delete, can_execute, permission_level, granted_by) VALUES
(1, 'project_management', 'projects', TRUE, TRUE, TRUE, TRUE, 'admin', 1),
(2, 'budget_review', 'department_budgets', TRUE, TRUE, FALSE, FALSE, 'manager', 1),
(3, 'employee_management', 'employee_records', TRUE, TRUE, FALSE, FALSE, 'manager', 1);

INSERT INTO audit_logs (user_id, action_type, table_name, record_id, action_status) VALUES
(1, 'INSERT', 'users', 1, 'completed'),
(1, 'INSERT', 'departments', 1, 'completed'),
(1, 'INSERT', 'projects', 1, 'completed')