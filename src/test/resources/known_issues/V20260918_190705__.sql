DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    budget NUMERIC(15, 2) NOT NULL CHECK (budget >= 0),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL CHECK (salary > 0),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) NOT NULL CHECK (budget >= 0),
    status VARCHAR(50) NOT NULL DEFAULT 'pending' CHECK (status IN ('pending', 'active', 'completed', 'cancelled')),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT valid_project_dates CHECK (end_date IS NULL OR end_date >= start_date)
);

CREATE TABLE role_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_name VARCHAR(100) NOT NULL CHECK (role_name IN ('admin', 'manager', 'developer', 'analyst', 'viewer')),
    assigned_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    assigned_by VARCHAR(100),
    CONSTRAINT unique_employee_role UNIQUE (employee_id, role_name)
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL CHECK (role_name IN ('admin', 'manager', 'developer', 'analyst', 'viewer')),
    table_name VARCHAR(100) NOT NULL,
    permission_type VARCHAR(50) NOT NULL CHECK (permission_type IN ('SELECT', 'INSERT', 'UPDATE', 'DELETE')),
    granted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT unique_role_table_permission UNIQUE (role_name, table_name, permission_type)
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(10) NOT NULL CHECK (operation IN ('INSERT', 'UPDATE', 'DELETE')),
    record_id INTEGER NOT NULL,
    old_values TEXT,
    new_values TEXT,
    changed_by VARCHAR(255),
    changed_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ip_address INET,
    status VARCHAR(20) NOT NULL DEFAULT 'success' CHECK (status IN ('success', 'failed', 'pending'))
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_role_assignments_employee ON role_assignments(employee_id);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(changed_at);
CREATE INDEX idx_user_permissions_role ON user_permissions(role_name);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO admin_user;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT SELECT, INSERT, UPDATE ON audit_logs TO app_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON departments TO readonly_user;
GRANT SELECT ON employees TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON role_assignments TO readonly_user;
GRANT SELECT ON user_permissions TO readonly_user;
GRANT SELECT ON audit_logs TO readonly_user;

GRANT USAGE ON SCHEMA public TO readonly_user;

GRANT ALL PRIVILEGES ON departments TO admin_user;
GRANT ALL PRIVILEGES ON employees TO admin_user;
GRANT ALL PRIVILEGES ON projects TO admin_user;
GRANT ALL PRIVILEGES ON role_assignments TO admin_user;
GRANT ALL PRIVILEGES ON user_permissions TO admin_user;
GRANT ALL PRIVILEGES ON audit_logs TO admin_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;

INSERT INTO departments (department_name, budget) VALUES ('Human Resources', 250000.00), ('Information Technology', 500000.00), ('Finance', 300000.00), ('Operations', 400000.00);

INSERT INTO employees (first_name, last_name, email, phone_number, hire_date, salary, department_id) VALUES ('John', 'Smith', 'john.smith@company.com', '+1-555-0101', '2022-01-15', 75000.00, 2), ('Jane', 'Doe', 'jane.doe@company.com', '+1-555-0102', '2021-06-20', 85000.00, 1), ('Michael', 'Johnson', 'michael.johnson@company.com', '+1-555-0103', '2023-03-10', 95000.00, 3), ('Sarah', 'Williams', 'sarah.williams@company.com', '+1-555-0104', '2022-09-05', 70000.00, 4);

INSERT INTO user_permissions (role_name, table_name, permission_type) VALUES ('admin', 'employees', 'SELECT'), ('admin', 'employees', 'INSERT'), ('admin', 'employees', 'UPDATE'), ('admin', 'employees', 'DELETE'), ('admin', 'departments', 'SELECT'), ('admin', 'departments', 'INSERT'), ('admin', 'departments', 'UPDATE'), ('admin', 'departments', 'DELETE'), ('admin', 'projects', 'SELECT'), ('admin', 'projects', 'INSERT'), ('admin', 'projects', 'UPDATE'), ('admin', 'projects', 'DELETE'), ('manager', 'employees', 'SELECT'), ('manager', 'employees', 'UPDATE'), ('manager', 'projects', 'SELECT'), ('manager', 'projects', 'INSERT'), ('manager', 'projects', 'UPDATE'), ('developer', 'projects', 'SELECT'), ('developer', 'employees', 'SELECT'), ('analyst', 'employees', 'SELECT'), ('analyst', 'projects', 'SELECT'), ('viewer', 'employees', 'SELECT'), ('viewer', 'departments', 'SELECT'), ('viewer', 'projects', 'SELECT');

INSERT INTO role_assignments (employee_id, role_name, assigned_by) VALUES (1, 'developer', 'system'), (2, 'manager', 'system'), (3, 'analyst', 'system'), (4, 'admin', 'system');