DROP TABLE IF EXISTS user_activity_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_allocations CASCADE;
DROP TABLE IF EXISTS department_budgets CASCADE;
DROP TABLE IF EXISTS employee_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS resources CASCADE;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_readwrite;
DROP USER IF EXISTS app_admin;

CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readwrite WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE resources (
  resource_id SERIAL PRIMARY KEY,
  resource_name VARCHAR(255) NOT NULL UNIQUE,
  resource_type VARCHAR(100) NOT NULL CHECK (resource_type IN ('COMPUTING', 'STORAGE', 'NETWORK', 'DATABASE', 'SECURITY', 'MONITORING')),
  total_capacity DECIMAL(15,2) NOT NULL CHECK (total_capacity > 0),
  available_capacity DECIMAL(15,2) NOT NULL CHECK (available_capacity >= 0),
  cost_per_unit DECIMAL(12,4) NOT NULL CHECK (cost_per_unit >= 0),
  last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  manager_email VARCHAR(255),
  budget_year INTEGER DEFAULT EXTRACT(YEAR FROM CURRENT_DATE),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  position_title VARCHAR(150),
  salary DECIMAL(12,2) CHECK (salary > 0),
  hire_date DATE NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  resource_id INTEGER NOT NULL REFERENCES resources(resource_id),
  assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  assignment_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE' CHECK (assignment_status IN ('ACTIVE', 'PAUSED', 'COMPLETED', 'CANCELLED')),
  hours_allocated DECIMAL(10,2) CHECK (hours_allocated > 0),
  priority_level VARCHAR(20) CHECK (priority_level IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
  completion_percentage DECIMAL(5,2) DEFAULT 0 CHECK (completion_percentage >= 0 AND completion_percentage <= 100),
  UNIQUE(employee_id, resource_id)
);

CREATE TABLE department_budgets (
  budget_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  budget_year INTEGER NOT NULL,
  total_allocated_budget DECIMAL(15,2) NOT NULL CHECK (total_allocated_budget > 0),
  spent_amount DECIMAL(15,2) DEFAULT 0 CHECK (spent_amount >= 0),
  remaining_budget DECIMAL(15,2) GENERATED ALWAYS AS (total_allocated_budget - spent_amount) STORED,
  budget_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (budget_status IN ('ACTIVE', 'FROZEN', 'CLOSED', 'ARCHIVED')),
  last_review_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(department_id, budget_year)
);

CREATE TABLE resource_allocations (
  allocation_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  resource_id INTEGER NOT NULL REFERENCES resources(resource_id),
  allocated_capacity DECIMAL(15,2) NOT NULL CHECK (allocated_capacity > 0),
  allocation_start_date DATE NOT NULL,
  allocation_end_date DATE,
  allocation_cost DECIMAL(15,2) NOT NULL CHECK (allocation_cost >= 0),
  allocation_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE' CHECK (allocation_status IN ('ACTIVE', 'SUSPENDED', 'EXPIRED', 'PENDING')),
  utilization_percentage DECIMAL(5,2) DEFAULT 0 CHECK (utilization_percentage >= 0 AND utilization_percentage <= 100),
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(department_id, resource_id, allocation_start_date)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  resource_id INTEGER NOT NULL REFERENCES resources(resource_id),
  department_id INTEGER REFERENCES departments(department_id),
  permission_type VARCHAR(100) NOT NULL CHECK (permission_type IN ('SELECT', 'INSERT', 'UPDATE', 'DELETE', 'EXECUTE', 'GRANT', 'MANAGE')),
  grantee_role VARCHAR(100) NOT NULL,
  granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expires_at TIMESTAMP,
  is_revoked BOOLEAN DEFAULT FALSE,
  revoked_at TIMESTAMP,
  revoke_reason VARCHAR(500),
  UNIQUE(resource_id, department_id, permission_type, grantee_role)
);

CREATE TABLE user_activity_logs (
  log_id BIGSERIAL PRIMARY KEY,
  username VARCHAR(255) NOT NULL,
  action_performed VARCHAR(500) NOT NULL,
  affected_table_name VARCHAR(100),
  affected_record_id INTEGER,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  action_status VARCHAR(50) CHECK (action_status IN ('SUCCESS', 'FAILURE', 'PARTIAL')),
  error_message TEXT,
  ip_address VARCHAR(45),
  session_id VARCHAR(255),
  additional_context JSONB
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employee_assignments_employee_id ON employee_assignments(employee_id);
CREATE INDEX idx_employee_assignments_resource_id ON employee_assignments(resource_id);
CREATE INDEX idx_employee_assignments_status ON employee_assignments(assignment_status);
CREATE INDEX idx_department_budgets_department_year ON department_budgets(department_id, budget_year);
CREATE INDEX idx_resource_allocations_department ON resource_allocations(department_id);
CREATE INDEX idx_resource_allocations_resource ON resource_allocations(resource_id);
CREATE INDEX idx_resource_allocations_dates ON resource_allocations(allocation_start_date, allocation_end_date);
CREATE INDEX idx_user_permissions_resource ON user_permissions(resource_id);
CREATE INDEX idx_user_permissions_department ON user_permissions(department_id);
CREATE INDEX idx_user_activity_logs_timestamp ON user_activity_logs(action_timestamp);
CREATE INDEX idx_user_activity_logs_username ON user_activity_logs(username);
CREATE INDEX idx_user_activity_logs_context ON user_activity_logs USING GIN(additional_context);

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_readwrite;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON employees TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON departments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON resources TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON employee_assignments TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON department_budgets TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON resource_allocations TO app_readwrite;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_readwrite;
GRANT SELECT ON user_activity_logs TO app_readwrite;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_readwrite;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_readwrite;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO app_admin;

INSERT INTO resources (resource_name, resource_type, total_capacity, available_capacity, cost_per_unit)
VALUES
  ('Computing Cluster Alpha', 'COMPUTING', 1000.00, 750.00, 25.50),
  ('Storage System Beta', 'STORAGE', 5000.00, 3200.00, 10.75),
  ('Network Gateway', 'NETWORK', 10000.00, 8500.00, 5.25),
  ('Primary Database', 'DATABASE', 2000.00, 1500.00, 15.99),
  ('Security Scanner Pro', 'SECURITY', 500.00, 450.00, 50.00),
  ('Monitoring Platform', 'MONITORING', 1500.00, 1200.00, 8.50);

INSERT INTO departments (department_name, department_code, manager_email, is_active)
VALUES
  ('Engineering', 'ENG', 'john.doe@company.com', TRUE),
  ('Operations', 'OPS', 'jane.smith@company.com', TRUE),
  ('Data Science', 'DS', 'mike.wilson@company.com', TRUE),
  ('Security', 'SEC', 'sarah.jones@company.com', TRUE);

INSERT INTO employees (first_name, last_name, email, department_id, position_title, salary, hire_date, is_active)
VALUES
  ('John', 'Anderson', 'john.anderson@company.com', 1, 'Senior Engineer', 95000.00, '2019-03-15', TRUE),
  ('Emily', 'Carter', 'emily.carter@company.com', 1, 'Software Engineer', 78000.00, '2021-06-20', TRUE),
  ('Robert', 'Martinez', 'robert.martinez@company.com', 2, 'Operations Manager', 85000.00, '2020-01-10', TRUE),
  ('Lisa', 'Thompson', 'lisa.thompson@company.com', 3, 'Data Scientist', 92000.00, '2020-09-05', TRUE),
  ('David', 'Lee', 'david.lee@company.com', 4, 'Security Engineer', 88000.00, '2021-02-14', TRUE);