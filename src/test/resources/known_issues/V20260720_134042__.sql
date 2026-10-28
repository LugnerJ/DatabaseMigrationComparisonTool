DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS read_only_user;
DROP ROLE IF EXISTS admin_user;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_dependencies;
DROP TABLE IF EXISTS resource_allocation;
DROP TABLE IF EXISTS performance_metrics;
DROP TABLE IF EXISTS system_configuration;
DROP TABLE IF EXISTS user_accounts;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS resources;
CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(50) NOT NULL UNIQUE,
  parent_department_id INTEGER REFERENCES departments(department_id),
  budget_allocation DECIMAL(15, 2) DEFAULT 0.00,
  established_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE user_accounts (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(100) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  department_id INTEGER NOT NULL REFERENCES departments(department_id),
  hire_date DATE NOT NULL,
  employment_status VARCHAR(50) CHECK (employment_status IN ('active', 'inactive', 'on_leave', 'terminated')) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL UNIQUE,
  project_description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  budget DECIMAL(15, 2) NOT NULL CHECK (budget >= 0),
  status VARCHAR(50) CHECK (status IN ('planning', 'in_progress', 'on_hold', 'completed', 'cancelled')) DEFAULT 'planning',
  priority_level INTEGER CHECK (priority_level BETWEEN 1 AND 5) DEFAULT 3,
  created_by INTEGER NOT NULL REFERENCES user_accounts(user_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
  task_id SERIAL PRIMARY KEY,
  task_name VARCHAR(255) NOT NULL,
  task_description TEXT,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  assigned_to INTEGER REFERENCES user_accounts(user_id),
  start_date DATE NOT NULL,
  due_date DATE NOT NULL,
  completion_date DATE,
  status VARCHAR(50) CHECK (status IN ('not_started', 'in_progress', 'completed', 'blocked', 'cancelled')) DEFAULT 'not_started',
  estimated_hours DECIMAL(8, 2) NOT NULL CHECK (estimated_hours > 0),
  actual_hours DECIMAL(8, 2),
  priority_level INTEGER CHECK (priority_level BETWEEN 1 AND 5) DEFAULT 3,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE resources (
  resource_id SERIAL PRIMARY KEY,
  resource_name VARCHAR(255) NOT NULL UNIQUE,
  resource_type VARCHAR(100) NOT NULL CHECK (resource_type IN ('hardware', 'software', 'personnel', 'facility', 'other')),
  quantity_available INTEGER NOT NULL CHECK (quantity_available >= 0),
  quantity_in_use INTEGER DEFAULT 0 CHECK (quantity_in_use >= 0),
  unit_cost DECIMAL(12, 2) NOT NULL CHECK (unit_cost >= 0),
  depreciation_rate DECIMAL(5, 2) DEFAULT 0.0,
  last_maintenance_date DATE,
  next_maintenance_date DATE,
  status VARCHAR(50) CHECK (status IN ('available', 'in_use', 'maintenance', 'deprecated', 'disposed')) DEFAULT 'available',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_dependencies (
  dependency_id SERIAL PRIMARY KEY,
  task_id INTEGER NOT NULL REFERENCES tasks(task_id),
  depends_on_task_id INTEGER NOT NULL REFERENCES tasks(task_id),
  dependency_type VARCHAR(50) CHECK (dependency_type IN ('finish_to_start', 'start_to_start', 'finish_to_finish', 'start_to_finish')) DEFAULT 'finish_to_start',
  lag_days INTEGER DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT no_self_dependency CHECK (task_id != depends_on_task_id)
);
CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES user_accounts(user_id),
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  role VARCHAR(100) NOT NULL CHECK (role IN ('project_manager', 'team_lead', 'developer', 'designer', 'analyst', 'tester', 'contributor')),
  allocation_percentage DECIMAL(5, 2) NOT NULL CHECK (allocation_percentage BETWEEN 0 AND 100),
  start_date DATE NOT NULL,
  end_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE resource_allocation (
  allocation_id SERIAL PRIMARY KEY,
  resource_id INTEGER NOT NULL REFERENCES resources(resource_id),
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  allocated_quantity INTEGER NOT NULL CHECK (allocated_quantity > 0),
  allocation_start_date DATE NOT NULL,
  allocation_end_date DATE,
  allocation_cost DECIMAL(15, 2) NOT NULL CHECK (allocation_cost >= 0),
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE performance_metrics (
  metric_id SERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES user_accounts(user_id),
  project_id INTEGER REFERENCES projects(project_id),
  metric_date DATE NOT NULL,
  tasks_completed INTEGER DEFAULT 0 CHECK (tasks_completed >= 0),
  tasks_on_time INTEGER DEFAULT 0 CHECK (tasks_on_time >= 0),
  estimated_vs_actual_variance DECIMAL(5, 2),
  quality_score DECIMAL(5, 2) CHECK (quality_score BETWEEN 0 AND 100),
  productivity_index DECIMAL(8, 3),
  notes TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE department_hierarchy (
  hierarchy_id SERIAL PRIMARY KEY,
  parent_department_id INTEGER NOT NULL REFERENCES departments(department_id),
  child_department_id INTEGER NOT NULL REFERENCES departments(department_id),
  hierarchy_level INTEGER NOT NULL CHECK (hierarchy_level > 0),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT no_circular_hierarchy CHECK (parent_department_id != child_department_id)
);
CREATE TABLE user_permissions (
  permission_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES user_accounts(user_id),
  permission_name VARCHAR(255) NOT NULL,
  permission_type VARCHAR(100) CHECK (permission_type IN ('read', 'write', 'execute', 'delete', 'admin')) DEFAULT 'read',
  resource_type VARCHAR(100),
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  expires_at TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE system_configuration (
  config_id SERIAL PRIMARY KEY,
  config_key VARCHAR(255) NOT NULL UNIQUE,
  config_value TEXT NOT NULL,
  config_description TEXT,
  data_type VARCHAR(50) DEFAULT 'string',
  is_encrypted BOOLEAN DEFAULT FALSE,
  last_modified_by INTEGER REFERENCES user_accounts(user_id),
  last_modified_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  user_id INTEGER REFERENCES user_accounts(user_id),
  action_type VARCHAR(100) NOT NULL CHECK (action_type IN ('create', 'read', 'update', 'delete', 'export', 'import', 'login', 'logout', 'permission_change', 'other')),
  table_name VARCHAR(255) NOT NULL,
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  change_description TEXT,
  user_agent TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  status VARCHAR(50) CHECK (status IN ('success', 'failure', 'pending')) DEFAULT 'success'
);
CREATE INDEX idx_user_accounts_department ON user_accounts(department_id);
CREATE INDEX idx_user_accounts_email ON user_accounts(email);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_projects_created_by ON projects(created_by);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON tasks(assigned_to);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_resources_type ON resources(resource_type);
CREATE INDEX idx_resources_status ON resources(status);
CREATE INDEX idx_task_dependencies_task_id ON task_dependencies(task_id);
CREATE INDEX idx_task_dependencies_depends_on ON task_dependencies(depends_on_task_id);
CREATE INDEX idx_project_assignments_user_id ON project_assignments(user_id);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_resource_allocation_resource_id ON resource_allocation(resource_id);
CREATE INDEX idx_resource_allocation_project_id ON resource_allocation(project_id);
CREATE INDEX idx_performance_metrics_user_id ON performance_metrics(user_id);
CREATE INDEX idx_performance_metrics_project_id ON performance_metrics(project_id);
CREATE INDEX idx_performance_metrics_date ON performance_metrics(metric_date);
CREATE INDEX idx_user_permissions_user_id ON user_permissions(user_id);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_audit_logs_action ON audit_logs(action_type);
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO read_only_user;
GRANT USAGE ON SCHEMA public TO admin_user;
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_accounts TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON resources TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_dependencies TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON resource_allocation TO app_user;
GRANT SELECT, INSERT, UPDATE ON performance_metrics TO app_user;
GRANT SELECT ON departments TO read_only_user;
GRANT SELECT ON user_accounts TO read_only_user;
GRANT SELECT ON projects TO read_only_user;
GRANT SELECT ON tasks TO read_only_user;
GRANT SELECT ON resources TO read_only_user;
GRANT SELECT ON task_dependencies TO read_only_user;
GRANT SELECT ON project_assignments TO read_only_user;
GRANT SELECT ON resource_allocation TO read_only_user;
GRANT SELECT ON performance_metrics TO read_only_user;
GRANT ALL ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO admin_user;
GRANT ALL ON ALL TABLES IN SCHEMA public TO app_user;
GRANT ALL ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;
INSERT INTO departments (department_name, department_code, parent_department_id, budget_allocation) VALUES ('Executive', 'EXEC', NULL, 500000.00);
INSERT INTO departments (department_name, department_code, parent_department_id, budget_allocation) VALUES ('Engineering', 'ENG', 1, 1000000.00);
INSERT INTO departments (department_name, department_code, parent_department_id, budget_allocation) VALUES ('Sales', 'SALES', 1, 750000.00);
INSERT INTO departments (department_name, department_code, parent_department_id, budget_allocation) VALUES ('Human Resources', 'HR', 1, 300000.00);
INSERT INTO departments (department_name, department_code, parent_department_id, budget_allocation) VALUES ('Finance', 'FIN', 1, 400000.00);
INSERT INTO user_accounts (username, email, first_name, last_name, department_id, hire_date, employment_status) VALUES ('jsmith', 'john.smith@company.com', 'John', 'Smith', 1, '2020-01-15', 'active');
INSERT INTO user_accounts (username, email, first_name, last_name, department_id, hire_date, employment_status) VALUES ('mjones', 'mary.jones@company.com', 'Mary', 'Jones', 2, '2019-06-20', 'active');
INSERT INTO user_accounts (username, email, first_name, last_name, department_id, hire_date, employment_status) VALUES ('rbrown', 'robert.brown@company.com', 'Robert', 'Brown', 2, '2021-03-10', 'active');
INSERT INTO projects (project_name, project_description, start_date, end_date, budget, status, priority_level, created_by) VALUES ('Enterprise Portal', 'Development of company-wide enterprise portal system', '2024-01-01', '2024-12-31', 500000.00, 'in_progress', 5, 1);
INSERT INTO projects (project_name, project_description, start_date, end_date, budget, status, priority_level, created_by) VALUES ('Mobile Application', 'Cross-platform mobile application development', '2024-02-01', '2024-09-30', 350000.00, 'in_progress', 4, 2);
INSERT INTO resources (resource_name, resource_type, quantity_available, quantity_in_use, unit_cost, status) VALUES ('Server Hardware', 'hardware', 10, 5, 5000.00, 'available');
INSERT INTO resources (resource_name, resource_type, quantity_available, quantity_in_use, unit_cost, status) VALUES ('Development License', 'software', 50, 30, 250.00, 'available');
INSERT INTO system_configuration (config_key, config_value, config_description, data_type) VALUES ('max_concurrent_users', '1000', 'Maximum concurrent users allowed', 'integer');
INSERT INTO system_configuration (config_key, config_value, config_description, data_type) VALUES ('session_timeout_minutes', '30', 'Session timeout duration in minutes', 'integer');
INSERT INTO system_configuration (config_key, config_value, config_description, data_type) VALUES ('enable_audit_logging', 'true', 'Enable comprehensive audit logging', 'boolean')