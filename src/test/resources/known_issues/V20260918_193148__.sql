DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_assignments CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL UNIQUE,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) DEFAULT 'PLANNING'
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role VARCHAR(100) NOT NULL,
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated NUMERIC(8, 2),
    UNIQUE(project_id, employee_id)
);

CREATE TABLE role_assignments (
    role_assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_name VARCHAR(100) NOT NULL,
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    expiration_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    resource_name VARCHAR(255) NOT NULL,
    permission_type VARCHAR(50) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    granted_by VARCHAR(100),
    UNIQUE(role_name, resource_name, permission_type)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    record_id INTEGER NOT NULL,
    action VARCHAR(50) NOT NULL,
    old_values TEXT,
    new_values TEXT,
    changed_by VARCHAR(100),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address INET,
    user_agent TEXT
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_user_permissions_role_name ON user_permissions(role_name);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_changed_at ON audit_logs(changed_at);
CREATE INDEX idx_audit_logs_changed_by ON audit_logs(changed_by);

INSERT INTO departments (department_name, department_description) VALUES
    ('Human Resources', 'Department responsible for employee management and recruitment'),
    ('Information Technology', 'Department responsible for IT infrastructure and development'),
    ('Finance', 'Department responsible for financial management and accounting'),
    ('Operations', 'Department responsible for operational efficiency and processes'),
    ('Sales', 'Department responsible for sales and customer relationships');

INSERT INTO user_permissions (role_name, resource_name, permission_type, granted_by) VALUES
    ('admin', 'employees', 'SELECT', 'system'),
    ('admin', 'employees', 'INSERT', 'system'),
    ('admin', 'employees', 'UPDATE', 'system'),
    ('admin', 'employees', 'DELETE', 'system'),
    ('admin', 'projects', 'SELECT', 'system'),
    ('admin', 'projects', 'INSERT', 'system'),
    ('admin', 'projects', 'UPDATE', 'system'),
    ('admin', 'projects', 'DELETE', 'system'),
    ('admin', 'departments', 'SELECT', 'system'),
    ('admin', 'departments', 'INSERT', 'system'),
    ('admin', 'departments', 'UPDATE', 'system'),
    ('admin', 'departments', 'DELETE', 'system'),
    ('admin', 'audit_logs', 'SELECT', 'system'),
    ('manager', 'employees', 'SELECT', 'system'),
    ('manager', 'employees', 'UPDATE', 'system'),
    ('manager', 'projects', 'SELECT', 'system'),
    ('manager', 'projects', 'UPDATE', 'system'),
    ('manager', 'project_assignments', 'SELECT', 'system'),
    ('manager', 'project_assignments', 'INSERT', 'system'),
    ('manager', 'project_assignments', 'UPDATE', 'system'),
    ('employee', 'employees', 'SELECT', 'system'),
    ('employee', 'projects', 'SELECT', 'system'),
    ('employee', 'project_assignments', 'SELECT', 'system');

GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT CONNECT ON DATABASE postgres TO readonly_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;

GRANT CONNECT ON DATABASE postgres TO admin_user;
GRANT USAGE ON SCHEMA public TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;

REVOKE DELETE ON employees FROM app_user;
REVOKE DELETE ON projects FROM app_user;
REVOKE DELETE ON departments FROM app_user;
REVOKE DELETE ON role_assignments FROM app_user;

ALTER TABLE employees OWNER TO admin_user;
ALTER TABLE projects OWNER TO admin_user;
ALTER TABLE departments OWNER TO admin_user;
ALTER TABLE project_assignments OWNER TO admin_user;
ALTER TABLE role_assignments OWNER TO admin_user;
ALTER TABLE user_permissions OWNER TO admin_user;
ALTER TABLE audit_logs OWNER TO admin_user;