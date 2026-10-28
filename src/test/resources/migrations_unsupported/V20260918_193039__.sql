DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;
DROP SCHEMA IF EXISTS app_schema CASCADE;

CREATE SCHEMA app_schema;

CREATE TABLE app_schema.departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  budget NUMERIC(15, 2) DEFAULT 0.00 CHECK (budget >= 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app_schema.employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  department_id INTEGER NOT NULL REFERENCES app_schema.departments(department_id),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) CHECK (salary > 0),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app_schema.projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  department_id INTEGER NOT NULL REFERENCES app_schema.departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(15, 2) CHECK (budget >= 0),
  status VARCHAR(50) DEFAULT 'PLANNING',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app_schema.role_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES app_schema.employees(employee_id),
  project_id INTEGER NOT NULL REFERENCES app_schema.projects(project_id),
  role_name VARCHAR(100) NOT NULL,
  assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  end_date TIMESTAMP,
  UNIQUE(employee_id, project_id)
);

CREATE TABLE app_schema.user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES app_schema.employees(employee_id),
  resource_name VARCHAR(255) NOT NULL,
  can_read BOOLEAN DEFAULT FALSE,
  can_write BOOLEAN DEFAULT FALSE,
  can_delete BOOLEAN DEFAULT FALSE,
  can_execute BOOLEAN DEFAULT FALSE,
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by VARCHAR(100),
  UNIQUE(employee_id, resource_name)
);

CREATE TABLE app_schema.audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  employee_id INTEGER REFERENCES app_schema.employees(employee_id),
  action_type VARCHAR(50) NOT NULL,
  table_name VARCHAR(255) NOT NULL,
  record_id INTEGER NOT NULL,
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  user_agent TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  status VARCHAR(20) DEFAULT 'SUCCESS'
);

CREATE INDEX idx_employees_department ON app_schema.employees(department_id);
CREATE INDEX idx_employees_email ON app_schema.employees(email);
CREATE INDEX idx_employees_active ON app_schema.employees(is_active);
CREATE INDEX idx_projects_department ON app_schema.projects(department_id);
CREATE INDEX idx_projects_status ON app_schema.projects(status);
CREATE INDEX idx_role_assignments_employee ON app_schema.role_assignments(employee_id);
CREATE INDEX idx_role_assignments_project ON app_schema.role_assignments(project_id);
CREATE INDEX idx_user_permissions_employee ON app_schema.user_permissions(employee_id);
CREATE INDEX idx_audit_logs_employee ON app_schema.audit_logs(employee_id);
CREATE INDEX idx_audit_logs_timestamp ON app_schema.audit_logs(action_timestamp);
CREATE INDEX idx_audit_logs_table ON app_schema.audit_logs(table_name);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA app_schema TO app_user;
GRANT USAGE ON SCHEMA app_schema TO readonly_user;
GRANT USAGE ON SCHEMA app_schema TO admin_user;

GRANT SELECT, INSERT, UPDATE ON app_schema.departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON app_schema.employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON app_schema.projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON app_schema.role_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON app_schema.user_permissions TO app_user;
GRANT SELECT ON app_schema.audit_logs TO app_user;

GRANT SELECT ON app_schema.departments TO readonly_user;
GRANT SELECT ON app_schema.employees TO readonly_user;
GRANT SELECT ON app_schema.projects TO readonly_user;
GRANT SELECT ON app_schema.role_assignments TO readonly_user;
GRANT SELECT ON app_schema.user_permissions TO readonly_user;
GRANT SELECT ON app_schema.audit_logs TO readonly_user;

GRANT ALL PRIVILEGES ON SCHEMA app_schema TO admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_schema TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_schema TO admin_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON app_schema.departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_schema.employees TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_schema.projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_schema.role_assignments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_schema.user_permissions TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_schema.audit_logs TO admin_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA app_schema GRANT SELECT ON TABLES TO readonly_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA app_schema GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA app_schema GRANT ALL ON TABLES TO admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_schema TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_schema TO readonly_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA app_schema TO admin_user;

INSERT INTO app_schema.departments (department_name, description, budget) VALUES
('Engineering', 'Software and hardware engineering department', 500000.00),
('Sales', 'Sales and business development department', 300000.00),
('Human Resources', 'Human resources and recruitment department', 150000.00),
('Finance', 'Financial management and accounting department', 200000.00);

INSERT INTO app_schema.employees (first_name, last_name, email, department_id, hire_date, salary, is_active) VALUES
('John', 'Smith', 'john.smith@company.com', 1, '2020-01-15', 95000.00, TRUE),
('Jane', 'Doe', 'jane.doe@company.com', 1, '2019-03-22', 105000.00, TRUE),
('Robert', 'Johnson', 'robert.johnson@company.com', 2, '2021-06-10', 75000.00, TRUE),
('Sarah', 'Williams', 'sarah.williams@company.com', 3, '2020-09-05', 65000.00, TRUE);

INSERT INTO app_schema.projects (project_name, description, department_id, start_date, end_date, budget, status) VALUES
('Mobile App Development', 'Development of cross-platform mobile application', 1, '2024-01-01', '2024-12-31', 250000.00, 'IN_PROGRESS'),
('Cloud Infrastructure Migration', 'Migration to cloud-based infrastructure', 1, '2024-02-01', '2024-10-31', 180000.00, 'IN_PROGRESS'),
('Market Expansion Initiative', 'Expansion to new regional markets', 2, '2024-03-01', '2025-03-01', 150000.00, 'PLANNING');