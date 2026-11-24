DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

CREATE TABLE users (
  user_id SERIAL PRIMARY KEY,
  username VARCHAR(255) NOT NULL UNIQUE,
  email VARCHAR(255) NOT NULL UNIQUE,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE organizations (
  org_id SERIAL PRIMARY KEY,
  org_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  headquarters_location VARCHAR(255),
  founded_year INTEGER,
  employee_count INTEGER,
  industry_sector VARCHAR(100),
  website_url VARCHAR(255),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
  dept_id SERIAL PRIMARY KEY,
  org_id INTEGER NOT NULL REFERENCES organizations(org_id),
  dept_name VARCHAR(255) NOT NULL,
  dept_code VARCHAR(50) UNIQUE,
  manager_id INTEGER REFERENCES users(user_id),
  budget_allocation NUMERIC(15, 2),
  headcount_limit INTEGER,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY,
  org_id INTEGER NOT NULL REFERENCES organizations(org_id),
  dept_id INTEGER NOT NULL REFERENCES departments(dept_id),
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  start_date DATE,
  end_date DATE,
  project_status VARCHAR(50),
  budget_total NUMERIC(15, 2),
  budget_spent NUMERIC(15, 2),
  lead_user_id INTEGER REFERENCES users(user_id),
  priority_level VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  task_name VARCHAR(255) NOT NULL,
  task_description TEXT,
  assigned_to_user_id INTEGER REFERENCES users(user_id),
  task_status VARCHAR(50),
  priority INTEGER,
  estimated_hours NUMERIC(8, 2),
  actual_hours NUMERIC(8, 2),
  due_date DATE,
  completion_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE team_members (
  team_member_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  org_id INTEGER NOT NULL REFERENCES organizations(org_id),
  dept_id INTEGER NOT NULL REFERENCES departments(dept_id),
  role_title VARCHAR(100),
  employment_type VARCHAR(50),
  salary NUMERIC(12, 2),
  start_date DATE,
  end_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  reports_to_user_id INTEGER REFERENCES users(user_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resources (
  resource_id SERIAL PRIMARY KEY,
  resource_name VARCHAR(255) NOT NULL,
  resource_type VARCHAR(100),
  org_id INTEGER NOT NULL REFERENCES organizations(org_id),
  availability_status VARCHAR(50),
  acquisition_cost NUMERIC(12, 2),
  depreciation_value NUMERIC(12, 2),
  assigned_to_user_id INTEGER REFERENCES users(user_id),
  assigned_to_dept_id INTEGER REFERENCES departments(dept_id),
  procurement_date DATE,
  last_maintenance_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
  log_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  operation_type VARCHAR(50),
  record_id INTEGER,
  user_id_who_changed INTEGER REFERENCES users(user_id),
  old_values TEXT,
  new_values TEXT,
  timestamp_of_change TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(50),
  change_reason TEXT
);

CREATE TABLE permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(255) NOT NULL UNIQUE,
  permission_code VARCHAR(100) UNIQUE,
  description TEXT,
  category VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(255) NOT NULL UNIQUE,
  role_description TEXT,
  org_id INTEGER REFERENCES organizations(org_id),
  is_system_role BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_permissions (
  role_permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES user_roles(role_id),
  permission_id INTEGER NOT NULL REFERENCES permissions(permission_id),
  UNIQUE(role_id, permission_id)
);

CREATE TABLE user_assignments (
  assignment_id SERIAL PRIMARY KEY,
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  role_id INTEGER NOT NULL REFERENCES user_roles(role_id),
  org_id INTEGER REFERENCES organizations(org_id),
  assignment_start_date DATE,
  assignment_end_date DATE,
  assignment_status VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_organizations_org_name ON organizations(org_name);
CREATE INDEX idx_departments_org_id ON departments(org_id);
CREATE INDEX idx_departments_manager_id ON departments(manager_id);
CREATE INDEX idx_projects_org_id ON projects(org_id);
CREATE INDEX idx_projects_dept_id ON projects(dept_id);
CREATE INDEX idx_projects_lead_user_id ON projects(lead_user_id);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_to_user_id ON tasks(assigned_to_user_id);
CREATE INDEX idx_team_members_user_id ON team_members(user_id);
CREATE INDEX idx_team_members_org_id ON team_members(org_id);
CREATE INDEX idx_team_members_dept_id ON team_members(dept_id);
CREATE INDEX idx_resources_org_id ON resources(org_id);
CREATE INDEX idx_resources_assigned_to_user_id ON resources(assigned_to_user_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_user_id_who_changed ON audit_logs(user_id_who_changed);
CREATE INDEX idx_role_permissions_role_id ON role_permissions(role_id);
CREATE INDEX idx_role_permissions_permission_id ON role_permissions(permission_id);
CREATE INDEX idx_user_assignments_user_id ON user_assignments(user_id);
CREATE INDEX idx_user_assignments_role_id ON user_assignments(role_id);

DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_developer;
DROP USER IF EXISTS app_viewer;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE complex_migration_db TO app_admin;
GRANT CONNECT ON DATABASE complex_migration_db TO app_developer;
GRANT CONNECT ON DATABASE complex_migration_db TO app_viewer;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_developer;
GRANT USAGE ON SCHEMA public TO app_viewer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON team_members TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON resources TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_roles TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON permissions TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON role_permissions TO app_developer;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_assignments TO app_developer;

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_developer;

GRANT SELECT ON users TO app_viewer;
GRANT SELECT ON organizations TO app_viewer;
GRANT SELECT ON departments TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON tasks TO app_viewer;
GRANT SELECT ON team_members TO app_viewer;
GRANT SELECT ON resources TO app_viewer;
GRANT SELECT ON user_roles TO app_viewer;
GRANT SELECT ON permissions TO app_viewer;
GRANT SELECT ON audit_logs TO app_viewer;

INSERT INTO permissions (permission_name, permission_code, description, category) VALUES
('Create User', 'CREATE_USER', 'Ability to create new users in the system', 'User Management'),
('Delete User', 'DELETE_USER', 'Ability to delete users from the system', 'User Management'),
('Edit User', 'EDIT_USER', 'Ability to edit user information and details', 'User Management'),
('View User', 'VIEW_USER', 'Ability to view user information and profiles', 'User Management'),
('Create Organization', 'CREATE_ORG', 'Ability to create new organizations', 'Organization Management'),
('Delete Organization', 'DELETE_ORG', 'Ability to delete organizations from the system', 'Organization Management'),
('Edit Organization', 'EDIT_ORG', 'Ability to edit organization information', 'Organization Management'),
('View Organization', 'VIEW_ORG', 'Ability to view organization details and data', 'Organization Management'),
('Create Project', 'CREATE_PROJECT', 'Ability to create new projects', 'Project Management'),
('Delete Project', 'DELETE_PROJECT', 'Ability to delete projects from the system', 'Project Management'),
('Edit Project', 'EDIT_PROJECT', 'Ability to edit project information and settings', 'Project Management'),
('View Project', 'VIEW_PROJECT', 'Ability to view project details and progress', 'Project Management'),
('Create Task', 'CREATE_TASK', 'Ability to create new tasks within projects', 'Task Management'),
('Delete Task', 'DELETE_TASK', 'Ability to delete tasks from the system', 'Task Management'),
('Edit Task', 'EDIT_TASK', 'Ability to edit task information and assignments', 'Task Management'),
('View Task', 'VIEW_TASK', 'Ability to view task details and status', 'Task Management'),
('Assign Task', 'ASSIGN_TASK', 'Ability to assign tasks to team members', 'Task Management'),
('View Audit Logs', 'VIEW_AUDIT_LOGS', 'Ability to view system audit logs and changes', 'Audit');

INSERT INTO user_roles (role_name, role_description, is_system_role) VALUES
('System Administrator', 'Full system access with all permissions', TRUE),
('Project Manager', 'Manage projects, tasks, and team assignments', FALSE),
('Team Lead', 'Lead teams and manage departmental resources', FALSE),
('Developer', 'Work on tasks and contribute to projects', FALSE),
('Viewer', 'View-only access to all system data', FALSE);

INSERT INTO role_permissions (role_id, permission_id)
SELECT ur.role_id, p.permission_id
FROM user_roles ur, permissions p
WHERE ur.role_name = 'System Administrator';

INSERT INTO role_permissions (role_id, permission_id)
SELECT ur.role_id, p.permission_id
FROM user_roles ur, permissions p
WHERE ur.role_name = 'Project Manager'
AND p.permission_code IN ('CREATE_PROJECT', 'EDIT_PROJECT', 'VIEW_PROJECT', 'CREATE_TASK', 'EDIT_TASK', 'VIEW_TASK', 'ASSIGN_TASK', 'VIEW_USER');

INSERT INTO role_permissions (role_id, permission_id)
SELECT ur.role_id, p.permission_id
FROM user_roles ur, permissions p
WHERE ur.role_name = 'Team Lead'
AND p.permission_code IN ('VIEW_PROJECT', 'VIEW_TASK', 'EDIT_TASK', 'VIEW_USER', 'CREATE_TASK', 'ASSIGN_TASK');

INSERT INTO role_permissions (role_id, permission_id)
SELECT ur.role_id, p.permission_id
FROM user_roles ur, permissions p
WHERE ur.role_name = 'Developer'
AND p.permission_code IN ('VIEW_PROJECT', 'VIEW_TASK', 'EDIT_TASK', 'VIEW_USER');

INSERT INTO role_permissions (role_id, permission_id)
SELECT ur.role_id, p.permission_id
FROM user_roles ur, permissions p
WHERE ur.role_name = 'Viewer'
AND p.permission_code IN ('VIEW_USER', 'VIEW_ORG', 'VIEW_PROJECT', 'VIEW_TASK', 'VIEW_AUDIT_LOGS');