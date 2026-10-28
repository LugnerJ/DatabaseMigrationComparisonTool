DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS role_definitions CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP TABLE IF EXISTS activity_tracking CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;
DROP SCHEMA IF EXISTS app_schema CASCADE;

CREATE SCHEMA app_schema;

CREATE TABLE app_schema.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT true
);

CREATE TABLE app_schema.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INTEGER NOT NULL REFERENCES app_schema.departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) CHECK (salary > 0),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT true
);

CREATE TABLE app_schema.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_id INTEGER NOT NULL REFERENCES app_schema.departments(department_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE app_schema.project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES app_schema.employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES app_schema.projects(project_id),
    role_title VARCHAR(100),
    assignment_date DATE NOT NULL,
    completion_date DATE,
    hours_allocated NUMERIC(8, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(employee_id, project_id)
);

CREATE TABLE app_schema.role_definitions (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL UNIQUE,
    role_description TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app_schema.permissions (
    permission_id SERIAL PRIMARY KEY,
    permission_name VARCHAR(100) NOT NULL UNIQUE,
    permission_description TEXT,
    resource_type VARCHAR(50),
    action_type VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE app_schema.user_roles (
    user_role_id SERIAL PRIMARY KEY,
    role_id INTEGER NOT NULL REFERENCES app_schema.role_definitions(role_id),
    permission_id INTEGER NOT NULL REFERENCES app_schema.permissions(permission_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(role_id, permission_id)
);

CREATE TABLE app_schema.activity_tracking (
    activity_id BIGSERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES app_schema.employees(employee_id),
    activity_type VARCHAR(100),
    activity_description TEXT,
    affected_table VARCHAR(100),
    affected_record_id INTEGER,
    old_values JSONB,
    new_values JSONB,
    activity_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45)
);

CREATE TABLE app_schema.audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    user_name VARCHAR(255),
    action_performed VARCHAR(255),
    table_name VARCHAR(100),
    record_identifier INTEGER,
    change_summary TEXT,
    old_state JSONB,
    new_state JSONB,
    audit_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    session_id VARCHAR(255),
    status_code VARCHAR(10)
);

CREATE INDEX idx_employees_department ON app_schema.employees(department_id);
CREATE INDEX idx_employees_email ON app_schema.employees(email);
CREATE INDEX idx_projects_department ON app_schema.projects(department_id);
CREATE INDEX idx_assignments_employee ON app_schema.project_assignments(employee_id);
CREATE INDEX idx_assignments_project ON app_schema.project_assignments(project_id);
CREATE INDEX idx_user_roles_role ON app_schema.user_roles(role_id);
CREATE INDEX idx_user_roles_permission ON app_schema.user_roles(permission_id);
CREATE INDEX idx_activity_employee ON app_schema.activity_tracking(employee_id);
CREATE INDEX idx_activity_timestamp ON app_schema.activity_tracking(activity_timestamp);
CREATE INDEX idx_audit_timestamp ON app_schema.audit_logs(audit_timestamp);

INSERT INTO app_schema.role_definitions (role_name, role_description) VALUES
    ('Administrator', 'Full system access with all permissions'),
    ('Manager', 'Can manage employees and view reports'),
    ('Employee', 'Standard employee with limited access'),
    ('Read Only', 'Can only view data without modification');

INSERT INTO app_schema.permissions (permission_name, permission_description, resource_type, action_type) VALUES
    ('view_employees', 'View employee records', 'employees', 'SELECT'),
    ('create_employees', 'Create new employee records', 'employees', 'INSERT'),
    ('update_employees', 'Update employee records', 'employees', 'UPDATE'),
    ('delete_employees', 'Delete employee records', 'employees', 'DELETE'),
    ('view_projects', 'View project information', 'projects', 'SELECT'),
    ('create_projects', 'Create new projects', 'projects', 'INSERT'),
    ('update_projects', 'Update project information', 'projects', 'UPDATE'),
    ('delete_projects', 'Delete projects', 'projects', 'DELETE'),
    ('view_departments', 'View department information', 'departments', 'SELECT'),
    ('manage_departments', 'Manage department information', 'departments', 'UPDATE'),
    ('view_assignments', 'View project assignments', 'assignments', 'SELECT'),
    ('manage_assignments', 'Manage project assignments', 'assignments', 'INSERT,UPDATE,DELETE'),
    ('view_audit_logs', 'View audit logs', 'audit_logs', 'SELECT'),
    ('manage_permissions', 'Manage user permissions', 'permissions', 'UPDATE');

INSERT INTO app_schema.user_roles (role_id, permission_id) SELECT r.role_id, p.permission_id FROM app_schema.role_definitions r, app_schema.permissions p WHERE r.role_name = 'Administrator';

INSERT INTO app_schema.user_roles (role_id, permission_id) SELECT r.role_id, p.permission_id FROM app_schema.role_definitions r, app_schema.permissions p WHERE r.role_name = 'Manager' AND p.permission_name IN ('view_employees', 'view_projects', 'view_departments', 'view_assignments', 'manage_assignments');

INSERT INTO app_schema.user_roles (role_id, permission_id) SELECT r.role_id, p.permission_id FROM app_schema.role_definitions r, app_schema.permissions p WHERE r.role_name = 'Employee' AND p.permission_name IN ('view_employees', 'view_projects', 'view_departments', 'view_assignments');

INSERT INTO app_schema.user_roles (role_id, permission_id) SELECT r.role_id, p.permission_id FROM app_schema.role_definitions r, app_schema.permissions p WHERE r.role_name = 'Read Only' AND p.permission_name IN ('view_employees', 'view_projects', 'view_departments', 'view_assignments');

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON SCHEMA app_schema TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA app_schema TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA app_schema TO app_admin;

GRANT USAGE ON SCHEMA app_schema TO app_user;
GRANT SELECT, INSERT, UPDATE ON app_schema.employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON app_schema.projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON app_schema.project_assignments TO app_user;
GRANT SELECT ON app_schema.departments TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA app_schema TO app_user;

GRANT USAGE ON SCHEMA app_schema TO app_readonly;
GRANT SELECT ON ALL TABLES IN SCHEMA app_schema TO app_readonly;

ALTER TABLE app_schema.departments OWNER TO app_admin;
ALTER TABLE app_schema.employees OWNER TO app_admin;
ALTER TABLE app_schema.projects OWNER TO app_admin;
ALTER TABLE app_schema.project_assignments OWNER TO app_admin;
ALTER TABLE app_schema.role_definitions OWNER TO app_admin;
ALTER TABLE app_schema.permissions OWNER TO app_admin;
ALTER TABLE app_schema.user_roles OWNER TO app_admin;
ALTER TABLE app_schema.activity_tracking OWNER TO app_admin;
ALTER TABLE app_schema.audit_logs OWNER TO app_admin;