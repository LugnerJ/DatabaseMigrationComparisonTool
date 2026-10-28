DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_allocations CASCADE;
DROP TABLE IF EXISTS department_budgets CASCADE;
DROP TABLE IF EXISTS employee_records CASCADE;
DROP TABLE IF EXISTS company_divisions CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS audit_user;
DROP USER IF EXISTS readonly_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_divisions (
  division_id SERIAL PRIMARY KEY,
  division_name VARCHAR(255) NOT NULL UNIQUE,
  division_code VARCHAR(10) NOT NULL UNIQUE,
  established_date DATE NOT NULL,
  headquarters_location VARCHAR(255),
  annual_budget NUMERIC(15, 2) NOT NULL CHECK (annual_budget > 0),
  head_count INTEGER NOT NULL DEFAULT 0 CHECK (head_count >= 0),
  status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE' CHECK (status IN ('ACTIVE', 'INACTIVE', 'SUSPENDED')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
  employee_id SERIAL PRIMARY KEY,
  division_id INTEGER NOT NULL REFERENCES company_divisions(division_id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  termination_date DATE,
  employment_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE', 'TERMINATED', 'ON_LEAVE', 'RETIRED')),
  job_title VARCHAR(150) NOT NULL,
  salary NUMERIC(12, 2) NOT NULL CHECK (salary > 0),
  manager_id INTEGER REFERENCES employee_records(employee_id),
  department_code VARCHAR(10),
  is_executive BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budgets (
  budget_id SERIAL PRIMARY KEY,
  division_id INTEGER NOT NULL REFERENCES company_divisions(division_id),
  fiscal_year INTEGER NOT NULL CHECK (fiscal_year >= 2000 AND fiscal_year <= 2099),
  total_allocated NUMERIC(15, 2) NOT NULL CHECK (total_allocated > 0),
  spent_amount NUMERIC(15, 2) NOT NULL DEFAULT 0 CHECK (spent_amount >= 0),
  remaining_balance NUMERIC(15, 2) GENERATED ALWAYS AS (total_allocated - spent_amount) STORED,
  budget_status VARCHAR(50) NOT NULL DEFAULT 'PLANNED' CHECK (budget_status IN ('PLANNED', 'APPROVED', 'ACTIVE', 'CLOSED')),
  approval_date DATE,
  approved_by_employee_id INTEGER REFERENCES employee_records(employee_id),
  notes TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(division_id, fiscal_year)
);

CREATE TABLE resource_allocations (
  allocation_id SERIAL PRIMARY KEY,
  budget_id INTEGER NOT NULL REFERENCES department_budgets(budget_id),
  employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
  resource_type VARCHAR(100) NOT NULL CHECK (resource_type IN ('EQUIPMENT', 'SOFTWARE', 'TRAINING', 'TRAVEL', 'SUPPLIES', 'INFRASTRUCTURE', 'CONSULTING')),
  allocation_amount NUMERIC(12, 2) NOT NULL CHECK (allocation_amount > 0),
  allocation_percentage NUMERIC(5, 2) NOT NULL DEFAULT 100 CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
  start_date DATE NOT NULL,
  end_date DATE,
  justification TEXT NOT NULL,
  approval_status VARCHAR(50) NOT NULL DEFAULT 'PENDING' CHECK (approval_status IN ('PENDING', 'APPROVED', 'REJECTED', 'CANCELLED')),
  approved_by_employee_id INTEGER REFERENCES employee_records(employee_id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_date_range CHECK (end_date IS NULL OR end_date > start_date)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
  permission_type VARCHAR(100) NOT NULL CHECK (permission_type IN ('READ', 'WRITE', 'DELETE', 'APPROVE', 'ADMIN', 'AUDIT')),
  resource_scope VARCHAR(255) NOT NULL,
  granted_date DATE NOT NULL DEFAULT CURRENT_DATE,
  revoked_date DATE,
  granted_by_employee_id INTEGER REFERENCES employee_records(employee_id),
  permission_reason TEXT NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_revocation CHECK (revoked_date IS NULL OR revoked_date >= granted_date)
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(10) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
  record_id INTEGER NOT NULL,
  changed_by_employee_id INTEGER REFERENCES employee_records(employee_id),
  changed_by_user VARCHAR(100),
  old_values JSONB,
  new_values JSONB,
  change_reason TEXT,
  timestamp_utc TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_identifier VARCHAR(255)
);

CREATE INDEX idx_employee_division ON employee_records(division_id);
CREATE INDEX idx_employee_email ON employee_records(email_address);
CREATE INDEX idx_employee_status ON employee_records(employment_status);
CREATE INDEX idx_employee_manager ON employee_records(manager_id);
CREATE INDEX idx_budget_division_fiscal ON department_budgets(division_id, fiscal_year);
CREATE INDEX idx_allocation_budget ON resource_allocations(budget_id);
CREATE INDEX idx_allocation_employee ON resource_allocations(employee_id);
CREATE INDEX idx_allocation_status ON resource_allocations(approval_status);
CREATE INDEX idx_permission_employee ON user_permissions(employee_id);
CREATE INDEX idx_permission_active ON user_permissions(is_active, employee_id);
CREATE INDEX idx_audit_table_record ON audit_logs(table_name, record_id);
CREATE INDEX idx_audit_timestamp ON audit_logs(timestamp_utc);
CREATE INDEX idx_audit_operation ON audit_logs(operation_type);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO audit_user;
GRANT USAGE ON SCHEMA public TO readonly_user;

GRANT SELECT, INSERT, UPDATE ON company_divisions TO app_user;
GRANT SELECT, INSERT, UPDATE ON employee_records TO app_user;
GRANT SELECT, INSERT, UPDATE ON department_budgets TO app_user;
GRANT SELECT, INSERT, UPDATE ON resource_allocations TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT USAGE, SELECT ON SEQUENCE company_divisions_division_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE employee_records_employee_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE department_budgets_budget_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE resource_allocations_allocation_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO app_user;

GRANT SELECT ON company_divisions TO audit_user;
GRANT SELECT ON employee_records TO audit_user;
GRANT SELECT ON department_budgets TO audit_user;
GRANT SELECT ON resource_allocations TO audit_user;
GRANT SELECT ON user_permissions TO audit_user;
GRANT INSERT ON audit_logs TO audit_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_audit_id_seq TO audit_user;

GRANT SELECT ON company_divisions TO readonly_user;
GRANT SELECT ON employee_records TO readonly_user;
GRANT SELECT ON department_budgets TO readonly_user;
GRANT SELECT ON resource_allocations TO readonly_user;
GRANT SELECT ON user_permissions TO readonly_user;
GRANT SELECT ON audit_logs TO readonly_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO readonly_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT ON TABLES TO audit_user;