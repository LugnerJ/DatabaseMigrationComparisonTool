DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_activity CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS company_info CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS analytics_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE company_info (
  company_id SERIAL PRIMARY KEY,
  company_name VARCHAR(255) NOT NULL UNIQUE,
  headquarters_location VARCHAR(255) NOT NULL,
  founding_year INTEGER CHECK (founding_year >= 1800 AND founding_year <= EXTRACT(YEAR FROM CURRENT_DATE)),
  total_employees INTEGER CHECK (total_employees >= 0),
  annual_revenue NUMERIC(15, 2) CHECK (annual_revenue >= 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  company_id INTEGER NOT NULL REFERENCES company_info(company_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  manager_email VARCHAR(255),
  budget_allocation NUMERIC(12, 2) CHECK (budget_allocation >= 0),
  established_date DATE NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  company_id INTEGER NOT NULL REFERENCES company_info(company_id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(10, 2) CHECK (salary > 0),
  job_title VARCHAR(150) NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  manager_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(100) NOT NULL UNIQUE,
  permission_description TEXT,
  resource_type VARCHAR(100) NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  permission_id INTEGER NOT NULL REFERENCES permissions(permission_id),
  assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  assigned_by_employee_id INTEGER REFERENCES employees(employee_id),
  expiry_date TIMESTAMP,
  is_revoked BOOLEAN DEFAULT FALSE,
  revocation_reason TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_activity (
  activity_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  activity_type VARCHAR(100) NOT NULL,
  resource_accessed VARCHAR(255),
  action_performed VARCHAR(100),
  activity_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent TEXT,
  status VARCHAR(50) CHECK (status IN ('success', 'failure', 'pending')),
  details JSON,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
  audit_log_id SERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  operation_type VARCHAR(10) CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
  record_id INTEGER NOT NULL,
  changed_by_employee_id INTEGER REFERENCES employees(employee_id),
  old_values JSON,
  new_values JSON,
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  change_reason TEXT,
  is_sensitive_operation BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_company ON employees(company_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_departments_company ON departments(company_id);
CREATE INDEX idx_role_assignments_employee ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_permission ON role_assignments(permission_id);
CREATE INDEX idx_user_activity_employee ON user_activity(employee_id);
CREATE INDEX idx_user_activity_timestamp ON user_activity(activity_timestamp);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO analytics_user;
GRANT CONNECT ON DATABASE postgres TO admin_user;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO analytics_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON company_info TO app_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON permissions TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_user;
GRANT SELECT, INSERT ON user_activity TO app_user;

GRANT USAGE, SELECT ON SEQUENCE company_info_company_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE permissions_permission_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE role_assignments_role_assignment_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE user_activity_activity_id_seq TO app_user;

GRANT SELECT ON company_info TO analytics_user;
GRANT SELECT ON departments TO analytics_user;
GRANT SELECT ON employees TO analytics_user;
GRANT SELECT ON user_activity TO analytics_user;
GRANT SELECT ON audit_logs TO analytics_user;
GRANT SELECT ON role_assignments TO analytics_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON company_info TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON permissions TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON role_assignments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_activity TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;

INSERT INTO company_info (company_name, headquarters_location, founding_year, total_employees, annual_revenue) 
VALUES ('TechCorp International', 'San Francisco, CA', 2010, 5000, 2500000000.00);

INSERT INTO departments (company_id, department_name, department_code, manager_email, budget_allocation, established_date) 
VALUES (1, 'Engineering', 'ENG', 'eng.manager@techcorp.com', 5000000.00, '2010-01-15');

INSERT INTO departments (company_id, department_name, department_code, manager_email, budget_allocation, established_date) 
VALUES (1, 'Sales and Marketing', 'SAL', 'sales.manager@techcorp.com', 3000000.00, '2011-03-20');

INSERT INTO employees (department_id, company_id, first_name, last_name, email_address, phone_number, hire_date, salary, job_title) 
VALUES (1, 1, 'John', 'Doe', 'john.doe@techcorp.com', '+1-555-0100', '2015-06-01', 125000.00, 'Senior Software Engineer');

INSERT INTO employees (department_id, company_id, first_name, last_name, email_address, phone_number, hire_date, salary, job_title) 
VALUES (1, 1, 'Jane', 'Smith', 'jane.smith@techcorp.com', '+1-555-0101', '2018-08-15', 115000.00, 'Software Engineer');

INSERT INTO employees (department_id, company_id, first_name, last_name, email_address, phone_number, hire_date, salary, job_title, manager_id) 
VALUES (2, 1, 'Michael', 'Johnson', 'michael.johnson@techcorp.com', '+1-555-0102', '2016-02-10', 105000.00, 'Sales Manager', 1);

INSERT INTO permissions (permission_name, permission_description, resource_type, action_type) 
VALUES ('view_employee_data', 'Permission to view employee information', 'employee', 'READ');

INSERT INTO permissions (permission_name, permission_description, resource_type, action_type) 
VALUES ('edit_employee_salary', 'Permission to modify employee salary information', 'employee', 'WRITE');

INSERT INTO permissions (permission_name, permission_description, resource_type, action_type) 
VALUES ('delete_employee_record', 'Permission to delete employee records', 'employee', 'DELETE');

INSERT INTO permissions (permission_name, permission_description, resource_type, action_type) 
VALUES ('view_audit_logs', 'Permission to access audit logs', 'audit', 'READ');

INSERT INTO role_assignments (employee_id, permission_id, assigned_by_employee_id) 
VALUES (1, 1, 1);

INSERT INTO role_assignments (employee_id, permission_id, assigned_by_employee_id) 
VALUES (2, 1, 1);

INSERT INTO role_assignments (employee_id, permission_id, assigned_by_employee_id) 
VALUES (1, 4, 1);