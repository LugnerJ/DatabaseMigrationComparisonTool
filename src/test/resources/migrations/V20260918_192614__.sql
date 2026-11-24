DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS resource_access_control CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS tasks CASCADE;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    budget_allocation NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    manager_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    position_title VARCHAR(150) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL UNIQUE,
    project_description TEXT,
    project_status VARCHAR(50) NOT NULL DEFAULT 'PLANNING',
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    lead_employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    budget NUMERIC(15, 2) NOT NULL,
    start_date DATE NOT NULL,
    estimated_end_date DATE NOT NULL,
    actual_end_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to_employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    task_status VARCHAR(50) NOT NULL DEFAULT 'TODO',
    priority_level VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    due_date DATE NOT NULL,
    completion_date DATE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    permission_name VARCHAR(100) NOT NULL UNIQUE,
    permission_description TEXT,
    permission_category VARCHAR(50) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE resource_access_control (
    access_control_id SERIAL PRIMARY KEY,
    user_name VARCHAR(63) NOT NULL,
    resource_type VARCHAR(100) NOT NULL,
    resource_id INTEGER,
    permission_id INTEGER NOT NULL REFERENCES user_permissions(permission_id),
    grant_type VARCHAR(20) NOT NULL,
    granted_by VARCHAR(63),
    granted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    revoked_at TIMESTAMP WITH TIME ZONE,
    is_valid BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE audit_logs (
    audit_log_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    user_name VARCHAR(63) NOT NULL,
    record_id INTEGER,
    old_values JSON,
    new_values JSON,
    operation_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address VARCHAR(45),
    session_id VARCHAR(255),
    is_sensitive BOOLEAN DEFAULT FALSE
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_lead_employee_id ON projects(lead_employee_id);
CREATE INDEX idx_tasks_project_id ON tasks(project_id);
CREATE INDEX idx_tasks_assigned_employee_id ON tasks(assigned_to_employee_id);
CREATE INDEX idx_resource_access_control_user ON resource_access_control(user_name);
CREATE INDEX idx_resource_access_control_permission ON resource_access_control(permission_id);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_user_name ON audit_logs(user_name);
CREATE INDEX idx_audit_logs_timestamp ON audit_logs(operation_timestamp);

GRANT CONNECT ON DATABASE postgres TO app_admin;
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO app_readonly;

GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE resource_access_control TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE tasks TO app_user;
GRANT SELECT ON TABLE user_permissions TO app_user;
GRANT SELECT, INSERT ON TABLE resource_access_control TO app_user;
GRANT SELECT, INSERT ON TABLE audit_logs TO app_user;

GRANT SELECT ON TABLE departments TO app_readonly;
GRANT SELECT ON TABLE employees TO app_readonly;
GRANT SELECT ON TABLE projects TO app_readonly;
GRANT SELECT ON TABLE tasks TO app_readonly;
GRANT SELECT ON TABLE user_permissions TO app_readonly;
GRANT SELECT ON TABLE resource_access_control TO app_readonly;
GRANT SELECT ON TABLE audit_logs TO app_readonly;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

INSERT INTO user_permissions (permission_name, permission_description, permission_category, is_active) VALUES
('VIEW_DEPARTMENT', 'Permission to view department information and records', 'READ', TRUE),
('EDIT_DEPARTMENT', 'Permission to edit department information and configuration', 'WRITE', TRUE),
('DELETE_DEPARTMENT', 'Permission to delete department records from the system', 'DELETE', TRUE),
('VIEW_EMPLOYEES', 'Permission to view employee information and records', 'READ', TRUE),
('EDIT_EMPLOYEES', 'Permission to edit employee information and records', 'WRITE', TRUE),
('DELETE_EMPLOYEES', 'Permission to delete employee records from the system', 'DELETE', TRUE),
('VIEW_PROJECTS', 'Permission to view project information and status', 'READ', TRUE),
('EDIT_PROJECTS', 'Permission to edit project information and configuration', 'WRITE', TRUE),
('DELETE_PROJECTS', 'Permission to delete project records from the system', 'DELETE', TRUE),
('VIEW_TASKS', 'Permission to view task information and assignments', 'READ', TRUE),
('EDIT_TASKS', 'Permission to edit task information and assignments', 'WRITE', TRUE),
('DELETE_TASKS', 'Permission to delete task records from the system', 'DELETE', TRUE),
('MANAGE_PERMISSIONS', 'Permission to manage user permissions and access control', 'ADMIN', TRUE),
('VIEW_AUDIT_LOGS', 'Permission to view system audit logs and history', 'READ', TRUE);

ALTER TABLE departments ADD CONSTRAINT fk_departments_manager FOREIGN KEY (manager_id) REFERENCES employees(employee_id);

ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE departments OWNER TO app_admin;
ALTER TABLE projects OWNER TO app_admin;
ALTER TABLE tasks OWNER TO app_admin;
ALTER TABLE user_permissions OWNER TO app_admin;
ALTER TABLE resource_access_control OWNER TO app_admin;
ALTER TABLE audit_logs OWNER TO app_admin;