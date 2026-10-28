DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  budget NUMERIC(12,2) NOT NULL DEFAULT 0.00,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  hire_date DATE NOT NULL,
  salary NUMERIC(10,2) NOT NULL DEFAULT 0.00,
  position_title VARCHAR(150) NOT NULL,
  manager_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(14,2) NOT NULL DEFAULT 0.00,
  status VARCHAR(50) NOT NULL DEFAULT 'planning',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  role_name VARCHAR(100) NOT NULL,
  assignment_date DATE NOT NULL DEFAULT CURRENT_DATE,
  end_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  username VARCHAR(255) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  resource_id INTEGER,
  permission_type VARCHAR(50) NOT NULL,
  grant_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  granted_by VARCHAR(255),
  expiration_date TIMESTAMP WITH TIME ZONE,
  is_granted BOOLEAN DEFAULT TRUE,
  notes TEXT
);

CREATE TABLE audit_logs (
  audit_log_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation VARCHAR(50) NOT NULL,
  user_name VARCHAR(255) NOT NULL,
  record_id INTEGER,
  old_values JSON,
  new_values JSON,
  operation_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255)
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_project_id ON role_assignments(project_id);
CREATE INDEX idx_user_permissions_username ON user_permissions(username);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_operation_timestamp ON audit_logs(operation_timestamp);

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE role_assignments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE role_assignments TO app_user;
GRANT SELECT ON TABLE user_permissions TO app_user;
GRANT SELECT ON TABLE audit_logs TO app_user;

GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE employees TO app_readonly;
GRANT SELECT ON TABLE projects TO app_readonly;
GRANT SELECT ON TABLE role_assignments TO app_readonly;
GRANT SELECT ON TABLE user_permissions TO app_readonly;
GRANT SELECT ON TABLE audit_logs TO app_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL PRIVILEGES ON TABLES TO app_admin;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;

INSERT INTO departments (department_name, description, budget, is_active) VALUES
('Human Resources', 'Handles recruitment and employee relations', 500000.00, TRUE),
('Information Technology', 'Manages technology infrastructure and development', 2000000.00, TRUE),
('Finance', 'Manages financial operations and accounting', 750000.00, TRUE),
('Operations', 'Oversees day-to-day business operations', 1200000.00, TRUE),
('Sales', 'Responsible for revenue generation and client relations', 1800000.00, TRUE);

INSERT INTO employees (first_name, last_name, email, phone_number, department_id, hire_date, salary, position_title, is_active) VALUES
('John', 'Doe', 'john.doe@company.com', '+1-555-0101', 1, '2020-01-15', 75000.00, 'HR Manager', TRUE),
('Jane', 'Smith', 'jane.smith@company.com', '+1-555-0102', 2, '2019-03-22', 95000.00, 'IT Director', TRUE),
('Michael', 'Johnson', 'michael.johnson@company.com', '+1-555-0103', 3, '2021-06-10', 85000.00, 'Senior Accountant', TRUE),
('Sarah', 'Williams', 'sarah.williams@company.com', '+1-555-0104', 4, '2020-09-05', 80000.00, 'Operations Manager', TRUE),
('Robert', 'Brown', 'robert.brown@company.com', '+1-555-0105', 5, '2018-11-20', 90000.00, 'Sales Director', TRUE);

INSERT INTO projects (project_name, project_description, department_id, start_date, end_date, budget, status, is_active) VALUES
('Cloud Migration Initiative', 'Migrate on-premises infrastructure to cloud services', 2, '2024-01-01', '2024-12-31', 500000.00, 'in_progress', TRUE),
('Financial System Upgrade', 'Upgrade legacy financial management systems', 3, '2024-02-01', '2024-08-31', 300000.00, 'planning', TRUE),
('Customer Relationship Platform', 'Implement new CRM system for sales team', 5, '2024-03-01', '2024-11-30', 400000.00, 'planning', TRUE),
('Process Optimization Program', 'Streamline operational workflows and procedures', 4, '2024-01-15', '2024-09-15', 200000.00, 'in_progress', TRUE),
('Talent Development Initiative', 'Employee training and skills enhancement program', 1, '2024-04-01', '2025-03-31', 150000.00, 'planning', TRUE);

INSERT INTO role_assignments (employee_id, project_id, role_name, assignment_date, is_active) VALUES
(2, 1, 'Technical Lead', '2024-01-01', TRUE),
(3, 2, 'Project Manager', '2024-02-01', TRUE),
(5, 3, 'Business Analyst', '2024-03-01', TRUE),
(4, 4, 'Process Analyst', '2024-01-15', TRUE),
(1, 5, 'Training Coordinator', '2024-04-01', TRUE);

INSERT INTO user_permissions (username, resource_type, resource_id, permission_type, granted_by, is_granted, notes) VALUES
('app_admin', 'departments', NULL, 'ADMIN', 'system', TRUE, 'Full administrative access to all departments'),
('app_admin', 'employees', NULL, 'ADMIN', 'system', TRUE, 'Full administrative access to all employees'),
('app_admin', 'projects', NULL, 'ADMIN', 'system', TRUE, 'Full administrative access to all projects'),
('app_user', 'departments', 2, 'READ_WRITE', 'app_admin', TRUE, 'Read and write access to IT department'),
('app_user', 'projects', 1, 'READ_WRITE', 'app_admin', TRUE, 'Read and write access to cloud migration project'),
('app_readonly', 'departments', NULL, 'READ', 'system', TRUE, 'Read-only access to all departments'),
('app_readonly', 'employees', NULL, 'READ', 'system', TRUE, 'Read-only access to all employees');