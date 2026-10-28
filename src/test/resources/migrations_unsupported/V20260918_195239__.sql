DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_roles CASCADE;
DROP TABLE IF EXISTS permissions CASCADE;
DROP TABLE IF EXISTS role_permissions CASCADE;
DROP TABLE IF EXISTS user_sessions CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    budget NUMERIC(15, 2) DEFAULT 0.00,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    department_id INTEGER REFERENCES departments(department_id) ON DELETE RESTRICT,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL UNIQUE,
    project_description TEXT,
    department_id INTEGER REFERENCES departments(department_id) ON DELETE RESTRICT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planning',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE RESTRICT,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
    role_title VARCHAR(100),
    assigned_date DATE DEFAULT CURRENT_DATE,
    hours_allocated NUMERIC(10, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, employee_id)
);

CREATE TABLE permissions (
    permission_id SERIAL PRIMARY KEY,
    permission_code VARCHAR(100) NOT NULL UNIQUE,
    permission_name VARCHAR(255) NOT NULL,
    permission_description TEXT,
    resource_type VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_permissions (
    role_permission_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    permission_id INTEGER NOT NULL REFERENCES permissions(permission_id) ON DELETE RESTRICT,
    granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    granted_by VARCHAR(100),
    UNIQUE(role_name, permission_id)
);

CREATE TABLE user_roles (
    user_role_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    role_name VARCHAR(100) NOT NULL,
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    assigned_by VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_sessions (
    session_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    session_token VARCHAR(500) NOT NULL UNIQUE,
    login_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_activity TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    logout_timestamp TIMESTAMP,
    ip_address VARCHAR(45),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    action_type VARCHAR(100) NOT NULL,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER,
    old_values TEXT,
    new_values TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    status VARCHAR(50) DEFAULT 'success'
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_role_permissions_role_name ON role_permissions(role_name);
CREATE INDEX idx_user_roles_username ON user_roles(username);
CREATE INDEX idx_user_sessions_username ON user_sessions(username);
CREATE INDEX idx_user_sessions_active ON user_sessions(is_active);
CREATE INDEX idx_audit_logs_username ON audit_logs(username);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(timestamp);

INSERT INTO permissions (permission_code, permission_name, permission_description, resource_type, action_type) VALUES
    ('DEPT_READ', 'Read Departments', 'Permission to read department information', 'departments', 'read'),
    ('DEPT_WRITE', 'Write Departments', 'Permission to create or update department information', 'departments', 'write'),
    ('DEPT_DELETE', 'Delete Departments', 'Permission to delete department information', 'departments', 'delete'),
    ('EMP_READ', 'Read Employees', 'Permission to read employee information', 'employees', 'read'),
    ('EMP_WRITE', 'Write Employees', 'Permission to create or update employee information', 'employees', 'write'),
    ('EMP_DELETE', 'Delete Employees', 'Permission to delete employee information', 'employees', 'delete'),
    ('PROJ_READ', 'Read Projects', 'Permission to read project information', 'projects', 'read'),
    ('PROJ_WRITE', 'Write Projects', 'Permission to create or update project information', 'projects', 'write'),
    ('PROJ_DELETE', 'Delete Projects', 'Permission to delete project information', 'projects', 'delete'),
    ('AUDIT_READ', 'Read Audit Logs', 'Permission to read audit logs', 'audit_logs', 'read');

INSERT INTO role_permissions (role_name, permission_id) 
SELECT 'admin_role', permission_id FROM permissions;

INSERT INTO role_permissions (role_name, permission_id)
SELECT 'manager_role', permission_id FROM permissions WHERE action_type IN ('read', 'write');

INSERT INTO role_permissions (role_name, permission_id)
SELECT 'viewer_role', permission_id FROM permissions WHERE action_type = 'read';

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO app_user, readonly_user, admin_user;
GRANT USAGE ON SCHEMA public TO app_user, readonly_user, admin_user;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_roles TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_sessions TO app_user;

GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON project_assignments TO readonly_user;
GRANT SELECT ON audit_logs TO readonly_user;

GRANT ALL ON departments TO admin_user;
GRANT ALL ON employees TO admin_user;
GRANT ALL ON projects TO admin_user;
GRANT ALL ON project_assignments TO admin_user;
GRANT ALL ON permissions TO admin_user;
GRANT ALL ON role_permissions TO admin_user;
GRANT ALL ON user_roles TO admin_user;
GRANT ALL ON user_sessions TO admin_user;
GRANT ALL ON audit_logs TO admin_user;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_user, admin_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_user, admin_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_user, admin_user;
GRANT USAGE, SELECT ON SEQUENCE project_assignments_assignment_id_seq TO app_user, admin_user;
GRANT USAGE, SELECT ON SEQUENCE permissions_permission_id_seq TO admin_user;
GRANT USAGE, SELECT ON SEQUENCE role_permissions_role_permission_id_seq TO admin_user;
GRANT USAGE, SELECT ON SEQUENCE user_roles_user_role_id_seq TO app_user, admin_user;
GRANT USAGE, SELECT ON SEQUENCE user_sessions_session_id_seq TO app_user, admin_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_audit_id_seq TO admin_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO readonly_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL ON TABLES TO admin_user;