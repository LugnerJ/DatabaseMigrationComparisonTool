DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS role_assignments;
DROP TABLE IF EXISTS salary_information;
DROP TABLE IF EXISTS performance_reviews;
DROP TABLE IF EXISTS time_tracking;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_description TEXT,
  budget_allocation NUMERIC(15,2) DEFAULT 0.00,
  head_name VARCHAR(255),
  location VARCHAR(255),
  established_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  employee_code VARCHAR(50) UNIQUE NOT NULL,
  department_id INTEGER REFERENCES departments(department_id) ON DELETE RESTRICT,
  job_title VARCHAR(150),
  employment_type VARCHAR(50),
  hire_date DATE NOT NULL,
  date_of_birth DATE,
  address_street VARCHAR(255),
  address_city VARCHAR(100),
  address_state VARCHAR(100),
  address_postal_code VARCHAR(20),
  address_country VARCHAR(100),
  is_active BOOLEAN DEFAULT TRUE,
  emergency_contact_name VARCHAR(255),
  emergency_contact_phone VARCHAR(20),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL UNIQUE,
  project_description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
  project_manager_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  project_status VARCHAR(50) DEFAULT 'planning',
  start_date DATE NOT NULL,
  end_date DATE,
  budget_total NUMERIC(15,2),
  budget_spent NUMERIC(15,2) DEFAULT 0.00,
  priority_level VARCHAR(50) DEFAULT 'medium',
  client_name VARCHAR(255),
  is_billable BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE RESTRICT,
  task_name VARCHAR(255) NOT NULL,
  task_description TEXT,
  task_status VARCHAR(50) DEFAULT 'not_started',
  priority_level VARCHAR(50) DEFAULT 'medium',
  estimated_hours NUMERIC(8,2),
  actual_hours NUMERIC(8,2) DEFAULT 0.00,
  start_date DATE,
  due_date DATE NOT NULL,
  completion_date DATE,
  task_owner_id INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
  project_member_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE RESTRICT,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  role_on_project VARCHAR(100),
  allocation_percentage NUMERIC(5,2) DEFAULT 100.00,
  start_date DATE NOT NULL,
  end_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE task_assignments (
  task_assignment_id SERIAL PRIMARY KEY,
  task_id INTEGER NOT NULL REFERENCES tasks(task_id) ON DELETE RESTRICT,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  assigned_date DATE NOT NULL,
  expected_completion_date DATE,
  assignment_status VARCHAR(50) DEFAULT 'pending',
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(task_id, employee_id)
);

CREATE TABLE time_tracking (
  time_tracking_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  project_id INTEGER REFERENCES projects(project_id) ON DELETE RESTRICT,
  task_id INTEGER REFERENCES tasks(task_id) ON DELETE RESTRICT,
  tracking_date DATE NOT NULL,
  hours_worked NUMERIC(8,2) NOT NULL,
  work_description TEXT,
  is_billable BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE performance_reviews (
  review_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  reviewer_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  review_date DATE NOT NULL,
  rating_score NUMERIC(3,2),
  review_period_start DATE NOT NULL,
  review_period_end DATE NOT NULL,
  feedback_comments TEXT,
  improvement_areas TEXT,
  goals_for_next_period TEXT,
  is_confidential BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE salary_information (
  salary_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL UNIQUE REFERENCES employees(employee_id) ON DELETE RESTRICT,
  base_salary NUMERIC(12,2) NOT NULL,
  salary_currency VARCHAR(10) DEFAULT 'USD',
  salary_frequency VARCHAR(50) DEFAULT 'monthly',
  bonus_percentage NUMERIC(5,2) DEFAULT 0.00,
  start_date DATE NOT NULL,
  end_date DATE,
  is_current BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  role_name VARCHAR(100) NOT NULL,
  assigned_date DATE NOT NULL,
  end_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  user_name VARCHAR(100) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  permission_type VARCHAR(50) NOT NULL,
  grant_date DATE DEFAULT CURRENT_DATE,
  granted_by VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(user_name, table_name, permission_type)
);

CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER,
  operation_type VARCHAR(50) NOT NULL,
  operation_user VARCHAR(100),
  old_values TEXT,
  new_values TEXT,
  operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON time_tracking TO app_user;
GRANT SELECT, INSERT, UPDATE ON performance_reviews TO app_user;
GRANT SELECT, INSERT, UPDATE ON salary_information TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT SELECT, INSERT, UPDATE ON audit_logs TO app_user;

GRANT ALL PRIVILEGES ON departments TO admin_user;
GRANT ALL PRIVILEGES ON employees TO admin_user;
GRANT ALL PRIVILEGES ON projects TO admin_user;
GRANT ALL PRIVILEGES ON tasks TO admin_user;
GRANT ALL PRIVILEGES ON project_members TO admin_user;
GRANT ALL PRIVILEGES ON task_assignments TO admin_user;
GRANT ALL PRIVILEGES ON time_tracking TO admin_user;
GRANT ALL PRIVILEGES ON performance_reviews TO admin_user;
GRANT ALL PRIVILEGES ON salary_information TO admin_user;
GRANT ALL PRIVILEGES ON role_assignments TO admin_user;
GRANT ALL PRIVILEGES ON user_permissions TO admin_user;
GRANT ALL PRIVILEGES ON audit_logs TO admin_user;

GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON tasks TO readonly_user;
GRANT SELECT ON project_members TO readonly_user;
GRANT SELECT ON task_assignments TO readonly_user;
GRANT SELECT ON time_tracking TO readonly_user;
GRANT SELECT ON performance_reviews TO readonly_user;
GRANT SELECT ON salary_information TO readonly_user;
GRANT SELECT ON role_assignments TO readonly_user;
GRANT SELECT ON user_permissions TO readonly_user;
GRANT SELECT ON audit_logs TO readonly_user;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE tasks_task_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE project_members_project_member_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE task_assignments_task_assignment_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE time_tracking_time_tracking_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE performance_reviews_review_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE salary_information_salary_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE role_assignments_role_assignment_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_audit_id_seq TO app_user;

GRANT ALL PRIVILEGES ON SEQUENCE departments_department_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE employees_employee_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE projects_project_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE tasks_task_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE project_members_project_member_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE task_assignments_task_assignment_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE time_tracking_time_tracking_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE performance_reviews_review_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE salary_information_salary_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE role_assignments_role_assignment_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE user_permissions_permission_id_seq TO admin_user;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_audit_id_seq TO admin_user;

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_active ON employees(is_active);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_manager_id ON projects(project_manager_id);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_status ON tasks(task_status);
CREATE INDEX idx_tasks_due_date ON tasks(due_date);
CREATE INDEX idx_project_members_project_id ON project_members(project_id);
CREATE INDEX idx_project_members_employee_id ON project_members(employee_id);
CREATE INDEX idx_task_assignments_task_id ON task_assignments(task_id);
CREATE INDEX idx_task_assignments_employee_id ON task_assignments(employee_id);
CREATE INDEX idx_time_tracking_employee_id ON time_tracking(employee_id);
CREATE INDEX idx_time_tracking_date ON time_tracking(tracking_date);
CREATE INDEX idx_time_tracking_project_id ON time_tracking(project_id);
CREATE INDEX idx_performance_reviews_employee_id ON performance_reviews(employee_id);
CREATE INDEX idx_performance_reviews_date ON performance_reviews(review_date);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_active ON role_assignments(is_active);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(operation_timestamp);

INSERT INTO user_permissions (user_name, table_name, permission_type, granted_by) VALUES
('app_user', 'departments', 'SELECT', 'postgres'),
('app_user', 'departments', 'INSERT', 'postgres'),
('app_user', 'departments', 'UPDATE', 'postgres'),
('app_user', 'employees', 'SELECT', 'postgres'),
('app_user', 'employees', 'INSERT', 'postgres'),
('app_user', 'employees', 'UPDATE', 'postgres'),
('readonly_user', 'departments', 'SELECT', 'postgres'),
('readonly_user', 'employees', 'SELECT', 'postgres'),
('readonly_user', 'projects', 'SELECT', 'postgres'),
('readonly_user', 'tasks', 'SELECT', 'postgres'),
('admin_user', 'departments', 'ALL', 'postgres'),
('admin_user', 'employees', 'ALL', 'postgres'),
('admin_user', 'projects', 'ALL', 'postgres'),
('admin_user', 'tasks', 'ALL', 'postgres')