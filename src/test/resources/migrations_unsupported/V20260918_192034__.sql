DROP TABLE IF EXISTS audit_log CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_allocation CASCADE;
DROP TABLE IF EXISTS department_budget CASCADE;
DROP TABLE IF EXISTS employee_data CASCADE;
DROP TABLE IF EXISTS company_division CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS audit_user;
DROP USER IF EXISTS readonly_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_division (
  division_id SERIAL PRIMARY KEY,
  division_name VARCHAR(255) NOT NULL,
  division_code VARCHAR(50) UNIQUE NOT NULL,
  established_date DATE NOT NULL,
  headquarters_location VARCHAR(255),
  annual_budget NUMERIC(15, 2) NOT NULL,
  employee_count INTEGER DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_data (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  employee_status VARCHAR(50) DEFAULT 'ACTIVE',
  hire_date DATE NOT NULL,
  division_id INTEGER NOT NULL REFERENCES company_division(division_id),
  salary NUMERIC(12, 2) NOT NULL,
  department_code VARCHAR(100),
  performance_rating NUMERIC(3, 1),
  last_review_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budget (
  budget_id SERIAL PRIMARY KEY,
  department_name VARCHAR(200) NOT NULL,
  fiscal_year INTEGER NOT NULL,
  allocated_amount NUMERIC(15, 2) NOT NULL,
  spent_amount NUMERIC(15, 2) DEFAULT 0,
  remaining_amount NUMERIC(15, 2) GENERATED ALWAYS AS (allocated_amount - spent_amount) STORED,
  division_id INTEGER NOT NULL REFERENCES company_division(division_id),
  budget_status VARCHAR(50) DEFAULT 'ACTIVE',
  approval_date DATE,
  approved_by VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT unique_department_fiscal_year UNIQUE (department_name, fiscal_year, division_id)
);

CREATE TABLE resource_allocation (
  allocation_id SERIAL PRIMARY KEY,
  resource_type VARCHAR(100) NOT NULL,
  resource_description TEXT,
  allocated_quantity INTEGER NOT NULL,
  unit_cost NUMERIC(12, 2) NOT NULL,
  total_cost NUMERIC(15, 2) GENERATED ALWAYS AS (allocated_quantity * unit_cost) STORED,
  allocation_date DATE NOT NULL,
  expiration_date DATE,
  employee_id INTEGER REFERENCES employee_data(employee_id),
  budget_id INTEGER NOT NULL REFERENCES department_budget(budget_id),
  allocation_status VARCHAR(50) DEFAULT 'ACTIVE',
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  username VARCHAR(255) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  permission_type VARCHAR(50) NOT NULL,
  is_granted BOOLEAN DEFAULT TRUE,
  granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by VARCHAR(100),
  revoke_date TIMESTAMP,
  revoked_by VARCHAR(100),
  permission_notes TEXT,
  CONSTRAINT unique_user_table_permission UNIQUE (username, table_name, permission_type)
);

CREATE TABLE audit_log (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(20) NOT NULL,
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  changed_by VARCHAR(255),
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  operation_status VARCHAR(50) DEFAULT 'SUCCESS',
  affected_rows INTEGER DEFAULT 1,
  transaction_id VARCHAR(100)
);

CREATE INDEX idx_audit_log_table_timestamp ON audit_log(table_name, change_timestamp DESC);
CREATE INDEX idx_audit_log_changed_by ON audit_log(changed_by);
CREATE INDEX idx_employee_division ON employee_data(division_id);
CREATE INDEX idx_employee_email ON employee_data(email_address);
CREATE INDEX idx_department_budget_fiscal ON department_budget(fiscal_year, division_id);
CREATE INDEX idx_resource_allocation_budget ON resource_allocation(budget_id);
CREATE INDEX idx_resource_allocation_employee ON resource_allocation(employee_id);
CREATE INDEX idx_resource_allocation_status ON resource_allocation(allocation_status);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO audit_user;
GRANT CONNECT ON DATABASE postgres TO readonly_user;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO audit_user;
GRANT USAGE ON SCHEMA public TO readonly_user;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;
GRANT SELECT, INSERT ON audit_log TO audit_user;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO audit_user;

REVOKE DELETE ON company_division FROM app_user;
REVOKE DELETE ON employee_data FROM app_user;
REVOKE DELETE ON department_budget FROM app_user;
REVOKE DELETE ON resource_allocation FROM app_user;
REVOKE DELETE ON user_permissions FROM app_user;
REVOKE UPDATE ON audit_log FROM app_user;
REVOKE INSERT ON audit_log FROM app_user;

INSERT INTO user_permissions (username, table_name, permission_type, is_granted, granted_by, permission_notes) VALUES ('app_user', 'company_division', 'SELECT', TRUE, 'postgres', 'Application user can read divisions');
INSERT INTO user_permissions (username, table_name, permission_type, is_granted, granted_by, permission_notes) VALUES ('app_user', 'company_division', 'INSERT', TRUE, 'postgres', 'Application user can insert divisions');
INSERT INTO user_permissions (username, table_name, permission_type, is_granted, granted_by, permission_notes) VALUES ('app_user', 'company_division', 'UPDATE', TRUE, 'postgres', 'Application user can update divisions');
INSERT INTO user_permissions (username, table_name, permission_type, is_granted, granted_by, permission_notes) VALUES ('app_user', 'employee_data', 'SELECT', TRUE, 'postgres', 'Application user can read employee data');
INSERT INTO user_permissions (username, table_name, permission_type, is_granted, granted_by, permission_notes) VALUES ('app_user', 'employee_data', 'INSERT', TRUE, 'postgres', 'Application user can insert employees');
INSERT INTO user_permissions (username, table_name, permission_type, is_granted, granted_by, permission_notes) VALUES ('app_user', 'employee_data', 'UPDATE', TRUE, 'postgres', 'Application user can update employees');
INSERT INTO user_permissions (username, table_name, permission_type, is_granted, granted_by, permission_notes) VALUES ('readonly_user', 'company_division', 'SELECT', TRUE, 'postgres', 'Read-only user can view divisions');
INSERT INTO user_permissions (username, table_name, permission_type, is_granted, granted_by, permission_notes) VALUES ('readonly_user', 'employee_data', 'SELECT', TRUE, 'postgres', 'Read-only user can view employees');
INSERT INTO user_permissions (username, table_name, permission_type, is_granted, granted_by, permission_notes) VALUES ('readonly_user', 'department_budget', 'SELECT', TRUE, 'postgres', 'Read-only user can view budgets');
INSERT INTO user_permissions (username, table_name, permission_type, is_granted, granted_by, permission_notes) VALUES ('audit_user', 'audit_log', 'SELECT', TRUE, 'postgres', 'Audit user can read audit logs');
INSERT INTO user_permissions (username, table_name, permission_type, is_granted, granted_by, permission_notes) VALUES ('audit_user', 'audit_log', 'INSERT', TRUE, 'postgres', 'Audit user can insert audit entries');