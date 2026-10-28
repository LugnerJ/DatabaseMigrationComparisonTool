DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_tasks CASCADE;
DROP TABLE IF EXISTS task_assignments CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_developer;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  budget NUMERIC(15, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE,
  status VARCHAR(50) DEFAULT 'planning',
  budget NUMERIC(15, 2),
  lead_employee_id INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  task_name VARCHAR(255) NOT NULL,
  description TEXT,
  status VARCHAR(50) DEFAULT 'pending',
  priority VARCHAR(50) DEFAULT 'medium',
  estimated_hours NUMERIC(8, 2),
  actual_hours NUMERIC(8, 2),
  due_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
  assignment_id SERIAL PRIMARY KEY,
  task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  completion_percentage NUMERIC(5, 2) DEFAULT 0,
  notes TEXT,
  UNIQUE(task_id, employee_id)
);

CREATE TABLE role_assignments (
  role_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  UNIQUE(employee_id, role_name)
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  resource_name VARCHAR(255) NOT NULL,
  permission_type VARCHAR(50) NOT NULL,
  granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  UNIQUE(role_name, resource_name, permission_type)
);

CREATE TABLE audit_logs (
  log_id SERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  operation VARCHAR(50) NOT NULL,
  user_name VARCHAR(255),
  affected_record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(50)
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_lead_employee_id ON projects(lead_employee_id);
CREATE INDEX idx_project_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_task_assignments_task_id ON task_assignments(task_id);
CREATE INDEX idx_task_assignments_employee_id ON task_assignments(employee_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_operation_timestamp ON audit_logs(operation_timestamp);
CREATE INDEX idx_user_permissions_role_name ON user_permissions(role_name);

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_developer;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON role_assignments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO app_admin;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_tasks TO app_readonly;
GRANT SELECT ON task_assignments TO app_readonly;
GRANT SELECT ON role_assignments TO app_readonly;
GRANT SELECT ON user_permissions TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON departments TO app_developer;
GRANT SELECT, INSERT, UPDATE ON employees TO app_developer;
GRANT SELECT, INSERT, UPDATE ON projects TO app_developer;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_developer;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO app_developer;
GRANT SELECT ON role_assignments TO app_developer;
GRANT SELECT ON user_permissions TO app_developer;
GRANT SELECT ON audit_logs TO app_developer;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE task_assignments_assignment_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE role_assignments_role_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO app_admin;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO app_admin;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO app_developer;
GRANT USAGE, SELECT ON SEQUENCE task_assignments_assignment_id_seq TO app_developer;

INSERT INTO departments (department_name, description, budget) VALUES ('Human Resources', 'Personnel management and employee relations', 500000.00);
INSERT INTO departments (department_name, description, budget) VALUES ('Information Technology', 'Technology infrastructure and systems', 1200000.00);
INSERT INTO departments (department_name, description, budget) VALUES ('Finance', 'Financial planning and accounting', 750000.00);
INSERT INTO departments (department_name, description, budget) VALUES ('Operations', 'Business operations and logistics', 900000.00);

INSERT INTO employees (first_name, last_name, email, phone_number, department_id, hire_date, salary, is_active) VALUES ('John', 'Smith', 'john.smith@company.com', '+1-555-0101', 1, '2020-01-15', 85000.00, TRUE);
INSERT INTO employees (first_name, last_name, email, phone_number, department_id, hire_date, salary, is_active) VALUES ('Jane', 'Doe', 'jane.doe@company.com', '+1-555-0102', 2, '2019-06-20', 95000.00, TRUE);
INSERT INTO employees (first_name, last_name, email, phone_number, department_id, hire_date, salary, is_active) VALUES ('Michael', 'Johnson', 'michael.johnson@company.com', '+1-555-0103', 3, '2021-03-10', 78000.00, TRUE);
INSERT INTO employees (first_name, last_name, email, phone_number, department_id, hire_date, salary, is_active) VALUES ('Sarah', 'Williams', 'sarah.williams@company.com', '+1-555-0104', 4, '2020-11-05', 82000.00, TRUE);

INSERT INTO user_permissions (role_name, resource_name, permission_type, is_active) VALUES ('admin', 'departments', 'CREATE', TRUE);
INSERT INTO user_permissions (role_name, resource_name, permission_type, is_active) VALUES ('admin', 'departments', 'READ', TRUE);
INSERT INTO user_permissions (role_name, resource_name, permission_type, is_active) VALUES ('admin', 'departments', 'UPDATE', TRUE);
INSERT INTO user_permissions (role_name, resource_name, permission_type, is_active) VALUES ('admin', 'departments', 'DELETE', TRUE);
INSERT INTO user_permissions (role_name, resource_name, permission_type, is_active) VALUES ('developer', 'projects', 'CREATE', TRUE);
INSERT INTO user_permissions (role_name, resource_name, permission_type, is_active) VALUES ('developer', 'projects', 'READ', TRUE);
INSERT INTO user_permissions (role_name, resource_name, permission_type, is_active) VALUES ('developer', 'projects', 'UPDATE', TRUE);
INSERT INTO user_permissions (role_name, resource_name, permission_type, is_active) VALUES ('viewer', 'projects', 'READ', TRUE);

COMMIT;