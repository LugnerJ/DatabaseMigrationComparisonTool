DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS activity_logs CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS read_only_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  budget NUMERIC(15, 2) DEFAULT 0.00,
  manager_id INTEGER,
  location VARCHAR(255),
  phone_number VARCHAR(20)
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  department_id INTEGER REFERENCES departments(department_id) ON DELETE RESTRICT,
  hire_date DATE NOT NULL,
  salary NUMERIC(10, 2),
  position_title VARCHAR(150),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  phone_number VARCHAR(20),
  address TEXT,
  birth_date DATE
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  department_id INTEGER REFERENCES departments(department_id) ON DELETE RESTRICT,
  budget NUMERIC(15, 2),
  status VARCHAR(50) CHECK (status IN ('Planning', 'Active', 'On Hold', 'Completed', 'Cancelled')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  priority VARCHAR(50),
  completion_percentage NUMERIC(5, 2) DEFAULT 0.00
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE RESTRICT,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  role_on_project VARCHAR(100),
  hours_allocated NUMERIC(8, 2),
  assignment_date DATE NOT NULL,
  end_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE activity_logs (
  log_id SERIAL PRIMARY KEY,
  employee_id INTEGER REFERENCES employees(employee_id) ON DELETE RESTRICT,
  project_id INTEGER REFERENCES projects(project_id) ON DELETE RESTRICT,
  activity_type VARCHAR(100) NOT NULL,
  activity_description TEXT,
  logged_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  duration_minutes INTEGER,
  status VARCHAR(50),
  notes TEXT
);

CREATE TABLE role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
  role_name VARCHAR(100) NOT NULL,
  assigned_date DATE NOT NULL,
  revoked_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  permission_action VARCHAR(100) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  can_create BOOLEAN DEFAULT FALSE,
  can_read BOOLEAN DEFAULT FALSE,
  can_update BOOLEAN DEFAULT FALSE,
  can_delete BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  description TEXT,
  UNIQUE(role_name, permission_action, resource_type)
);

CREATE TABLE audit_logs (
  audit_id SERIAL PRIMARY KEY,
  user_name VARCHAR(255) NOT NULL,
  table_name VARCHAR(255) NOT NULL,
  operation VARCHAR(10) CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE')),
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255)
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_activity_logs_employee ON activity_logs(employee_id);
CREATE INDEX idx_activity_logs_project ON activity_logs(project_id);
CREATE INDEX idx_activity_logs_logged_at ON activity_logs(logged_at);
CREATE INDEX idx_role_assignments_employee ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_active ON role_assignments(is_active);
CREATE INDEX idx_user_permissions_role ON user_permissions(role_name);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_changed_at ON audit_logs(changed_at);
CREATE INDEX idx_audit_logs_user_name ON audit_logs(user_name);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO read_only_user;
GRANT CONNECT ON DATABASE postgres TO admin_user;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO read_only_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;

GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_user;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO admin_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO read_only_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL PRIVILEGES ON TABLES TO admin_user;

INSERT INTO departments (department_name, description, budget, location, phone_number) VALUES
  ('Engineering', 'Software and hardware engineering division', 500000.00, 'Building A', '555-0101'),
  ('Human Resources', 'HR and recruitment department', 150000.00, 'Building B', '555-0102'),
  ('Finance', 'Financial planning and accounting', 200000.00, 'Building C', '555-0103'),
  ('Marketing', 'Marketing and communications', 250000.00, 'Building A', '555-0104'),
  ('Operations', 'Business operations and management', 180000.00, 'Building D', '555-0105');

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, position_title, phone_number, address, birth_date) VALUES
  ('John', 'Smith', 'john.smith@company.com', 1, '2020-01-15', 95000.00, 'Senior Software Engineer', '555-1001', '123 Main St', '1985-03-10'),
  ('Sarah', 'Johnson', 'sarah.johnson@company.com', 1, '2021-06-20', 85000.00, 'Software Engineer', '555-1002', '456 Oak Ave', '1990-07-22'),
  ('Michael', 'Williams', 'michael.williams@company.com', 2, '2019-04-10', 75000.00, 'HR Manager', '555-1003', '789 Pine Rd', '1988-11-05'),
  ('Emma', 'Brown', 'emma.brown@company.com', 3, '2022-02-01', 70000.00, 'Financial Analyst', '555-1004', '321 Elm St', '1995-09-14'),
  ('David', 'Davis', 'david.davis@company.com', 4, '2021-09-15', 80000.00, 'Marketing Manager', '555-1005', '654 Maple Dr', '1987-12-25');

INSERT INTO projects (project_name, description, start_date, end_date, department_id, budget, status, priority, completion_percentage) VALUES
  ('Cloud Migration', 'Migrate legacy systems to cloud infrastructure', '2024-01-01', '2024-12-31', 1, 350000.00, 'Active', 'High', 45.50),
  ('Mobile App Development', 'Develop cross-platform mobile application', '2024-02-01', '2024-11-30', 1, 280000.00, 'Active', 'High', 62.30),
  ('HR System Upgrade', 'Upgrade HR management system to latest version', '2024-03-15', '2024-08-30', 2, 120000.00, 'Planning', 'Medium', 10.00),
  ('Financial Dashboard', 'Create real-time financial reporting dashboard', '2024-04-01', '2024-09-30', 3, 95000.00, 'Active', 'Medium', 55.75),
  ('Brand Refresh Campaign', 'Complete rebranding and marketing campaign', '2024-05-01', '2024-10-31', 4, 160000.00, 'Planning', 'Low', 5.00);

INSERT INTO project_assignments (project_id, employee_id, role_on_project, hours_allocated, assignment_date, is_active) VALUES
  (1, 1, 'Lead Architect', 40.00, '2024-01-01', TRUE),
  (1, 2, 'Developer', 40.00, '2024-01-15', TRUE),
  (2, 2, 'Team Lead', 40.00, '2024-02-01', TRUE),
  (3, 3, 'Project Manager', 30.00, '2024-03-15', TRUE),
  (4, 4, 'Data Analyst', 35.00, '2024-04-01', TRUE),
  (5, 5, 'Campaign Manager', 40.00, '2024-05-01', TRUE);

INSERT INTO role_assignments (employee_id, role_name, assigned_date, is_active) VALUES
  (1, 'Senior Developer', '2020-01-15', TRUE),
  (1, 'Team Lead', '2023-06-01', TRUE),
  (2, 'Developer', '2021-06-20', TRUE),
  (3, 'Manager', '2019-04-10', TRUE),
  (4, 'Analyst', '2022-02-01', TRUE),
  (5, 'Manager', '2021-09-15', TRUE);

INSERT INTO user_permissions (role_name, permission_action, resource_type, can_create, can_read, can_update, can_delete, description) VALUES
  ('Developer', 'Manage', 'Projects', TRUE, TRUE, TRUE, FALSE, 'Developers can create and manage projects'),
  ('Developer', 'View', 'Reports', FALSE, TRUE, FALSE, FALSE, 'Developers can view reports'),
  ('Manager', 'Manage', 'Employees', TRUE, TRUE, TRUE, TRUE, 'Managers have full control over employees'),
  ('Manager', 'Manage', 'Projects', TRUE, TRUE, TRUE, TRUE, 'Managers can manage all projects'),
  ('Analyst', 'View', 'Reports', FALSE, TRUE, FALSE, FALSE, 'Analysts can view reports'),
  ('Analyst', 'Manage', 'Data', TRUE, TRUE, TRUE, FALSE, 'Analysts can manage data'),
  ('Admin', 'Manage', 'All', TRUE, TRUE, TRUE, TRUE, 'Admins have full system access');

INSERT INTO activity_logs (employee_id, project_id, activity_type, activity_description, duration_minutes, status, notes) VALUES
  (1, 1, 'Development', 'Cloud migration architecture design', 480, 'Completed', 'Initial design phase completed successfully'),
  (2, 2, 'Development', 'Mobile app UI implementation', 420, 'In Progress', 'Working on user interface components'),
  (3, 3, 'Planning', 'HR system requirements gathering', 240, 'Completed', 'All requirements documented'),
  (4, 4, 'Analysis', 'Financial data analysis and modeling', 360, 'In Progress', 'Dashboard data model creation'),
  (5, 5, 'Planning', 'Marketing strategy development', 300, 'Completed', 'Strategy document finalized');

INSERT INTO audit_logs (user_name, table_name, operation, record_id, new_values, changed_at) VALUES
  ('app_user', 'employees', 'INSERT', 1, '{"first_name":"John","last_name":"Smith","email":"john.smith@company.com"}', CURRENT_TIMESTAMP),
  ('admin_user', 'projects', 'UPDATE', 1, '{"status":"Active","completion_percentage":45.50}', CURRENT_TIMESTAMP),
  ('app_user', 'project_assignments', 'INSERT', 1, '{"project_id":1,"employee_id":1,"role_on_project":"Lead Architect"}', CURRENT_TIMESTAMP);

REVOKE ALL ON ALL TABLES IN SCHEMA public FROM read_only_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

ALTER TABLE departments OWNER TO admin_user;
ALTER TABLE employees OWNER TO admin_user;
ALTER TABLE projects OWNER TO admin_user;
ALTER TABLE project_assignments OWNER TO admin_user;
ALTER TABLE activity_logs OWNER TO admin_user;
ALTER TABLE role_assignments OWNER TO admin_user;
ALTER TABLE user_permissions OWNER TO admin_user;
ALTER TABLE audit_logs OWNER TO admin_user;