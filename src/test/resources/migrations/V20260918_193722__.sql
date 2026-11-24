DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS performance_reviews CASCADE;
DROP TABLE IF EXISTS salary_history CASCADE;
DROP TABLE IF EXISTS access_logs CASCADE;
DROP TABLE IF EXISTS system_configurations CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  budget NUMERIC(15,2) NOT NULL CHECK (budget >= 0),
  manager_email VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  termination_date DATE,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  job_title VARCHAR(150) NOT NULL,
  salary NUMERIC(12,2) NOT NULL CHECK (salary > 0),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  description TEXT,
  start_date DATE NOT NULL,
  end_date DATE NOT NULL CHECK (end_date >= start_date),
  budget NUMERIC(15,2) NOT NULL CHECK (budget >= 0),
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  project_status VARCHAR(50) NOT NULL DEFAULT 'Planning',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  role_on_project VARCHAR(100) NOT NULL,
  hours_allocated NUMERIC(8,2) NOT NULL CHECK (hours_allocated > 0),
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE NOT NULL CHECK (assignment_end_date >= assignment_start_date),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);

CREATE TABLE performance_reviews (
  review_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  review_date DATE NOT NULL,
  reviewer_id INTEGER NOT NULL REFERENCES employees(employee_id),
  rating NUMERIC(3,2) NOT NULL CHECK (rating >= 1 AND rating <= 5),
  comments TEXT,
  review_status VARCHAR(50) DEFAULT 'Draft',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE salary_history (
  salary_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
  old_salary NUMERIC(12,2) NOT NULL CHECK (old_salary > 0),
  new_salary NUMERIC(12,2) NOT NULL CHECK (new_salary > 0),
  effective_date DATE NOT NULL,
  reason VARCHAR(255),
  approved_by INTEGER REFERENCES employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  username VARCHAR(63) NOT NULL,
  resource_name VARCHAR(255) NOT NULL,
  permission_type VARCHAR(50) NOT NULL,
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by VARCHAR(63),
  expires_at TIMESTAMP,
  is_revoked BOOLEAN DEFAULT FALSE,
  UNIQUE(username, resource_name, permission_type)
);

CREATE TABLE access_logs (
  log_id SERIAL PRIMARY KEY,
  username VARCHAR(63) NOT NULL,
  action_type VARCHAR(100) NOT NULL,
  resource_accessed VARCHAR(255) NOT NULL,
  access_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  success BOOLEAN NOT NULL,
  error_message TEXT
);

CREATE TABLE system_configurations (
  config_id SERIAL PRIMARY KEY,
  config_key VARCHAR(255) NOT NULL UNIQUE,
  config_value TEXT NOT NULL,
  description VARCHAR(500),
  is_sensitive BOOLEAN DEFAULT FALSE,
  last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  modified_by VARCHAR(63)
);

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO readonly_user;
GRANT CONNECT ON DATABASE postgres TO admin_user;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON performance_reviews TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON salary_history TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_permissions TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON access_logs TO app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON system_configurations TO app_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON project_assignments TO readonly_user;
GRANT SELECT ON performance_reviews TO readonly_user;
GRANT SELECT ON salary_history TO readonly_user;
GRANT SELECT ON user_permissions TO readonly_user;
GRANT SELECT ON access_logs TO readonly_user;
GRANT SELECT ON system_configurations TO readonly_user;

GRANT ALL PRIVILEGES ON departments TO admin_user;
GRANT ALL PRIVILEGES ON employees TO admin_user;
GRANT ALL PRIVILEGES ON projects TO admin_user;
GRANT ALL PRIVILEGES ON project_assignments TO admin_user;
GRANT ALL PRIVILEGES ON performance_reviews TO admin_user;
GRANT ALL PRIVILEGES ON salary_history TO admin_user;
GRANT ALL PRIVILEGES ON user_permissions TO admin_user;
GRANT ALL PRIVILEGES ON access_logs TO admin_user;
GRANT ALL PRIVILEGES ON system_configurations TO admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;

INSERT INTO user_permissions (username, resource_name, permission_type, granted_by)
VALUES ('app_user', 'employees', 'SELECT', 'admin_user');

INSERT INTO user_permissions (username, resource_name, permission_type, granted_by)
VALUES ('app_user', 'employees', 'INSERT', 'admin_user');

INSERT INTO user_permissions (username, resource_name, permission_type, granted_by)
VALUES ('app_user', 'projects', 'SELECT', 'admin_user');

INSERT INTO user_permissions (username, resource_name, permission_type, granted_by)
VALUES ('app_user', 'projects', 'UPDATE', 'admin_user');

INSERT INTO user_permissions (username, resource_name, permission_type, granted_by)
VALUES ('readonly_user', 'employees', 'SELECT', 'admin_user');

INSERT INTO user_permissions (username, resource_name, permission_type, granted_by)
VALUES ('readonly_user', 'projects', 'SELECT', 'admin_user');

INSERT INTO user_permissions (username, resource_name, permission_type, granted_by)
VALUES ('readonly_user', 'salary_history', 'SELECT', 'admin_user');

INSERT INTO user_permissions (username, resource_name, permission_type, granted_by)
VALUES ('admin_user', 'system_configurations', 'SELECT', 'admin_user');

INSERT INTO user_permissions (username, resource_name, permission_type, granted_by)
VALUES ('admin_user', 'system_configurations', 'INSERT', 'admin_user');

INSERT INTO user_permissions (username, resource_name, permission_type, granted_by)
VALUES ('admin_user', 'user_permissions', 'SELECT', 'admin_user');

INSERT INTO user_permissions (username, resource_name, permission_type, granted_by)
VALUES ('admin_user', 'user_permissions', 'INSERT', 'admin_user');

INSERT INTO user_permissions (username, resource_name, permission_type, granted_by)
VALUES ('admin_user', 'user_permissions', 'UPDATE', 'admin_user');

INSERT INTO system_configurations (config_key, config_value, description, is_sensitive, modified_by)
VALUES ('max_employee_salary', '250000', 'Maximum allowed salary for non-executive employees', FALSE, 'admin_user');

INSERT INTO system_configurations (config_key, config_value, description, is_sensitive, modified_by)
VALUES ('min_project_duration_days', '30', 'Minimum duration in days for any project', FALSE, 'admin_user');

INSERT INTO system_configurations (config_key, config_value, description, is_sensitive, modified_by)
VALUES ('audit_log_retention_days', '365', 'Number of days to retain audit logs', FALSE, 'admin_user');

INSERT INTO system_configurations (config_key, config_value, description, is_sensitive, modified_by)
VALUES ('database_encryption_key', 'encrypted_key_value_12345', 'Encryption key for sensitive data', TRUE, 'admin_user');

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_employees_is_active ON employees(is_active);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_performance_reviews_employee_id ON performance_reviews(employee_id);
CREATE INDEX idx_performance_reviews_review_date ON performance_reviews(review_date);
CREATE INDEX idx_salary_history_employee_id ON salary_history(employee_id);
CREATE INDEX idx_user_permissions_username ON user_permissions(username);
CREATE INDEX idx_access_logs_username ON access_logs(username);
CREATE INDEX idx_access_logs_timestamp ON access_logs(access_timestamp);
CREATE INDEX idx_system_configurations_config_key ON system_configurations(config_key);

ALTER TABLE departments OWNER TO admin_user;
ALTER TABLE employees OWNER TO admin_user;
ALTER TABLE projects OWNER TO admin_user;
ALTER TABLE project_assignments OWNER TO admin_user;
ALTER TABLE performance_reviews OWNER TO admin_user;
ALTER TABLE salary_history OWNER TO admin_user;
ALTER TABLE user_permissions OWNER TO admin_user;
ALTER TABLE access_logs OWNER TO admin_user;
ALTER TABLE system_configurations OWNER TO admin_user;