DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS department_budgets CASCADE;
DROP TABLE IF EXISTS employee_performance CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_readwrite;
DROP USER IF EXISTS app_admin;
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
  employee_id BIGSERIAL PRIMARY KEY,
  first_name VARCHAR(255) NOT NULL,
  last_name VARCHAR(255) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) NOT NULL CHECK (salary > 0),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE departments (
  department_id BIGSERIAL PRIMARY KEY,
  department_name VARCHAR(255) UNIQUE NOT NULL,
  description TEXT,
  budget_allocated NUMERIC(15, 2) NOT NULL CHECK (budget_allocated >= 0),
  manager_id BIGINT REFERENCES employees(employee_id) ON DELETE SET NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
  project_id BIGSERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  department_id BIGINT NOT NULL REFERENCES departments(department_id),
  project_status VARCHAR(50) DEFAULT 'PLANNING',
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2) NOT NULL CHECK (budget > 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
  assignment_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES projects(project_id),
  employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
  role_title VARCHAR(255) NOT NULL,
  assignment_date DATE NOT NULL,
  estimated_hours NUMERIC(10, 2) NOT NULL CHECK (estimated_hours > 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);
CREATE TABLE employee_performance (
  performance_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
  review_date DATE NOT NULL,
  performance_score NUMERIC(5, 2) NOT NULL CHECK (performance_score >= 0 AND performance_score <= 100),
  attendance_rate NUMERIC(5, 2) NOT NULL CHECK (attendance_rate >= 0 AND attendance_rate <= 100),
  comments TEXT,
  reviewer_id BIGINT NOT NULL REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE department_budgets (
  budget_id BIGSERIAL PRIMARY KEY,
  department_id BIGINT NOT NULL REFERENCES departments(department_id),
  fiscal_year INTEGER NOT NULL,
  budgeted_amount NUMERIC(15, 2) NOT NULL CHECK (budgeted_amount > 0),
  spent_amount NUMERIC(15, 2) DEFAULT 0 CHECK (spent_amount >= 0),
  remaining_amount NUMERIC(15, 2) GENERATED ALWAYS AS (budgeted_amount - spent_amount) STORED,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(department_id, fiscal_year)
);
CREATE TABLE role_assignments (
  role_assignment_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(255) NOT NULL,
  permission_level VARCHAR(100) NOT NULL,
  assigned_date DATE NOT NULL,
  revoked_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_permissions (
  permission_id BIGSERIAL PRIMARY KEY,
  role_name VARCHAR(255) NOT NULL,
  permission_name VARCHAR(255) NOT NULL,
  resource_type VARCHAR(255) NOT NULL,
  can_create BOOLEAN DEFAULT FALSE,
  can_read BOOLEAN DEFAULT FALSE,
  can_update BOOLEAN DEFAULT FALSE,
  can_delete BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_name, permission_name, resource_type)
);
CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  user_name VARCHAR(255) NOT NULL,
  action_type VARCHAR(100) NOT NULL,
  table_name VARCHAR(255) NOT NULL,
  record_id BIGINT,
  old_values JSONB,
  new_values JSONB,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  status VARCHAR(50) DEFAULT 'SUCCESS'
);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_employee_performance_employee_id ON employee_performance(employee_id);
CREATE INDEX idx_employee_performance_review_date ON employee_performance(review_date);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_user_permissions_role_name ON user_permissions(role_name);
CREATE INDEX idx_audit_logs_action_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_audit_logs_user_name ON audit_logs(user_name);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_readwrite;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_admin;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_readwrite;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL PRIVILEGES ON TABLES TO app_admin;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE ON SEQUENCES TO app_readwrite;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL PRIVILEGES ON SEQUENCES TO app_admin;