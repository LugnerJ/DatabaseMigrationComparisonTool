DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS role_definitions CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS time_tracking CASCADE;
DROP TABLE IF EXISTS performance_reviews CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE TABLE departments (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  budget NUMERIC(12, 2) DEFAULT 0.00 CHECK (budget >= 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  department_id INTEGER NOT NULL REFERENCES departments(id),
  hire_date DATE NOT NULL,
  salary NUMERIC(10, 2) NOT NULL CHECK (salary > 0),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  id SERIAL PRIMARY KEY,
  name VARCHAR(255) NOT NULL,
  description TEXT,
  department_id INTEGER NOT NULL REFERENCES departments(id),
  start_date DATE NOT NULL,
  end_date DATE,
  status VARCHAR(50) DEFAULT 'active' CHECK (status IN ('active', 'completed', 'on_hold', 'cancelled')),
  budget NUMERIC(12, 2) NOT NULL CHECK (budget >= 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE project_assignments (
  id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  project_id INTEGER NOT NULL REFERENCES projects(id),
  assignment_date DATE NOT NULL,
  unassignment_date DATE,
  role VARCHAR(100) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, project_id),
  CONSTRAINT valid_assignment_dates CHECK (unassignment_date IS NULL OR unassignment_date >= assignment_date)
);

CREATE TABLE time_tracking (
  id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  project_id INTEGER NOT NULL REFERENCES projects(id),
  date DATE NOT NULL,
  hours_worked NUMERIC(5, 2) NOT NULL CHECK (hours_worked > 0 AND hours_worked <= 24),
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, project_id, date)
);

CREATE TABLE role_definitions (
  id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  description TEXT,
  level INTEGER NOT NULL CHECK (level >= 1 AND level <= 10),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE permissions (
  id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES role_definitions(id),
  resource VARCHAR(100) NOT NULL,
  action VARCHAR(50) NOT NULL,
  granted BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_id, resource, action)
);

CREATE TABLE user_roles (
  id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(id),
  role_id INTEGER NOT NULL REFERENCES role_definitions(id),
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  revoked_at TIMESTAMP,
  UNIQUE(employee_id, role_id)
);

CREATE TABLE audit_logs (
  id SERIAL PRIMARY KEY,
  user_id INTEGER,
  table_name VARCHAR(100) NOT NULL,
  operation VARCHAR(10) NOT NULL CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE')),
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  user_agent TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_assignments_employee ON project_assignments(employee_id);
CREATE INDEX idx_project_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_time_tracking_employee ON time_tracking(employee_id);
CREATE INDEX idx_time_tracking_project ON time_tracking(project_id);
CREATE INDEX idx_time_tracking_date ON time_tracking(date);
CREATE INDEX idx_permissions_role ON permissions(role_id);
CREATE INDEX idx_user_roles_employee ON user_roles(employee_id);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_created ON audit_logs(created_at);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT USAGE ON SCHEMA public TO app_user, readonly_user, admin_user;

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, project_assignments, time_tracking, role_definitions, permissions, user_roles TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON departments, employees, projects, project_assignments, time_tracking, role_definitions, permissions, user_roles, audit_logs TO readonly_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;
GRANT ALL PRIVILEGES ON SCHEMA public TO admin_user;

REVOKE DELETE ON departments, employees, projects FROM app_user;
REVOKE INSERT, UPDATE, DELETE ON audit_logs FROM app_user;
REVOKE ALL PRIVILEGES ON audit_logs FROM readonly_user;

INSERT INTO role_definitions (role_name, description, level) VALUES
('administrator', 'Full system access with all permissions', 10),
('manager', 'Department and project management capabilities', 7),
('team_lead', 'Team coordination and oversight responsibilities', 5),
('developer', 'Standard development and project work permissions', 3),
('viewer', 'Read-only access to assigned resources', 1);

INSERT INTO permissions (role_id, resource, action, granted) 
SELECT r.id, resource, action, TRUE FROM role_definitions r, 
(VALUES ('employees', 'view'), ('employees', 'edit'), ('projects', 'view'), ('projects', 'create'), ('time_tracking', 'view'), ('time_tracking', 'create')) AS p(resource, action)
WHERE r.role_name = 'administrator';

INSERT INTO permissions (role_id, resource, action, granted)
SELECT r.id, resource, action, TRUE FROM role_definitions r,
(VALUES ('projects', 'view'), ('projects', 'edit'), ('employees', 'view'), ('time_tracking', 'view')) AS p(resource, action)
WHERE r.role_name = 'manager';

INSERT INTO permissions (role_id, resource, action, granted)
SELECT r.id, resource, action, TRUE FROM role_definitions r,
(VALUES ('projects', 'view'), ('time_tracking', 'create'), ('employees', 'view')) AS p(resource, action)
WHERE r.role_name = 'developer';

ALTER TABLE departments OWNER TO admin_user;
ALTER TABLE employees OWNER TO admin_user;
ALTER TABLE projects OWNER TO admin_user;
ALTER TABLE project_assignments OWNER TO admin_user;
ALTER TABLE time_tracking OWNER TO admin_user;
ALTER TABLE role_definitions OWNER TO admin_user;
ALTER TABLE permissions OWNER TO admin_user;
ALTER TABLE user_roles OWNER TO admin_user;
ALTER TABLE audit_logs OWNER TO admin_user;

GRANT SELECT ON role_definitions, permissions TO readonly_user;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO app_user, admin_user;