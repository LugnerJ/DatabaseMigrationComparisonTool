DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_permissions CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS roles CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS organizations CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS activity_tracking CASCADE;
DROP TABLE IF EXISTS resource_allocation CASCADE;
DROP TABLE IF EXISTS compliance_records CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_supervisor;
CREATE TABLE organizations (
  organization_id SERIAL PRIMARY KEY NOT NULL,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_code VARCHAR(50) NOT NULL UNIQUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  is_active BOOLEAN DEFAULT TRUE NOT NULL,
  contact_email VARCHAR(255),
  phone_number VARCHAR(20)
);
CREATE TABLE departments (
  department_id SERIAL PRIMARY KEY NOT NULL,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  is_active BOOLEAN DEFAULT TRUE NOT NULL,
  budget_allocation NUMERIC(15,2),
  CONSTRAINT unique_dept_per_org UNIQUE (organization_id, department_code)
);
CREATE TABLE users (
  user_id SERIAL PRIMARY KEY NOT NULL,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  department_id INTEGER REFERENCES departments(department_id),
  username VARCHAR(255) NOT NULL UNIQUE,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  is_active BOOLEAN DEFAULT TRUE NOT NULL,
  last_login_at TIMESTAMP,
  failed_login_attempts INTEGER DEFAULT 0 NOT NULL,
  account_locked_until TIMESTAMP
);
CREATE TABLE roles (
  role_id SERIAL PRIMARY KEY NOT NULL,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  role_name VARCHAR(255) NOT NULL,
  role_description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  is_system_role BOOLEAN DEFAULT FALSE NOT NULL,
  CONSTRAINT unique_role_per_org UNIQUE (organization_id, role_name)
);
CREATE TABLE permissions (
  permission_id SERIAL PRIMARY KEY NOT NULL,
  permission_name VARCHAR(255) NOT NULL UNIQUE,
  permission_description TEXT,
  permission_category VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  is_critical BOOLEAN DEFAULT FALSE NOT NULL
);
CREATE TABLE role_permissions (
  role_permission_id SERIAL PRIMARY KEY NOT NULL,
  role_id INTEGER NOT NULL REFERENCES roles(role_id),
  permission_id INTEGER NOT NULL REFERENCES permissions(permission_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  CONSTRAINT unique_role_perm UNIQUE (role_id, permission_id)
);
CREATE TABLE user_roles (
  user_role_id SERIAL PRIMARY KEY NOT NULL,
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  role_id INTEGER NOT NULL REFERENCES roles(role_id),
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  assigned_by INTEGER REFERENCES users(user_id),
  CONSTRAINT unique_user_role UNIQUE (user_id, role_id)
);
CREATE TABLE user_permissions (
  user_permission_id SERIAL PRIMARY KEY NOT NULL,
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  permission_id INTEGER NOT NULL REFERENCES permissions(permission_id),
  permission_source VARCHAR(50) NOT NULL DEFAULT 'DIRECT',
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  granted_by INTEGER REFERENCES users(user_id),
  CONSTRAINT unique_user_direct_perm UNIQUE (user_id, permission_id)
);
CREATE TABLE projects (
  project_id SERIAL PRIMARY KEY NOT NULL,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  department_id INTEGER REFERENCES departments(department_id),
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  project_status VARCHAR(50) DEFAULT 'PLANNING' NOT NULL,
  start_date DATE,
  end_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  budget_allocated NUMERIC(15,2),
  CONSTRAINT unique_proj_per_org UNIQUE (organization_id, project_name)
);
CREATE TABLE project_assignments (
  assignment_id SERIAL PRIMARY KEY NOT NULL,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  role_in_project VARCHAR(100),
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  assignment_status VARCHAR(50) DEFAULT 'ACTIVE' NOT NULL,
  CONSTRAINT unique_project_user UNIQUE (project_id, user_id)
);
CREATE TABLE resource_allocation (
  allocation_id SERIAL PRIMARY KEY NOT NULL,
  project_id INTEGER NOT NULL REFERENCES projects(project_id),
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  allocation_percentage NUMERIC(5,2) NOT NULL,
  allocation_start_date DATE NOT NULL,
  allocation_end_date DATE,
  allocated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  allocated_by INTEGER REFERENCES users(user_id),
  CONSTRAINT valid_allocation_percentage CHECK (allocation_percentage BETWEEN 0 AND 100)
);
CREATE TABLE activity_tracking (
  activity_id SERIAL PRIMARY KEY NOT NULL,
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  project_id INTEGER REFERENCES projects(project_id),
  activity_type VARCHAR(100) NOT NULL,
  activity_description TEXT,
  activity_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  ip_address VARCHAR(45),
  session_identifier VARCHAR(255),
  activity_status VARCHAR(50) DEFAULT 'COMPLETED' NOT NULL
);
CREATE TABLE compliance_records (
  compliance_id SERIAL PRIMARY KEY NOT NULL,
  organization_id INTEGER NOT NULL REFERENCES organizations(organization_id),
  user_id INTEGER NOT NULL REFERENCES users(user_id),
  compliance_type VARCHAR(100) NOT NULL,
  compliance_description TEXT,
  compliance_status VARCHAR(50) DEFAULT 'PENDING' NOT NULL,
  compliance_date DATE NOT NULL,
  due_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  reviewed_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE audit_logs (
  audit_id SERIAL PRIMARY KEY NOT NULL,
  table_name VARCHAR(255) NOT NULL,
  operation_type VARCHAR(50) NOT NULL,
  user_id INTEGER REFERENCES users(user_id),
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  operation_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
  operation_status VARCHAR(50) DEFAULT 'SUCCESS' NOT NULL
);
CREATE INDEX idx_users_org ON users(organization_id);
CREATE INDEX idx_users_dept ON users(department_id);
CREATE INDEX idx_users_active ON users(is_active);
CREATE INDEX idx_departments_org ON departments(organization_id);
CREATE INDEX idx_roles_org ON roles(organization_id);
CREATE INDEX idx_role_permissions_role ON role_permissions(role_id);
CREATE INDEX idx_role_permissions_perm ON role_permissions(permission_id);
CREATE INDEX idx_user_roles_user ON user_roles(user_id);
CREATE INDEX idx_user_roles_role ON user_roles(role_id);
CREATE INDEX idx_user_permissions_user ON user_permissions(user_id);
CREATE INDEX idx_projects_org ON projects(organization_id);
CREATE INDEX idx_projects_dept ON projects(department_id);
CREATE INDEX idx_project_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_user ON project_assignments(user_id);
CREATE INDEX idx_resource_allocation_project ON resource_allocation(project_id);
CREATE INDEX idx_resource_allocation_user ON resource_allocation(user_id);
CREATE INDEX idx_activity_tracking_user ON activity_tracking(user_id);
CREATE INDEX idx_activity_tracking_project ON activity_tracking(project_id);
CREATE INDEX idx_activity_tracking_timestamp ON activity_tracking(activity_timestamp);
CREATE INDEX idx_compliance_records_org ON compliance_records(organization_id);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(operation_timestamp);
INSERT INTO organizations (organization_name, organization_code, contact_email, phone_number) VALUES ('Acme Corporation', 'ACME', 'contact@acme.com', '+1-555-0100');
INSERT INTO organizations (organization_name, organization_code, contact_email, phone_number) VALUES ('TechVision Inc', 'TECHVISION', 'info@techvision.com', '+1-555-0200');
INSERT INTO departments (organization_id, department_name, department_code, budget_allocation) VALUES (1, 'Engineering Department', 'ENG', 500000.00);
INSERT INTO departments (organization_id, department_name, department_code, budget_allocation) VALUES (1, 'Human Resources Department', 'HR', 250000.00);
INSERT INTO departments (organization_id, department_name, department_code, budget_allocation) VALUES (2, 'Product Development', 'PROD', 750000.00);
INSERT INTO permissions (permission_name, permission_description, permission_category, is_critical) VALUES ('CREATE_USER', 'Permission to create new user accounts in the system', 'USER_MANAGEMENT', TRUE);
INSERT INTO permissions (permission_name, permission_description, permission_category, is_critical) VALUES ('DELETE_USER', 'Permission to delete user accounts from the system', 'USER_MANAGEMENT', TRUE);
INSERT INTO permissions (permission_name, permission_description, permission_category, is_critical) VALUES ('EDIT_USER', 'Permission to modify user account details and information', 'USER_MANAGEMENT', FALSE);
INSERT INTO permissions (permission_name, permission_description, permission_category, is_critical) VALUES ('VIEW_USER', 'Permission to view user account information and details', 'USER_MANAGEMENT', FALSE);
INSERT INTO permissions (permission_name, permission_description, permission_category, is_critical) VALUES ('CREATE_PROJECT', 'Permission to create new projects within the system', 'PROJECT_MANAGEMENT', TRUE);
INSERT INTO permissions (permission_name, permission_description, permission_category, is_critical) VALUES ('DELETE_PROJECT', 'Permission to delete projects from the system', 'PROJECT_MANAGEMENT', TRUE);
INSERT INTO permissions (permission_name, permission_description, permission_category, is_critical) VALUES ('VIEW_PROJECT', 'Permission to view project information and details', 'PROJECT_MANAGEMENT', FALSE);
INSERT INTO permissions (permission_name, permission_description, permission_category, is_critical) VALUES ('ASSIGN_RESOURCE', 'Permission to assign users to projects and allocate resources', 'RESOURCE_MANAGEMENT', FALSE);
INSERT INTO permissions (permission_name, permission_description, permission_category, is_critical) VALUES ('VIEW_AUDIT_LOG', 'Permission to view system audit logs and activity records', 'AUDIT_MANAGEMENT', TRUE);
INSERT INTO permissions (permission_name, permission_description, permission_category, is_critical) VALUES ('MANAGE_COMPLIANCE', 'Permission to manage compliance records and requirements', 'COMPLIANCE_MANAGEMENT', TRUE);
INSERT INTO roles (organization_id, role_name, role_description, is_system_role) VALUES (1, 'System Administrator', 'Full system access and administrative capabilities', TRUE);
INSERT INTO roles (organization_id, role_name, role_description, is_system_role) VALUES (1, 'Project Manager', 'Can manage projects and assign resources', FALSE);
INSERT INTO roles (organization_id, role_name, role_description, is_system_role) VALUES (1, 'Team Member', 'Can view projects and participate in assigned tasks', FALSE);
INSERT INTO roles (organization_id, role_name, role_description, is_system_role) VALUES (2, 'System Administrator', 'Full system access and administrative capabilities', TRUE);
INSERT INTO role_permissions (role_id, permission_id) SELECT r.role_id, p.permission_id FROM roles r, permissions p WHERE r.role_name = 'System Administrator' AND r.organization_id = 1 AND p.permission_category IN ('USER_MANAGEMENT', 'PROJECT_MANAGEMENT', 'AUDIT_MANAGEMENT', 'COMPLIANCE_MANAGEMENT');
INSERT INTO role_permissions (role_id, permission_id) SELECT r.role_id, p.permission_id FROM roles r, permissions p WHERE r.role_name = 'Project Manager' AND r.organization_id = 1 AND p.permission_name IN ('CREATE_PROJECT', 'VIEW_PROJECT', 'ASSIGN_RESOURCE', 'VIEW_USER');
INSERT INTO role_permissions (role_id, permission_id) SELECT r.role_id, p.permission_id FROM roles r, permissions p WHERE r.role_name = 'Team Member' AND r.organization_id = 1 AND p.permission_name IN ('VIEW_PROJECT', 'VIEW_USER');
INSERT INTO users (organization_id, department_id, username, email_address, first_name, last_name, is_active) VALUES (1, 1, 'john_admin', 'john.admin@acme.com', 'John', 'Administrator', TRUE);
INSERT INTO users (organization_id, department_id, username, email_address, first_name, last_name, is_active) VALUES (1, 1, 'sarah_pm', 'sarah.pm@acme.com', 'Sarah', 'ProjectManager', TRUE);
INSERT INTO users (organization_id, department_id, username, email_address, first_name, last_name, is_active) VALUES (1, 2, 'mike_hr', 'mike.hr@acme.com', 'Mike', 'HRSpecialist', TRUE);
INSERT INTO users (organization_id, department_id, username, email_address, first_name, last_name, is_active) VALUES (2, 3, 'alice_dev', 'alice.dev@techvision.com', 'Alice', 'Developer', TRUE);
INSERT INTO user_roles (user_id, role_id) SELECT u.user_id, r.role_id FROM users u, roles r WHERE u.username = 'john_admin' AND r.role_name = 'System Administrator' AND r.organization_id = 1;
INSERT INTO user_roles (user_id, role_id) SELECT u.user_id, r.role_id FROM users u, roles r WHERE u.username = 'sarah_pm' AND r.role_name = 'Project Manager' AND r.organization_id = 1;
INSERT INTO user_roles (user_id, role_id) SELECT u.user_id, r.role_id FROM users u, roles r WHERE u.username = 'mike_hr' AND r.role_name = 'Team Member' AND r.organization_id = 1;
INSERT INTO projects (organization_id, department_id, project_name, project_description, project_status, start_date, budget_allocated) VALUES (1, 1, 'Cloud Migration Initiative', 'Comprehensive cloud infrastructure migration project', 'IN_PROGRESS', '2024-01-15', 500000.00);
INSERT INTO projects (organization_id, department_id, project_name, project_description, project_status, start_date, budget_allocated) VALUES (2, 3, 'AI Research Platform', 'Advanced artificial intelligence research and development platform', 'PLANNING', '2024-02-01', 1000000.00);
INSERT INTO project_assignments (project_id, user_id, role_in_project, assignment_status) SELECT p.project_id, u.user_id, 'Lead Developer', 'ACTIVE' FROM projects p, users u WHERE p.project_name = 'Cloud Migration Initiative' AND u.username = 'john_admin';
INSERT INTO project_assignments (project_id, user_id, role_in_project, assignment_status) SELECT p.project_id, u.user_id, 'Project Coordinator', 'ACTIVE' FROM projects p, users u WHERE p.project_name = 'Cloud Migration Initiative' AND u.username = 'sarah_pm';
INSERT INTO resource_allocation (project_id, user_id, allocation_percentage, allocation_start_date, allocation_end_date, allocated_by) SELECT p.project_id, u.user_id, 80.00, '2024-01-15', '2024-12-31', u2.user_id FROM projects p, users u, users u2 WHERE p.project_name = 'Cloud Migration Initiative' AND u.username = 'john_admin' AND u2.username = 'john_admin';
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_supervisor WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_supervisor;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT ON organizations, departments, projects, users, roles, permissions, role_permissions, user_roles, audit_logs, compliance_records TO app_supervisor;
GRANT SELECT, INSERT, UPDATE ON activity_tracking, resource_allocation TO app_supervisor;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_supervisor;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO app_admin;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO app_readonly;