DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS transaction_details CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS department_budgets CASCADE;
DROP TABLE IF EXISTS employee_records CASCADE;
DROP TABLE IF EXISTS company_divisions CASCADE;
DROP TABLE IF EXISTS system_audit CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS financial_officer;
DROP USER IF EXISTS operations_manager;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER financial_officer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER operations_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_divisions (
  division_id SERIAL PRIMARY KEY,
  division_name VARCHAR(255) NOT NULL UNIQUE,
  division_code CHAR(5) NOT NULL UNIQUE,
  established_date DATE NOT NULL,
  headquarters_location VARCHAR(255) NOT NULL,
  budget_allocation NUMERIC(15, 2) NOT NULL,
  active_status BOOLEAN DEFAULT true,
  created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  modified_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_records (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  termination_date DATE,
  employment_status VARCHAR(50) NOT NULL,
  job_title VARCHAR(100) NOT NULL,
  salary NUMERIC(12, 2) NOT NULL,
  division_id INTEGER NOT NULL REFERENCES company_divisions(division_id),
  manager_id INTEGER REFERENCES employee_records(employee_id),
  department_code VARCHAR(10) NOT NULL,
  performance_rating NUMERIC(3, 2),
  last_review_date DATE,
  created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  modified_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budgets (
  budget_id SERIAL PRIMARY KEY,
  budget_year INTEGER NOT NULL,
  department_code VARCHAR(10) NOT NULL,
  division_id INTEGER NOT NULL REFERENCES company_divisions(division_id),
  allocated_amount NUMERIC(15, 2) NOT NULL,
  spent_amount NUMERIC(15, 2) NOT NULL DEFAULT 0,
  remaining_amount NUMERIC(15, 2) GENERATED ALWAYS AS (allocated_amount - spent_amount) STORED,
  budget_status VARCHAR(50) NOT NULL,
  approval_date DATE,
  approved_by_employee_id INTEGER REFERENCES employee_records(employee_id),
  notes TEXT,
  created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  modified_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(100) NOT NULL UNIQUE,
  permission_description TEXT NOT NULL,
  resource_type VARCHAR(50) NOT NULL,
  operation_type VARCHAR(50) NOT NULL,
  permission_level VARCHAR(50) NOT NULL,
  is_active BOOLEAN DEFAULT true,
  created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  modified_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE transaction_details (
  transaction_id BIGSERIAL PRIMARY KEY,
  transaction_type VARCHAR(50) NOT NULL,
  transaction_date TIMESTAMP WITH TIME ZONE NOT NULL,
  amount NUMERIC(15, 2) NOT NULL,
  currency_code VARCHAR(3) DEFAULT 'USD',
  source_account VARCHAR(50) NOT NULL,
  destination_account VARCHAR(50) NOT NULL,
  department_code VARCHAR(10) NOT NULL,
  division_id INTEGER NOT NULL REFERENCES company_divisions(division_id),
  initiated_by_employee_id INTEGER NOT NULL REFERENCES employee_records(employee_id),
  approved_by_employee_id INTEGER REFERENCES employee_records(employee_id),
  transaction_status VARCHAR(50) NOT NULL,
  reference_number VARCHAR(100) UNIQUE NOT NULL,
  description TEXT,
  created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  modified_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  audit_timestamp TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  user_account_name VARCHAR(100) NOT NULL,
  action_performed VARCHAR(100) NOT NULL,
  affected_table_name VARCHAR(100) NOT NULL,
  affected_record_id INTEGER,
  old_value_data TEXT,
  new_value_data TEXT,
  ip_address_source VARCHAR(45),
  session_identifier VARCHAR(255),
  audit_status VARCHAR(50) NOT NULL,
  severity_level VARCHAR(50) NOT NULL DEFAULT 'INFO',
  created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_audit (
  system_audit_id BIGSERIAL PRIMARY KEY,
  audit_event_type VARCHAR(100) NOT NULL,
  event_timestamp TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  system_component_name VARCHAR(100) NOT NULL,
  status_code VARCHAR(10) NOT NULL,
  execution_duration_ms INTEGER,
  error_message TEXT,
  affected_record_count INTEGER DEFAULT 0,
  initiated_by_user_name VARCHAR(100),
  notes TEXT,
  created_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_employee_division ON employee_records(division_id);
CREATE INDEX idx_employee_manager ON employee_records(manager_id);
CREATE INDEX idx_employee_status ON employee_records(employment_status);
CREATE INDEX idx_employee_email ON employee_records(email_address);
CREATE INDEX idx_budget_division ON department_budgets(division_id);
CREATE INDEX idx_budget_year ON department_budgets(budget_year);
CREATE INDEX idx_transaction_division ON transaction_details(division_id);
CREATE INDEX idx_transaction_date ON transaction_details(transaction_date);
CREATE INDEX idx_transaction_status ON transaction_details(transaction_status);
CREATE INDEX idx_transaction_reference ON transaction_details(reference_number);
CREATE INDEX idx_audit_timestamp ON audit_logs(audit_timestamp);
CREATE INDEX idx_audit_user ON audit_logs(user_account_name);
CREATE INDEX idx_audit_severity ON audit_logs(severity_level);
CREATE INDEX idx_system_audit_event ON system_audit(audit_event_type);
CREATE INDEX idx_system_audit_timestamp ON system_audit(event_timestamp);
CREATE INDEX idx_system_audit_component ON system_audit(system_component_name);

GRANT CONNECT ON DATABASE postgres TO app_admin, data_analyst, financial_officer, operations_manager;

GRANT USAGE ON SCHEMA public TO app_admin, data_analyst, financial_officer, operations_manager;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, UPDATE ON ALL TABLES IN SCHEMA public TO operations_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT ON audit_logs, system_audit TO financial_officer;
GRANT SELECT, INSERT, UPDATE ON transaction_details TO financial_officer;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO operations_manager;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO financial_officer;

GRANT SELECT ON company_divisions TO app_admin, data_analyst, financial_officer, operations_manager;
GRANT SELECT ON employee_records TO app_admin, data_analyst, financial_officer, operations_manager;
GRANT SELECT ON department_budgets TO app_admin, data_analyst, financial_officer;
GRANT SELECT ON user_permissions TO app_admin, data_analyst;
GRANT SELECT ON transaction_details TO app_admin, data_analyst, financial_officer;
GRANT SELECT ON audit_logs TO app_admin;
GRANT SELECT ON system_audit TO app_admin;

GRANT INSERT, UPDATE ON company_divisions TO app_admin, operations_manager;
GRANT INSERT, UPDATE ON employee_records TO app_admin, operations_manager;
GRANT INSERT, UPDATE ON department_budgets TO app_admin, financial_officer;
GRANT INSERT, UPDATE ON transaction_details TO app_admin, financial_officer;
GRANT INSERT ON audit_logs TO app_admin;
GRANT INSERT ON system_audit TO app_admin;

INSERT INTO company_divisions (division_name, division_code, established_date, headquarters_location, budget_allocation, active_status)
VALUES ('North American Operations', 'NORAM', CURRENT_DATE - INTERVAL '10 years', 'New York, USA', 5000000.00, true);

INSERT INTO company_divisions (division_name, division_code, established_date, headquarters_location, budget_allocation, active_status)
VALUES ('European Market Division', 'EUROM', CURRENT_DATE - INTERVAL '8 years', 'London, UK', 4500000.00, true);

INSERT INTO employee_records (first_name, last_name, email_address, phone_number, hire_date, employment_status, job_title, salary, division_id, department_code, performance_rating, last_review_date)
VALUES ('John', 'Executive', 'john.executive@company.com', '+1-555-0101', CURRENT_DATE - INTERVAL '15 years', 'ACTIVE', 'Chief Executive Officer', 450000.00, 1, 'EXEC', 4.75, CURRENT_DATE - INTERVAL '3 months');

INSERT INTO employee_records (first_name, last_name, email_address, phone_number, hire_date, employment_status, job_title, salary, division_id, manager_id, department_code, performance_rating, last_review_date)
VALUES ('Sarah', 'Finance', 'sarah.finance@company.com', '+1-555-0102', CURRENT_DATE - INTERVAL '12 years', 'ACTIVE', 'Chief Financial Officer', 400000.00, 1, 1, 'FIN', 4.70, CURRENT_DATE - INTERVAL '3 months');

INSERT INTO user_permissions (permission_name, permission_description, resource_type, operation_type, permission_level, is_active)
VALUES ('VIEW_TRANSACTIONS', 'Permission to view all transaction records in the system', 'TRANSACTION', 'SELECT', 'READ', true);

INSERT INTO user_permissions (permission_name, permission_description, resource_type, operation_type, permission_level, is_active)
VALUES ('EDIT_BUDGETS', 'Permission to modify and edit department budget allocations and details', 'BUDGET', 'UPDATE', 'WRITE', true);

INSERT INTO user_permissions (permission_name, permission_description, resource_type, operation_type, permission_level, is_active)
VALUES ('DELETE_AUDIT_LOGS', 'Permission to delete audit log entries from the system', 'AUDIT', 'DELETE', 'ADMIN', true);

GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_admin, data_analyst, financial_officer, operations_manager;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO data_analyst;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_admin;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE ON SEQUENCES TO app_admin, operations_manager, financial_officer;