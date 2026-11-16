DROP TABLE IF EXISTS user_activity_logs CASCADE;
DROP TABLE IF EXISTS user_sessions CASCADE;
DROP TABLE IF EXISTS audit_records CASCADE;
DROP TABLE IF EXISTS department_budgets CASCADE;
DROP TABLE IF EXISTS employee_roles CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(150) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  date_of_birth DATE,
  hire_date DATE NOT NULL,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(150) NOT NULL UNIQUE,
  location VARCHAR(150),
  manager_id INTEGER REFERENCES employees(employee_id),
  budget_allocation NUMERIC(12,2) DEFAULT 0.00,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_roles (
  role_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  job_title VARCHAR(150) NOT NULL,
  salary NUMERIC(12,2) NOT NULL,
  role_start_date DATE NOT NULL,
  role_end_date DATE,
  is_current BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_budgets (
  budget_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  fiscal_year INTEGER NOT NULL,
  allocated_amount NUMERIC(15,2) NOT NULL,
  spent_amount NUMERIC(15,2) DEFAULT 0.00,
  remaining_amount NUMERIC(15,2),
  budget_status VARCHAR(50) CHECK (budget_status IN ('pending', 'approved', 'rejected', 'archived')),
  approved_by INTEGER REFERENCES employees(employee_id),
  approval_date TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_sessions (
  session_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  session_token VARCHAR(500) UNIQUE NOT NULL,
  login_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  logout_timestamp TIMESTAMP,
  ip_address VARCHAR(50),
  user_agent TEXT,
  is_active BOOLEAN DEFAULT true,
  session_duration_seconds INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_records (
  audit_id SERIAL PRIMARY KEY,
  employee_id INTEGER REFERENCES employees(employee_id),
  action_type VARCHAR(100) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER NOT NULL,
  old_values TEXT,
  new_values TEXT,
  action_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(50),
  affected_columns VARCHAR(500),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_activity_logs (
  activity_id SERIAL PRIMARY KEY,
  session_id INTEGER REFERENCES user_sessions(session_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  activity_type VARCHAR(100) NOT NULL,
  activity_description TEXT,
  resource_accessed VARCHAR(255),
  action_result VARCHAR(50) CHECK (action_result IN ('success', 'failure', 'partial')),
  duration_milliseconds INTEGER,
  activity_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_readonly;

GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employee_roles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE department_budgets TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_sessions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_records TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_activity_logs TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employee_roles TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE user_sessions TO app_user;
GRANT INSERT ON TABLE audit_records TO app_user;
GRANT SELECT, INSERT ON TABLE user_activity_logs TO app_user;

GRANT SELECT ON TABLE employees TO app_readonly;
GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE employee_roles TO app_readonly;
GRANT SELECT ON TABLE department_budgets TO app_readonly;
GRANT SELECT ON TABLE user_sessions TO app_readonly;
GRANT SELECT ON TABLE audit_records TO app_readonly;
GRANT SELECT ON TABLE user_activity_logs TO app_readonly;

GRANT ALL PRIVILEGES ON SEQUENCE employees_employee_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE departments_department_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE employee_roles_role_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE department_budgets_budget_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_sessions_session_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_records_audit_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_activity_logs_activity_id_seq TO app_admin;

GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE employee_roles_role_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE department_budgets_budget_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE user_sessions_session_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_records_audit_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE user_activity_logs_activity_id_seq TO app_user;

CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_employees_is_active ON employees(is_active);
CREATE INDEX idx_departments_manager_id ON departments(manager_id);
CREATE INDEX idx_employee_roles_employee_id ON employee_roles(employee_id);
CREATE INDEX idx_employee_roles_department_id ON employee_roles(department_id);
CREATE INDEX idx_employee_roles_is_current ON employee_roles(is_current);
CREATE INDEX idx_department_budgets_department_id ON department_budgets(department_id);
CREATE INDEX idx_department_budgets_fiscal_year ON department_budgets(fiscal_year);
CREATE INDEX idx_department_budgets_status ON department_budgets(budget_status);
CREATE INDEX idx_user_sessions_employee_id ON user_sessions(employee_id);
CREATE INDEX idx_user_sessions_login_timestamp ON user_sessions(login_timestamp);
CREATE INDEX idx_user_sessions_is_active ON user_sessions(is_active);
CREATE INDEX idx_audit_records_employee_id ON audit_records(employee_id);
CREATE INDEX idx_audit_records_table_name ON audit_records(table_name);
CREATE INDEX idx_audit_records_action_timestamp ON audit_records(action_timestamp);
CREATE INDEX idx_user_activity_logs_employee_id ON user_activity_logs(employee_id);
CREATE INDEX idx_user_activity_logs_session_id ON user_activity_logs(session_id);
CREATE INDEX idx_user_activity_logs_activity_timestamp ON user_activity_logs(activity_timestamp);
CREATE INDEX idx_user_activity_logs_action_result ON user_activity_logs(action_result);

ALTER TABLE department_budgets ADD CONSTRAINT unique_dept_year UNIQUE (department_id, fiscal_year);