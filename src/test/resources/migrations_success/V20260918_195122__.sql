DROP TABLE IF EXISTS audit_log;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS department_budgets;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_analyst;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
  id SERIAL PRIMARY KEY,
  username VARCHAR(255) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  last_login TIMESTAMP
);

CREATE TABLE departments (
  id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  budget_allocation NUMERIC(12, 2) NOT NULL,
  manager_id INTEGER REFERENCES users(id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  description TEXT
);

CREATE TABLE employees (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id),
  department_id INTEGER NOT NULL REFERENCES departments(id),
  job_title VARCHAR(255) NOT NULL,
  salary NUMERIC(10, 2) NOT NULL,
  hire_date DATE NOT NULL,
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL UNIQUE,
  department_id INTEGER NOT NULL REFERENCES departments(id),
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(12, 2) NOT NULL,
  status VARCHAR(50) DEFAULT 'PLANNING',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_milestones (
  id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(id),
  milestone_name VARCHAR(255) NOT NULL,
  due_date DATE NOT NULL,
  completion_date DATE,
  milestone_status VARCHAR(50) DEFAULT 'PENDING',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_assignments (
  id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  project_id INTEGER NOT NULL REFERENCES projects(id),
  assigned_date DATE NOT NULL,
  unassigned_date DATE,
  role_on_project VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budgets (
  id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(id),
  fiscal_year INTEGER NOT NULL,
  allocated_amount NUMERIC(12, 2) NOT NULL,
  spent_amount NUMERIC(12, 2) DEFAULT 0.00,
  remaining_amount NUMERIC(12, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(id),
  permission_name VARCHAR(255) NOT NULL,
  resource_type VARCHAR(100),
  resource_id INTEGER,
  granted_by INTEGER REFERENCES users(id),
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expires_at TIMESTAMP,
  is_revoked BOOLEAN DEFAULT FALSE,
  revoked_at TIMESTAMP,
  revoked_by INTEGER REFERENCES users(id)
);

CREATE TABLE audit_log (
  id SERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES users(id),
  action_type VARCHAR(100) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER,
  old_values JSON,
  new_values JSON,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent VARCHAR(500)
);

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_employees_user_id ON employees(user_id);
CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_departments_manager_id ON departments(manager_id);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_project_milestones_project_id ON project_milestones(project_id);
CREATE INDEX idx_employee_assignments_employee_id ON employee_assignments(employee_id);
CREATE INDEX idx_employee_assignments_project_id ON employee_assignments(project_id);
CREATE INDEX idx_department_budgets_department_id ON department_budgets(department_id);
CREATE INDEX idx_department_budgets_fiscal_year ON department_budgets(fiscal_year);
CREATE INDEX idx_user_permissions_user_id ON user_permissions(user_id);
CREATE INDEX idx_audit_log_user_id ON audit_log(user_id);
CREATE INDEX idx_audit_log_table_name ON audit_log(table_name);

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_readonly;
GRANT CONNECT ON DATABASE postgres TO app_analyst;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_analyst;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_analyst;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_admin;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_analyst;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_analyst;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

REVOKE DELETE ON ALL TABLES IN SCHEMA public FROM app_analyst;

INSERT INTO users (username, email, is_active) VALUES ('system_admin', 'admin@company.local', TRUE);
INSERT INTO users (username, email, is_active) VALUES ('department_lead', 'lead@company.local', TRUE);
INSERT INTO users (username, email, is_active) VALUES ('project_manager', 'pm@company.local', TRUE);

INSERT INTO departments (department_name, budget_allocation, manager_id, description) 
VALUES ('Engineering', 500000.00, 1, 'Software and hardware development department');

INSERT INTO departments (department_name, budget_allocation, manager_id, description) 
VALUES ('Operations', 300000.00, 2, 'Day-to-day operations and infrastructure management');

INSERT INTO employees (user_id, department_id, job_title, salary, hire_date, employment_status) 
VALUES (1, 1, 'Senior Software Engineer', 120000.00, '2020-01-15', 'ACTIVE');

INSERT INTO projects (project_name, department_id, start_date, budget, status) 
VALUES ('Mobile App Development', 1, '2024-01-01', 250000.00, 'PLANNING');

INSERT INTO department_budgets (department_id, fiscal_year, allocated_amount, spent_amount) 
VALUES (1, 2024, 500000.00, 125000.00);

UPDATE department_budgets SET remaining_amount = allocated_amount - spent_amount WHERE fiscal_year = 2024 AND department_id = 1;

INSERT INTO user_permissions (user_id, permission_name, resource_type, granted_by) 
VALUES (1, 'ADMIN_ACCESS', 'SYSTEM', 1);

INSERT INTO user_permissions (user_id, permission_name, resource_type, resource_id, granted_by) 
VALUES (2, 'MANAGE_DEPARTMENT', 'DEPARTMENT', 1, 1);

INSERT INTO user_permissions (user_id, permission_name, resource_type, resource_id, granted_by) 
VALUES (3, 'MANAGE_PROJECT', 'PROJECT', 1, 1);

INSERT INTO audit_log (user_id, action_type, table_name, record_id, action_timestamp) 
VALUES (1, 'CREATE', 'users', 1, CURRENT_TIMESTAMP);

INSERT INTO audit_log (user_id, action_type, table_name, record_id, action_timestamp) 
VALUES (1, 'CREATE', 'departments', 1, CURRENT_TIMESTAMP);

INSERT INTO audit_log (user_id, action_type, table_name, record_id, action_timestamp) 
VALUES (1, 'CREATE', 'projects', 1, CURRENT_TIMESTAMP);