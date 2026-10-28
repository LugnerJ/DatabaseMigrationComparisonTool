DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_access CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_readonly;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOCREATEDB NOCREATEROLE;
CREATE ROLE app_readonly WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOCREATEDB NOCREATEROLE;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(255) NOT NULL,
    employee_email VARCHAR(255) NOT NULL UNIQUE,
    employee_phone VARCHAR(20),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    position VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL UNIQUE,
    project_description TEXT,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    status VARCHAR(50) CHECK (status IN ('planning', 'active', 'completed', 'archived')) DEFAULT 'planning',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    lead_employee_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    permission_name VARCHAR(255) NOT NULL UNIQUE,
    permission_description TEXT,
    permission_level INTEGER NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE resource_access (
    access_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE CASCADE,
    project_id INTEGER REFERENCES projects(project_id) ON DELETE CASCADE,
    permission_id INTEGER NOT NULL REFERENCES user_permissions(permission_id),
    access_granted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_revoked_at TIMESTAMP WITH TIME ZONE,
    granted_by VARCHAR(255),
    access_reason TEXT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE audit_logs (
    log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(255) NOT NULL,
    operation_type VARCHAR(50) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
    record_id INTEGER NOT NULL,
    old_values TEXT,
    new_values TEXT,
    changed_by VARCHAR(255),
    changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    session_id VARCHAR(255)
);

CREATE INDEX idx_employees_department ON employees(department_id);
CREATE INDEX idx_employees_manager ON employees(manager_id);
CREATE INDEX idx_employees_email ON employees(employee_email);
CREATE INDEX idx_projects_department ON projects(department_id);
CREATE INDEX idx_projects_lead ON projects(lead_employee_id);
CREATE INDEX idx_resource_access_employee ON resource_access(employee_id);
CREATE INDEX idx_resource_access_project ON resource_access(project_id);
CREATE INDEX idx_resource_access_permission ON resource_access(permission_id);
CREATE INDEX idx_resource_access_active ON resource_access(is_active) WHERE is_active = TRUE;
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(changed_at);
CREATE INDEX idx_audit_logs_operation ON audit_logs(operation_type);

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;

GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT SELECT, INSERT, UPDATE ON resource_access TO app_user;
GRANT SELECT, INSERT ON audit_logs TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;

GRANT SELECT ON departments TO app_readonly;
GRANT SELECT ON employees TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON user_permissions TO app_readonly;
GRANT SELECT ON resource_access TO app_readonly;
GRANT SELECT ON audit_logs TO app_readonly;

INSERT INTO departments (department_name, department_code, budget_allocation) VALUES
    ('Human Resources', 'HR', 500000.00),
    ('Information Technology', 'IT', 1200000.00),
    ('Finance', 'FIN', 800000.00),
    ('Marketing', 'MKT', 600000.00),
    ('Operations', 'OPS', 950000.00);

INSERT INTO user_permissions (permission_name, permission_description, permission_level) VALUES
    ('view_employee_data', 'Permission to view employee information', 1),
    ('edit_employee_data', 'Permission to edit employee information', 2),
    ('view_project_data', 'Permission to view project information', 1),
    ('edit_project_data', 'Permission to edit project information', 2),
    ('manage_permissions', 'Permission to manage user permissions', 3),
    ('view_audit_logs', 'Permission to view audit logs', 2),
    ('delete_records', 'Permission to delete records', 3),
    ('view_financial_data', 'Permission to view financial information', 2);

INSERT INTO employees (employee_name, employee_email, employee_phone, department_id, hire_date, salary, position) VALUES
    ('John Doe', 'john.doe@company.com', '555-0101', 2, '2020-01-15', 85000.00, 'Senior Developer'),
    ('Jane Smith', 'jane.smith@company.com', '555-0102', 1, '2019-03-20', 72000.00, 'HR Manager'),
    ('Michael Johnson', 'michael.johnson@company.com', '555-0103', 3, '2021-06-10', 95000.00, 'Finance Director'),
    ('Sarah Williams', 'sarah.williams@company.com', '555-0104', 4, '2020-09-05', 68000.00, 'Marketing Specialist');

INSERT INTO projects (project_name, project_description, department_id, start_date, budget, status, lead_employee_id) VALUES
    ('Cloud Migration Initiative', 'Migrate legacy systems to cloud infrastructure', 2, '2024-01-01', 500000.00, 'active', 1),
    ('Financial System Upgrade', 'Implement new financial management system', 3, '2024-02-01', 300000.00, 'planning', 3),
    ('Marketing Campaign 2024', 'Annual marketing campaign and brand awareness', 4, '2024-01-15', 150000.00, 'active', 4);

INSERT INTO resource_access (employee_id, project_id, permission_id, granted_by, access_reason) VALUES
    (1, 1, 3, 'System Admin', 'Project lead assigned'),
    (1, 1, 4, 'System Admin', 'Project lead assigned'),
    (2, NULL, 1, 'System Admin', 'Employee data viewer role'),
    (3, 2, 3, 'System Admin', 'Project involvement'),
    (4, 3, 3, 'System Admin', 'Project lead assigned');