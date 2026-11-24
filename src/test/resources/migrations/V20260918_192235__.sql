DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS role_permissions;
DROP TABLE IF EXISTS user_roles;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS task_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP SCHEMA IF EXISTS application_schema;

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS app_viewer;

CREATE SCHEMA application_schema;

CREATE TABLE application_schema.departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  description TEXT,
  established_date DATE DEFAULT CURRENT_DATE,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_schema.employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES application_schema.departments(department_id),
  hire_date DATE NOT NULL,
  employment_status VARCHAR(50) DEFAULT 'active',
  salary_range_start NUMERIC(10,2),
  salary_range_end NUMERIC(10,2),
  manager_id INTEGER REFERENCES application_schema.employees(employee_id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_schema.projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL UNIQUE,
  project_description TEXT,
  project_status VARCHAR(50) DEFAULT 'planned',
  department_id INTEGER NOT NULL REFERENCES application_schema.departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE,
  budget_allocated NUMERIC(12,2),
  budget_spent NUMERIC(12,2) DEFAULT 0.00,
  project_priority VARCHAR(50) DEFAULT 'medium',
  created_by INTEGER REFERENCES application_schema.employees(employee_id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_schema.project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES application_schema.projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES application_schema.employees(employee_id),
  assignment_role VARCHAR(100) NOT NULL,
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  allocation_percentage NUMERIC(5,2) DEFAULT 100.00,
  is_lead BOOLEAN DEFAULT false,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE application_schema.task_categories (
  category_id SERIAL PRIMARY KEY,
  category_name VARCHAR(100) NOT NULL UNIQUE,
  category_description TEXT,
  category_color VARCHAR(7),
  display_order INTEGER,
  is_system_category BOOLEAN DEFAULT false,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_schema.tasks (
  task_id SERIAL PRIMARY KEY,
  task_title VARCHAR(255) NOT NULL,
  task_description TEXT,
  project_id INTEGER NOT NULL REFERENCES application_schema.projects(project_id),
  category_id INTEGER REFERENCES application_schema.task_categories(category_id),
  assigned_to_employee_id INTEGER REFERENCES application_schema.employees(employee_id),
  task_status VARCHAR(50) DEFAULT 'open',
  priority_level VARCHAR(50) DEFAULT 'normal',
  estimated_hours NUMERIC(8,2),
  actual_hours NUMERIC(8,2),
  due_date DATE,
  completion_date DATE,
  parent_task_id INTEGER REFERENCES application_schema.tasks(task_id),
  created_by INTEGER REFERENCES application_schema.employees(employee_id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_schema.user_roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  is_system_role BOOLEAN DEFAULT false,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_schema.role_permissions (
  role_permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES application_schema.user_roles(role_id),
  permission_name VARCHAR(255) NOT NULL,
  permission_description TEXT,
  resource_type VARCHAR(100) NOT NULL,
  can_create BOOLEAN DEFAULT false,
  can_read BOOLEAN DEFAULT false,
  can_update BOOLEAN DEFAULT false,
  can_delete BOOLEAN DEFAULT false,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_id, permission_name, resource_type)
);

CREATE TABLE application_schema.user_permissions (
  user_permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES application_schema.employees(employee_id),
  role_id INTEGER NOT NULL REFERENCES application_schema.user_roles(role_id),
  assigned_date DATE DEFAULT CURRENT_DATE,
  valid_from TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  valid_until TIMESTAMP WITH TIME ZONE,
  is_active BOOLEAN DEFAULT true,
  assigned_by INTEGER REFERENCES application_schema.employees(employee_id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, role_id)
);

CREATE TABLE application_schema.audit_logs (
  audit_log_id BIGSERIAL PRIMARY KEY,
  action_type VARCHAR(50) NOT NULL,
  table_name VARCHAR(255) NOT NULL,
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  changed_by_employee_id INTEGER REFERENCES application_schema.employees(employee_id),
  ip_address VARCHAR(50),
  action_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  details TEXT
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA application_schema TO app_admin, app_developer, app_viewer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA application_schema TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA application_schema TO app_admin;

GRANT SELECT, INSERT, UPDATE ON application_schema.departments TO app_developer;
GRANT SELECT, INSERT, UPDATE ON application_schema.employees TO app_developer;
GRANT SELECT, INSERT, UPDATE ON application_schema.projects TO app_developer;
GRANT SELECT, INSERT, UPDATE ON application_schema.project_assignments TO app_developer;
GRANT SELECT, INSERT, UPDATE ON application_schema.task_categories TO app_developer;
GRANT SELECT, INSERT, UPDATE ON application_schema.tasks TO app_developer;
GRANT SELECT, INSERT, UPDATE ON application_schema.user_roles TO app_developer;
GRANT SELECT, INSERT, UPDATE ON application_schema.role_permissions TO app_developer;
GRANT SELECT, INSERT, UPDATE ON application_schema.user_permissions TO app_developer;
GRANT SELECT, INSERT ON application_schema.audit_logs TO app_developer;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA application_schema TO app_developer;

GRANT SELECT ON application_schema.departments TO app_viewer;
GRANT SELECT ON application_schema.employees TO app_viewer;
GRANT SELECT ON application_schema.projects TO app_viewer;
GRANT SELECT ON application_schema.project_assignments TO app_viewer;
GRANT SELECT ON application_schema.task_categories TO app_viewer;
GRANT SELECT ON application_schema.tasks TO app_viewer;
GRANT SELECT ON application_schema.user_roles TO app_viewer;
GRANT SELECT ON application_schema.role_permissions TO app_viewer;
GRANT SELECT ON application_schema.user_permissions TO app_viewer;
GRANT SELECT ON application_schema.audit_logs TO app_viewer;

INSERT INTO application_schema.user_roles (role_name, role_description, is_system_role) VALUES 
  ('Administrator', 'Full system access with all permissions for managing users roles and system configurations', true),
  ('Manager', 'Project and team management permissions including resource allocation and task oversight', true),
  ('Developer', 'Development and task execution permissions with access to project details and assignments', true),
  ('Viewer', 'Read-only access to all resources and information without modification rights', true),
  ('Auditor', 'Audit log and compliance review access for regulatory and quality assurance purposes', true);

INSERT INTO application_schema.task_categories (category_name, category_description, category_color, display_order, is_system_category) VALUES 
  ('Feature Development', 'New feature development tasks and enhancements to existing functionality', '#0066CC', 1, true),
  ('Bug Fix', 'Bug fixing and issue resolution for production and development environments', '#FF6666', 2, true),
  ('Documentation', 'Documentation and knowledge management including technical specifications and guides', '#66CC99', 3, true),
  ('Testing', 'Quality assurance and testing tasks including unit integration and system testing', '#FFCC00', 4, true),
  ('Infrastructure', 'Infrastructure and DevOps tasks including deployment and system maintenance', '#9966FF', 5, true);