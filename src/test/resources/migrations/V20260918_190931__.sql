DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_tasks CASCADE;
DROP TABLE IF EXISTS task_assignments CASCADE;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOSUPERUSER NOCREATEDB NOCREATEROLE;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  description TEXT,
  budget NUMERIC(15, 2) DEFAULT 0.00,
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  hire_date DATE NOT NULL,
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  salary NUMERIC(15, 2),
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  start_date DATE NOT NULL,
  end_date DATE,
  project_status VARCHAR(50) DEFAULT 'PLANNING',
  budget_allocated NUMERIC(15, 2),
  budget_spent NUMERIC(15, 2) DEFAULT 0.00,
  created_by INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_tasks (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  task_name VARCHAR(255) NOT NULL,
  task_description TEXT,
  task_status VARCHAR(50) DEFAULT 'PENDING',
  priority_level VARCHAR(20) DEFAULT 'MEDIUM',
  estimated_hours NUMERIC(10, 2),
  actual_hours NUMERIC(10, 2),
  due_date DATE,
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE task_assignments (
  assignment_id SERIAL PRIMARY KEY,
  task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  assigned_date TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  completion_date TIMESTAMP WITHOUT TIME ZONE,
  assignment_status VARCHAR(50) DEFAULT 'ASSIGNED',
  notes TEXT,
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  assigned_date DATE DEFAULT CURRENT_DATE,
  end_date DATE,
  is_primary BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(100) NOT NULL UNIQUE,
  permission_description TEXT,
  permission_category VARCHAR(50),
  created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  operation_type VARCHAR(20) NOT NULL,
  employee_id INTEGER REFERENCES employees(employee_id),
  old_values TEXT,
  new_values TEXT,
  change_timestamp TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent TEXT
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_created_by ON projects(created_by);
CREATE INDEX idx_project_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_task_assignments_task_id ON task_assignments(task_id);
CREATE INDEX idx_task_assignments_employee_id ON task_assignments(employee_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_employee_id ON audit_logs(employee_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);

GRANT CONNECT ON DATABASE postgres TO app_readonly;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_admin;

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_admin;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT SELECT ON audit_logs TO app_user;

GRANT USAGE ON SEQUENCE departments_department_id_seq TO app_user;
GRANT USAGE ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT USAGE ON SEQUENCE projects_project_id_seq TO app_user;
GRANT USAGE ON SEQUENCE project_tasks_task_id_seq TO app_user;
GRANT USAGE ON SEQUENCE task_assignments_assignment_id_seq TO app_user;
GRANT USAGE ON SEQUENCE role_assignments_role_assignment_id_seq TO app_user;
GRANT USAGE ON SEQUENCE user_permissions_permission_id_seq TO app_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON SCHEMA public TO app_admin;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO app_admin;

INSERT INTO user_permissions (permission_name, permission_description, permission_category) VALUES
('CREATE_PROJECT', 'Permission to create new projects in the system', 'PROJECT_MANAGEMENT'),
('EDIT_PROJECT', 'Permission to edit existing projects and their details', 'PROJECT_MANAGEMENT'),
('DELETE_PROJECT', 'Permission to delete projects from the system', 'PROJECT_MANAGEMENT'),
('VIEW_PROJECT', 'Permission to view project details and information', 'PROJECT_MANAGEMENT'),
('CREATE_TASK', 'Permission to create new tasks within projects', 'TASK_MANAGEMENT'),
('EDIT_TASK', 'Permission to edit existing tasks and their details', 'TASK_MANAGEMENT'),
('DELETE_TASK', 'Permission to delete tasks from the system', 'TASK_MANAGEMENT'),
('VIEW_TASK', 'Permission to view task details and assignments', 'TASK_MANAGEMENT'),
('ASSIGN_TASK', 'Permission to assign tasks to employees', 'TASK_ASSIGNMENT'),
('VIEW_AUDIT_LOG', 'Permission to view audit logs and system changes', 'AUDIT'),
('MANAGE_USERS', 'Permission to manage user accounts and roles', 'USER_MANAGEMENT'),
('VIEW_REPORTS', 'Permission to view business reports and analytics', 'REPORTING');

INSERT INTO departments (department_name, department_code, description, budget) VALUES
('Engineering', 'ENG', 'Software and hardware engineering division', 500000.00),
('Human Resources', 'HR', 'Human resources and recruitment department', 150000.00),
('Finance', 'FIN', 'Financial planning and accounting department', 200000.00);

INSERT INTO employees (first_name, last_name, email_address, phone_number, department_id, hire_date, employment_status, salary) VALUES
('John', 'Smith', 'john.smith@company.com', '555-0101', 1, '2022-01-15', 'ACTIVE', 95000.00),
('Sarah', 'Johnson', 'sarah.johnson@company.com', '555-0102', 2, '2021-06-20', 'ACTIVE', 75000.00),
('Michael', 'Williams', 'michael.williams@company.com', '555-0103', 1, '2023-03-10', 'ACTIVE', 85000.00),
('Emily', 'Brown', 'emily.brown@company.com', '555-0104', 3, '2020-11-05', 'ACTIVE', 80000.00);

INSERT INTO projects (project_name, project_description, department_id, start_date, end_date, project_status, budget_allocated, created_by) VALUES
('Mobile App Development', 'Development of a cross-platform mobile application for iOS and Android', 1, '2024-01-01', '2024-12-31', 'IN_PROGRESS', 250000.00, 1),
('Cloud Infrastructure Migration', 'Migration of legacy systems to cloud-based infrastructure with improved scalability', 1, '2024-02-15', '2024-11-30', 'IN_PROGRESS', 180000.00, 3),
('HR Management System', 'Implementation of a comprehensive human resources management system for better employee tracking', 2, '2024-03-01', '2024-09-30', 'PLANNING', 120000.00, 2);

INSERT INTO project_tasks (project_id, task_name, task_description, task_status, priority_level, estimated_hours, due_date) VALUES
(1, 'UI Design and Mockups', 'Create comprehensive UI designs and interactive mockups for all application screens', 'IN_PROGRESS', 'HIGH', 80.00, '2024-02-28'),
(1, 'Backend API Development', 'Develop RESTful APIs for user authentication, data management, and third-party integrations', 'PENDING', 'HIGH', 120.00, '2024-04-30'),
(2, 'Infrastructure Assessment', 'Assess current infrastructure and identify systems requiring migration to cloud platform', 'COMPLETED', 'HIGH', 40.00, '2024-03-15'),
(2, 'Cloud Environment Setup', 'Configure and set up cloud environments with appropriate security groups and networking', 'IN_PROGRESS', 'HIGH', 60.00, '2024-05-15'),
(3, 'Requirements Gathering', 'Gather detailed business requirements from all stakeholders and departments', 'PENDING', 'MEDIUM', 50.00, '2024-04-15');

INSERT INTO task_assignments (task_id, employee_id, assignment_status) VALUES
(1, 1, 'ASSIGNED'),
(2, 1, 'ASSIGNED'),
(3, 3, 'COMPLETED'),
(4, 3, 'ASSIGNED'),
(5, 2, 'ASSIGNED');

INSERT INTO role_assignments (employee_id, role_name, is_primary) VALUES
(1, 'Senior Software Engineer', TRUE),
(1, 'Project Lead', FALSE),
(3, 'Software Engineer', TRUE),
(2, 'HR Manager', TRUE),
(4, 'Finance Manager', TRUE);

COMMIT;