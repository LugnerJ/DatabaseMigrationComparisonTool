DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS department_hierarchy CASCADE;
DROP TABLE IF EXISTS employee_assignments CASCADE;
DROP TABLE IF EXISTS project_resources CASCADE;
DROP TABLE IF EXISTS project_milestones CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(255) NOT NULL,
  last_name VARCHAR(255) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(10,2) NOT NULL CHECK (salary > 0),
  status VARCHAR(50) DEFAULT 'active' CHECK (status IN ('active', 'inactive', 'on_leave')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_head_id INTEGER REFERENCES employees(employee_id),
  budget NUMERIC(15,2) NOT NULL CHECK (budget >= 0),
  location VARCHAR(255),
  established_date DATE NOT NULL,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_hierarchy (
  hierarchy_id SERIAL PRIMARY KEY,
  parent_department_id INTEGER NOT NULL REFERENCES departments(department_id),
  child_department_id INTEGER NOT NULL REFERENCES departments(department_id),
  relationship_type VARCHAR(100) DEFAULT 'subsidiary' CHECK (relationship_type IN ('subsidiary', 'branch', 'division')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT hierarchy_unique UNIQUE(parent_department_id, child_department_id)
);

CREATE TABLE employee_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  job_title VARCHAR(255) NOT NULL,
  assignment_type VARCHAR(100) DEFAULT 'full_time' CHECK (assignment_type IN ('full_time', 'part_time', 'contract', 'temporary')),
  start_date DATE NOT NULL,
  end_date DATE,
  is_primary BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(100) UNIQUE NOT NULL,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  project_manager_id INTEGER REFERENCES employees(employee_id),
  start_date DATE NOT NULL,
  planned_end_date DATE NOT NULL,
  actual_end_date DATE,
  status VARCHAR(50) DEFAULT 'planning' CHECK (status IN ('planning', 'active', 'on_hold', 'completed', 'cancelled')),
  budget NUMERIC(15,2) NOT NULL CHECK (budget > 0),
  priority VARCHAR(50) DEFAULT 'medium' CHECK (priority IN ('low', 'medium', 'high', 'critical')),
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_milestones (
  milestone_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  milestone_name VARCHAR(255) NOT NULL,
  milestone_description TEXT,
  planned_date DATE NOT NULL,
  actual_date DATE,
  completion_percentage NUMERIC(5,2) DEFAULT 0 CHECK (completion_percentage >= 0 AND completion_percentage <= 100),
  status VARCHAR(50) DEFAULT 'pending' CHECK (status IN ('pending', 'in_progress', 'completed', 'delayed', 'at_risk')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_resources (
  resource_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(255) NOT NULL,
  allocation_percentage NUMERIC(5,2) NOT NULL CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
  start_date DATE NOT NULL,
  end_date DATE,
  resource_type VARCHAR(50) DEFAULT 'human' CHECK (resource_type IN ('human', 'equipment', 'software', 'third_party')),
  cost NUMERIC(12,2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  user_name VARCHAR(255) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  permission_level VARCHAR(50) NOT NULL CHECK (permission_level IN ('read', 'write', 'execute', 'admin')),
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by VARCHAR(255),
  expiration_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  CONSTRAINT permission_unique UNIQUE(user_name, resource_type, permission_level)
);

CREATE TABLE audit_logs (
  log_id SERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  operation_type VARCHAR(50) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE', 'TRUNCATE')),
  user_name VARCHAR(255) NOT NULL,
  affected_record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  operation_details TEXT
);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT CONNECT ON DATABASE postgres TO readonly_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;

GRANT CONNECT ON DATABASE postgres TO admin_user;
GRANT USAGE ON SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;

INSERT INTO user_permissions (user_name, resource_type, permission_level, granted_by) 
VALUES 
  ('app_user', 'employees', 'read', 'admin_user'),
  ('app_user', 'employees', 'write', 'admin_user'),
  ('app_user', 'projects', 'read', 'admin_user'),
  ('app_user', 'projects', 'write', 'admin_user'),
  ('app_user', 'departments', 'read', 'admin_user'),
  ('readonly_user', 'employees', 'read', 'admin_user'),
  ('readonly_user', 'projects', 'read', 'admin_user'),
  ('readonly_user', 'departments', 'read', 'admin_user'),
  ('admin_user', 'audit_logs', 'read', 'admin_user'),
  ('admin_user', 'user_permissions', 'admin', 'admin_user');

CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_status ON employees(status);
CREATE INDEX idx_employee_assignments_dept ON employee_assignments(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_projects_manager ON projects(project_manager_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(operation_timestamp);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);