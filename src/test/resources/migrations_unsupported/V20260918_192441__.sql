DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_allocations CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS audit_user;
DROP USER IF EXISTS readonly_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  budget_allocation NUMERIC(15, 2) DEFAULT 0.00 CHECK (budget_allocation >= 0),
  manager_notes TEXT
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) NOT NULL CHECK (salary > 0),
  is_active BOOLEAN DEFAULT TRUE,
  employee_status VARCHAR(50) DEFAULT 'ACTIVE',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_login_at TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE,
  project_status VARCHAR(50) DEFAULT 'PLANNING',
  budget NUMERIC(15, 2) NOT NULL CHECK (budget > 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  priority_level INTEGER CHECK (priority_level BETWEEN 1 AND 5)
);

CREATE TABLE project_allocations (
  allocation_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  allocation_percentage NUMERIC(5, 2) NOT NULL CHECK (allocation_percentage BETWEEN 0 AND 100),
  role_on_project VARCHAR(100),
  start_date DATE NOT NULL,
  end_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  role_level INTEGER DEFAULT 1,
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expires_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  resource_name VARCHAR(100) NOT NULL,
  action VARCHAR(50) NOT NULL,
  permission_level INTEGER DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  description TEXT
);

CREATE TABLE audit_logs (
  audit_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(50) NOT NULL,
  record_id INTEGER,
  user_name VARCHAR(100),
  operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  session_id VARCHAR(255)
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_project_allocations_employee_id ON project_allocations(employee_id);
CREATE INDEX idx_project_allocations_project_id ON project_allocations(project_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(operation_timestamp);
CREATE INDEX idx_user_permissions_role_name ON user_permissions(role_name);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON TABLE departments TO app_user;
GRANT ALL PRIVILEGES ON TABLE employees TO app_user;
GRANT ALL PRIVILEGES ON TABLE projects TO app_user;
GRANT ALL PRIVILEGES ON TABLE project_allocations TO app_user;
GRANT ALL PRIVILEGES ON TABLE role_assignments TO app_user;
GRANT ALL PRIVILEGES ON TABLE user_permissions TO app_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT CONNECT ON DATABASE postgres TO audit_user;
GRANT USAGE ON SCHEMA public TO audit_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO audit_user;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_audit_id_seq TO audit_user;

GRANT CONNECT ON DATABASE postgres TO readonly_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT SELECT ON TABLE departments TO readonly_user;
GRANT SELECT ON TABLE employees TO readonly_user;
GRANT SELECT ON TABLE projects TO readonly_user;
GRANT SELECT ON TABLE project_allocations TO readonly_user;
GRANT SELECT ON TABLE role_assignments TO readonly_user;
GRANT SELECT ON TABLE user_permissions TO readonly_user;
GRANT SELECT ON TABLE audit_logs TO readonly_user;

INSERT INTO departments (department_name, department_code, budget_allocation) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (department_name, department_code, budget_allocation) VALUES ('Sales', 'SAL', 300000.00);
INSERT INTO departments (department_name, department_code, budget_allocation) VALUES ('Human Resources', 'HR', 150000.00);

INSERT INTO employees (first_name, last_name, email_address, phone_number, department_id, hire_date, salary) VALUES ('John', 'Smith', 'john.smith@company.com', '555-0101', 1, '2022-01-15', 95000.00);
INSERT INTO employees (first_name, last_name, email_address, phone_number, department_id, hire_date, salary) VALUES ('Sarah', 'Johnson', 'sarah.johnson@company.com', '555-0102', 1, '2021-06-20', 105000.00);
INSERT INTO employees (first_name, last_name, email_address, phone_number, department_id, hire_date, salary) VALUES ('Michael', 'Williams', 'michael.williams@company.com', '555-0103', 2, '2020-03-10', 85000.00);

INSERT INTO user_permissions (role_name, resource_name, action, permission_level, description) VALUES ('ADMIN', 'departments', 'CREATE', 3, 'Can create new departments');
INSERT INTO user_permissions (role_name, resource_name, action, permission_level, description) VALUES ('ADMIN', 'employees', 'DELETE', 3, 'Can delete employee records');
INSERT INTO user_permissions (role_name, resource_name, action, permission_level, description) VALUES ('MANAGER', 'projects', 'UPDATE', 2, 'Can update project details');
INSERT INTO user_permissions (role_name, resource_name, action, permission_level, description) VALUES ('EMPLOYEE', 'projects', 'READ', 1, 'Can view project information');

COMMENT ON TABLE departments IS 'Stores organizational department information with budget allocation and status tracking';
COMMENT ON TABLE employees IS 'Stores employee data including contact information, salary, and employment status';
COMMENT ON TABLE projects IS 'Stores project information including timeline, budget, and status';
COMMENT ON TABLE project_allocations IS 'Tracks employee allocation percentages across multiple projects';
COMMENT ON TABLE role_assignments IS 'Tracks role assignments for employees with expiration dates';
COMMENT ON TABLE user_permissions IS 'Defines permission matrix for different roles across resources';
COMMENT ON TABLE audit_logs IS 'Maintains audit trail of all database operations for compliance and security';