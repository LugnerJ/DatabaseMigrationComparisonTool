DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_tasks CASCADE;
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
    budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
    head_count INTEGER DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(255) NOT NULL,
    employee_email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES employees(employee_id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    phone_number VARCHAR(20),
    address TEXT,
    city VARCHAR(100),
    state VARCHAR(50),
    postal_code VARCHAR(20),
    country VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL UNIQUE,
    project_description TEXT,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) NOT NULL,
    project_status VARCHAR(50) DEFAULT 'PLANNING' CHECK (project_status IN ('PLANNING', 'ACTIVE', 'PAUSED', 'COMPLETED', 'CANCELLED')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    lead_employee_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER DEFAULT 0 CHECK (priority_level >= 0 AND priority_level <= 5),
    resource_allocation NUMERIC(5, 2) DEFAULT 100.00
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_status VARCHAR(50) DEFAULT 'TODO' CHECK (task_status IN ('TODO', 'IN_PROGRESS', 'REVIEW', 'COMPLETED', 'BLOCKED')),
    due_date DATE NOT NULL,
    estimated_hours NUMERIC(8, 2),
    actual_hours NUMERIC(8, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    priority_level INTEGER DEFAULT 0 CHECK (priority_level >= 0 AND priority_level <= 5),
    completion_percentage INTEGER DEFAULT 0 CHECK (completion_percentage >= 0 AND completion_percentage <= 100)
);

CREATE TABLE role_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_name VARCHAR(100) NOT NULL,
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    revoked_date TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    assignment_reason TEXT
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    resource_type VARCHAR(100) NOT NULL,
    permission_level VARCHAR(50) NOT NULL CHECK (permission_level IN ('VIEW', 'EDIT', 'DELETE', 'ADMIN')),
    granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    granted_by INTEGER REFERENCES employees(employee_id),
    expires_at TIMESTAMP,
    is_revoked BOOLEAN DEFAULT FALSE,
    revocation_reason TEXT
);

CREATE TABLE audit_logs (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    action_type VARCHAR(50) NOT NULL CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE', 'GRANT', 'REVOKE')),
    performed_by VARCHAR(255),
    affected_record_id INTEGER,
    action_details TEXT,
    action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(50),
    session_id VARCHAR(100),
    change_log JSON
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_employees_hire_date ON employees(hire_date);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_start_date ON projects(start_date);
CREATE INDEX idx_projects_status ON projects(project_status);
CREATE INDEX idx_project_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_project_tasks_assigned_to ON project_tasks(assigned_to);
CREATE INDEX idx_project_tasks_due_date ON project_tasks(due_date);
CREATE INDEX idx_project_tasks_status ON project_tasks(task_status);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_user_permissions_employee_id ON user_permissions(employee_id);
CREATE INDEX idx_user_permissions_expires_at ON user_permissions(expires_at);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_action_timestamp ON audit_logs(action_timestamp);
CREATE INDEX idx_audit_logs_performed_by ON audit_logs(performed_by);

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

GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT SELECT ON project_tasks TO readonly_user;
GRANT ALL PRIVILEGES ON project_tasks TO admin_user;

GRANT SELECT, INSERT, UPDATE ON role_assignments TO app_user;
GRANT SELECT ON role_assignments TO readonly_user;
GRANT ALL PRIVILEGES ON role_assignments TO admin_user;

GRANT SELECT, INSERT, UPDATE ON user_permissions TO app_user;
GRANT SELECT ON user_permissions TO readonly_user;
GRANT ALL PRIVILEGES ON user_permissions TO admin_user;

GRANT SELECT ON audit_logs TO readonly_user;
GRANT ALL PRIVILEGES ON audit_logs TO admin_user;

GRANT USAGE ON SEQUENCE departments_department_id_seq TO app_user;
GRANT USAGE ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT USAGE ON SEQUENCE projects_project_id_seq TO app_user;
GRANT USAGE ON SEQUENCE project_tasks_task_id_seq TO app_user;
GRANT USAGE ON SEQUENCE role_assignments_assignment_id_seq TO app_user;
GRANT USAGE ON SEQUENCE user_permissions_permission_id_seq TO app_user;
GRANT USAGE ON SEQUENCE audit_logs_audit_id_seq TO app_user;

GRANT USAGE ON SEQUENCE departments_department_id_seq TO admin_user;
GRANT USAGE ON SEQUENCE employees_employee_id_seq TO admin_user;
GRANT USAGE ON SEQUENCE projects_project_id_seq TO admin_user;
GRANT USAGE ON SEQUENCE project_tasks_task_id_seq TO admin_user;
GRANT USAGE ON SEQUENCE role_assignments_assignment_id_seq TO admin_user;
GRANT USAGE ON SEQUENCE user_permissions_permission_id_seq TO admin_user;
GRANT USAGE ON SEQUENCE audit_logs_audit_id_seq TO admin_user;

ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO readonly_user;

COMMENT ON TABLE departments IS 'Stores information about organizational departments including budget allocation and active status tracking';
COMMENT ON TABLE employees IS 'Maintains employee records with comprehensive personal information, employment details, and hierarchical manager relationships';
COMMENT ON TABLE projects IS 'Tracks all projects with their scope, timeline, budget constraints, and current operational status';
COMMENT ON TABLE project_tasks IS 'Records individual tasks within projects with assignment tracking, progress monitoring, and deadline management';
COMMENT ON TABLE role_assignments IS 'Maintains role-based access control assignments for employees with temporal validity tracking';
COMMENT ON TABLE user_permissions IS 'Manages granular permission levels for different resources with expiration and revocation capabilities';
COMMENT ON TABLE audit_logs IS 'Maintains comprehensive audit trail of all data modifications and administrative actions for compliance and security';