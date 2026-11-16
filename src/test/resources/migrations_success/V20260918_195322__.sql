DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS resource_access;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_code VARCHAR(10) NOT NULL UNIQUE,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(255) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    is_manager BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    project_status VARCHAR(50) CHECK (project_status IN ('PLANNING', 'ACTIVE', 'COMPLETED', 'SUSPENDED')),
    manager_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resource_access (
    resource_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    access_level VARCHAR(50) CHECK (access_level IN ('READ', 'WRITE', 'EXECUTE', 'ADMIN')),
    granted_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    granted_by INTEGER REFERENCES employees(employee_id),
    access_reason TEXT,
    expiration_date TIMESTAMP
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    permission_type VARCHAR(100) NOT NULL,
    resource_type VARCHAR(100) NOT NULL,
    can_create BOOLEAN DEFAULT FALSE,
    can_read BOOLEAN DEFAULT TRUE,
    can_update BOOLEAN DEFAULT FALSE,
    can_delete BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
    affected_record_id INTEGER,
    changed_by INTEGER REFERENCES employees(employee_id),
    old_values JSON,
    new_values JSON,
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_session_id VARCHAR(255),
    operation_status VARCHAR(50)
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_manager_id ON projects(manager_id);
CREATE INDEX idx_resource_access_employee ON resource_access(employee_id);
CREATE INDEX idx_resource_access_project ON resource_access(project_id);
CREATE INDEX idx_user_permissions_employee ON user_permissions(employee_id);
CREATE INDEX idx_audit_logs_changed_by ON audit_logs(changed_by);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO readonly_user;
GRANT CONNECT ON DATABASE postgres TO admin_user;

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT ON departments TO readonly_user;
GRANT ALL PRIVILEGES ON departments TO admin_user;

GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT ON employees TO readonly_user;
GRANT ALL PRIVILEGES ON employees TO admin_user;

GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT ON projects TO readonly_user;
GRANT ALL PRIVILEGES ON projects TO admin_user;

GRANT SELECT, INSERT, UPDATE ON resource_access TO app_user;
GRANT SELECT ON resource_access TO readonly_user;
GRANT ALL PRIVILEGES ON resource_access TO admin_user;

GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT SELECT ON user_permissions TO readonly_user;
GRANT ALL PRIVILEGES ON user_permissions TO admin_user;

GRANT SELECT, INSERT ON audit_logs TO app_user;
GRANT SELECT ON audit_logs TO readonly_user;
GRANT ALL PRIVILEGES ON audit_logs TO admin_user;

GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO readonly_user;
GRANT USAGE, SELECT ON SEQUENCE departments_department_id_seq TO admin_user;

GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO readonly_user;
GRANT USAGE, SELECT ON SEQUENCE employees_employee_id_seq TO admin_user;

GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO readonly_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO admin_user;

GRANT USAGE, SELECT ON SEQUENCE resource_access_resource_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE resource_access_resource_id_seq TO readonly_user;
GRANT USAGE, SELECT ON SEQUENCE resource_access_resource_id_seq TO admin_user;

GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO readonly_user;
GRANT USAGE, SELECT ON SEQUENCE user_permissions_permission_id_seq TO admin_user;

GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO app_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO readonly_user;
GRANT USAGE, SELECT ON SEQUENCE audit_logs_log_id_seq TO admin_user;