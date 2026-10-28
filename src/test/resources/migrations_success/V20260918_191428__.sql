DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_readonly WITH NOLOGIN;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' IN ROLE app_readonly;
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    description TEXT,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    manager_email VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    salary NUMERIC(12, 2),
    hire_date DATE NOT NULL,
    job_title VARCHAR(150),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    status VARCHAR(50) DEFAULT 'planning',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_on_project VARCHAR(100) NOT NULL,
    allocation_percentage NUMERIC(5, 2) DEFAULT 100.00,
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    unassigned_date TIMESTAMP,
    UNIQUE(project_id, employee_id)
);

CREATE TABLE role_assignments (
    role_assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_name VARCHAR(100) NOT NULL,
    role_description TEXT,
    granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    revoked_date TIMESTAMP,
    granted_by VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    permission_code VARCHAR(100) NOT NULL,
    permission_description TEXT,
    resource_type VARCHAR(100),
    action_type VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(role_name, permission_code)
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER,
    action_type VARCHAR(50) NOT NULL,
    user_email VARCHAR(255),
    old_values TEXT,
    new_values TEXT,
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    session_id VARCHAR(255)
);

GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_assignments TO app_readonly;
GRANT SELECT ON role_assignments TO app_readonly;
GRANT SELECT ON user_permissions TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;

GRANT ALL PRIVILEGES ON departments TO app_admin;
GRANT ALL PRIVILEGES ON employees TO app_admin;
GRANT ALL PRIVILEGES ON projects TO app_admin;
GRANT ALL PRIVILEGES ON project_assignments TO app_admin;
GRANT ALL PRIVILEGES ON role_assignments TO app_admin;
GRANT ALL PRIVILEGES ON user_permissions TO app_admin;
GRANT ALL PRIVILEGES ON audit_logs TO app_admin;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_user, app_admin;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_user, app_admin;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_user, app_admin;
GRANT USAGE, SELECT ON SEQUENCE project_assignments_assignment_id_seq TO app_user, app_admin;
GRANT USAGE, SELECT ON SEQUENCE role_assignments_role_assignment_id_seq TO app_user, app_admin;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO app_user, app_admin;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_audit_id_seq TO app_admin;

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_role_assignments_active ON role_assignments(is_active);
CREATE INDEX idx_user_permissions_role_name ON user_permissions(role_name);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_audit_logs_user_email ON audit_logs(user_email);

INSERT INTO user_permissions (role_name, permission_code, permission_description, resource_type, action_type) VALUES
('app_readonly', 'VIEW_DEPARTMENTS', 'Can view all departments', 'departments', 'read'),
('app_readonly', 'VIEW_EMPLOYEES', 'Can view all employees', 'employees', 'read'),
('app_readonly', 'VIEW_PROJECTS', 'Can view all projects', 'projects', 'read'),
('app_user', 'EDIT_DEPARTMENTS', 'Can edit department information', 'departments', 'write'),
('app_user', 'EDIT_EMPLOYEES', 'Can edit employee information', 'employees', 'write'),
('app_user', 'MANAGE_ASSIGNMENTS', 'Can manage project assignments', 'project_assignments', 'write'),
('app_admin', 'DELETE_RECORDS', 'Can delete any record', 'all', 'delete'),
('app_admin', 'MANAGE_PERMISSIONS', 'Can manage user permissions', 'permissions', 'write');

ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE projects OWNER TO app_admin;
ALTER TABLE project_assignments OWNER TO app_admin;
ALTER TABLE role_assignments OWNER TO app_admin;
ALTER TABLE user_permissions OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;