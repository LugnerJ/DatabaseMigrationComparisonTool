DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

CREATE ROLE app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE app_read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOINHERIT;
CREATE ROLE app_write_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOINHERIT;

DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS user_permissions;
DROP TABLE IF EXISTS role_assignments;
DROP TABLE IF EXISTS budget_allocations;
DROP TABLE IF EXISTS time_entries;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    description TEXT
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
    hire_date DATE NOT NULL,
    salary_amount NUMERIC(12, 2),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(50) NOT NULL UNIQUE,
    department_id INTEGER NOT NULL REFERENCES departments(department_id) ON DELETE RESTRICT,
    budget_amount NUMERIC(15, 2) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    description TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE RESTRICT,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
    role_name VARCHAR(100),
    assignment_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    end_assignment_date TIMESTAMP WITH TIME ZONE,
    allocation_percentage NUMERIC(5, 2),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, employee_id)
);

CREATE TABLE time_entries (
    entry_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE RESTRICT,
    entry_date DATE NOT NULL,
    hours_worked NUMERIC(5, 2) NOT NULL,
    description VARCHAR(500),
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE budget_allocations (
    allocation_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id) ON DELETE RESTRICT,
    allocation_category VARCHAR(100) NOT NULL,
    allocated_amount NUMERIC(15, 2) NOT NULL,
    spent_amount NUMERIC(15, 2) NOT NULL DEFAULT 0,
    allocation_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
    role_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id) ON DELETE RESTRICT,
    role_name VARCHAR(100) NOT NULL,
    role_level INTEGER,
    assigned_date TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    permission_name VARCHAR(150) NOT NULL,
    can_read BOOLEAN NOT NULL DEFAULT FALSE,
    can_write BOOLEAN NOT NULL DEFAULT FALSE,
    can_delete BOOLEAN NOT NULL DEFAULT FALSE,
    can_execute BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(role_name, permission_name)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(50) NOT NULL,
    record_id INTEGER,
    changed_by VARCHAR(255),
    change_timestamp TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    ip_address VARCHAR(45)
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON project_assignments(employee_id);
CREATE INDEX idx_time_entries_employee_id ON time_entries(employee_id);
CREATE INDEX idx_time_entries_project_id ON time_entries(project_id);
CREATE INDEX idx_time_entries_date ON time_entries(entry_date);
CREATE INDEX idx_budget_allocations_project_id ON budget_allocations(project_id);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_user_permissions_role ON user_permissions(role_name);
CREATE INDEX idx_audit_logs_table ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(change_timestamp);

GRANT CONNECT ON DATABASE complex_migration_db TO app_admin_user;
GRANT CONNECT ON DATABASE complex_migration_db TO app_read_only_user;
GRANT CONNECT ON DATABASE complex_migration_db TO app_write_user;

GRANT USAGE ON SCHEMA public TO app_admin_user;
GRANT USAGE ON SCHEMA public TO app_read_only_user;
GRANT USAGE ON SCHEMA public TO app_write_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin_user;

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only_user;

GRANT SELECT, INSERT, UPDATE ON departments TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON time_entries TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON budget_allocations TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_write_user;
GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_write_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_write_user;

ALTER TABLE departments OWNER TO app_admin_user;
ALTER TABLE employees OWNER TO app_admin_user;
ALTER TABLE projects OWNER TO app_admin_user;
ALTER TABLE project_assignments OWNER TO app_admin_user;
ALTER TABLE time_entries OWNER TO app_admin_user;
ALTER TABLE budget_allocations OWNER TO app_admin_user;
ALTER TABLE role_assignments OWNER TO app_admin_user;
ALTER TABLE user_permissions OWNER TO app_admin_user;
ALTER TABLE audit_logs OWNER TO app_admin_user;

INSERT INTO user_permissions (role_name, permission_name, can_read, can_write, can_delete, can_execute) 
VALUES 
    ('app_admin_user', 'departments_full_access', TRUE, TRUE, TRUE, TRUE),
    ('app_admin_user', 'employees_full_access', TRUE, TRUE, TRUE, TRUE),
    ('app_admin_user', 'projects_full_access', TRUE, TRUE, TRUE, TRUE),
    ('app_admin_user', 'audit_logs_read', TRUE, FALSE, FALSE, FALSE),
    ('app_write_user', 'departments_read_write', TRUE, TRUE, FALSE, FALSE),
    ('app_write_user', 'employees_read_write', TRUE, TRUE, FALSE, FALSE),
    ('app_write_user', 'projects_read_write', TRUE, TRUE, FALSE, FALSE),
    ('app_write_user', 'time_entries_read_write', TRUE, TRUE, FALSE, FALSE),
    ('app_read_only_user', 'departments_read', TRUE, FALSE, FALSE, FALSE),
    ('app_read_only_user', 'employees_read', TRUE, FALSE, FALSE, FALSE),
    ('app_read_only_user', 'projects_read', TRUE, FALSE, FALSE, FALSE);