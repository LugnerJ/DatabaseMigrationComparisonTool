DROP TABLE IF EXISTS audit_logs CASCADE;
DROP TABLE IF EXISTS user_permissions CASCADE;
DROP TABLE IF EXISTS role_assignments CASCADE;
DROP TABLE IF EXISTS departments CASCADE;
DROP TABLE IF EXISTS employees CASCADE;
DROP TABLE IF EXISTS projects CASCADE;
DROP TABLE IF EXISTS project_tasks CASCADE;
DROP TABLE IF EXISTS task_assignments CASCADE;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_viewer;
DROP ROLE IF EXISTS app_developer;

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' CREATEDB CREATEROLE;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1' NOINHERIT;
CREATE ROLE app_viewer WITH NOINHERIT;
CREATE ROLE app_developer WITH NOINHERIT;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    description TEXT,
    budget_allocation NUMERIC(12, 2) DEFAULT 0.00,
    manager_id INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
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
    hire_date DATE NOT NULL,
    salary NUMERIC(10, 2) NOT NULL,
    employment_status VARCHAR(50) DEFAULT 'ACTIVE',
    manager_id INTEGER REFERENCES employees(employee_id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    department_id INTEGER NOT NULL REFERENCES departments(department_id),
    project_lead_id INTEGER NOT NULL REFERENCES employees(employee_id),
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(12, 2),
    status VARCHAR(50) DEFAULT 'PLANNING',
    priority_level VARCHAR(50) DEFAULT 'MEDIUM',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    task_status VARCHAR(50) DEFAULT 'TODO',
    priority_level VARCHAR(50) DEFAULT 'MEDIUM',
    estimated_hours NUMERIC(8, 2),
    actual_hours NUMERIC(8, 2),
    due_date DATE,
    completion_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    expected_completion_date DATE,
    assignment_status VARCHAR(50) DEFAULT 'ASSIGNED',
    workload_percentage NUMERIC(5, 2) DEFAULT 100.00,
    notes TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE role_assignments (
    role_assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES employees(employee_id),
    role_name VARCHAR(100) NOT NULL,
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    expiration_date TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE,
    assigned_by_employee_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_permissions (
    permission_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    resource_name VARCHAR(255) NOT NULL,
    action_type VARCHAR(50) NOT NULL,
    permission_level VARCHAR(50) NOT NULL,
    is_granted BOOLEAN DEFAULT TRUE,
    granted_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    expiration_date TIMESTAMP WITH TIME ZONE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(role_name, resource_name, action_type)
);

CREATE TABLE audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(255) NOT NULL,
    operation_type VARCHAR(50) NOT NULL,
    record_id INTEGER,
    old_values JSONB,
    new_values JSONB,
    changed_by_employee_id INTEGER REFERENCES employees(employee_id),
    changed_by_username VARCHAR(255),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    ip_address INET,
    session_id VARCHAR(500)
);

CREATE INDEX idx_employees_department_id ON employees(department_id);
CREATE INDEX idx_employees_email ON employees(email_address);
CREATE INDEX idx_employees_manager_id ON employees(manager_id);
CREATE INDEX idx_projects_department_id ON projects(department_id);
CREATE INDEX idx_projects_project_lead_id ON projects(project_lead_id);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_project_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_project_tasks_status ON project_tasks(task_status);
CREATE INDEX idx_task_assignments_task_id ON task_assignments(task_id);
CREATE INDEX idx_task_assignments_employee_id ON task_assignments(employee_id);
CREATE INDEX idx_task_assignments_status ON task_assignments(assignment_status);
CREATE INDEX idx_role_assignments_employee_id ON role_assignments(employee_id);
CREATE INDEX idx_user_permissions_role_name ON user_permissions(role_name);
CREATE INDEX idx_audit_logs_table_name ON audit_logs(table_name);
CREATE INDEX idx_audit_logs_change_timestamp ON audit_logs(change_timestamp);
CREATE INDEX idx_audit_logs_changed_by_employee_id ON audit_logs(changed_by_employee_id);

GRANT USAGE ON SCHEMA public TO app_admin, app_user, app_developer, app_viewer;

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE employees TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_assignments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE role_assignments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_permissions TO app_admin;
GRANT ALL PRIVILEGES ON TABLE audit_logs TO app_admin;

GRANT ALL PRIVILEGES ON SEQUENCE departments_department_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE employees_employee_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE projects_project_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE project_tasks_task_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE task_assignments_assignment_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE role_assignments_role_assignment_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE user_permissions_permission_id_seq TO app_admin;
GRANT ALL PRIVILEGES ON SEQUENCE audit_logs_audit_id_seq TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE task_assignments TO app_user;
GRANT SELECT ON TABLE role_assignments TO app_user;
GRANT SELECT ON TABLE user_permissions TO app_user;
GRANT SELECT ON TABLE audit_logs TO app_user;

GRANT USAGE ON SEQUENCE departments_department_id_seq TO app_user;
GRANT USAGE ON SEQUENCE employees_employee_id_seq TO app_user;
GRANT USAGE ON SEQUENCE projects_project_id_seq TO app_user;
GRANT USAGE ON SEQUENCE project_tasks_task_id_seq TO app_user;
GRANT USAGE ON SEQUENCE task_assignments_assignment_id_seq TO app_user;
GRANT USAGE ON SEQUENCE role_assignments_role_assignment_id_seq TO app_user;
GRANT USAGE ON SEQUENCE user_permissions_permission_id_seq TO app_user;

GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO app_developer;
GRANT SELECT, INSERT, UPDATE ON TABLE task_assignments TO app_developer;
GRANT SELECT ON TABLE projects TO app_developer;
GRANT SELECT ON TABLE employees TO app_developer;
GRANT SELECT ON TABLE audit_logs TO app_developer;

GRANT USAGE ON SEQUENCE project_tasks_task_id_seq TO app_developer;
GRANT USAGE ON SEQUENCE task_assignments_assignment_id_seq TO app_developer;

GRANT SELECT ON TABLE departments TO app_viewer;
GRANT SELECT ON TABLE employees TO app_viewer;
GRANT SELECT ON TABLE projects TO app_viewer;
GRANT SELECT ON TABLE project_tasks TO app_viewer;
GRANT SELECT ON TABLE task_assignments TO app_viewer;
GRANT SELECT ON TABLE role_assignments TO app_viewer;
GRANT SELECT ON TABLE user_permissions TO app_viewer;
GRANT SELECT ON TABLE audit_logs TO app_viewer;

GRANT app_viewer TO app_user;
GRANT app_developer TO app_user;

ALTER TABLE audit_logs OWNER TO app_admin;
ALTER TABLE user_permissions OWNER TO app_admin;
ALTER TABLE role_assignments OWNER TO app_admin;
ALTER TABLE task_assignments OWNER TO app_admin;
ALTER TABLE project_tasks OWNER TO app_admin;
ALTER TABLE projects OWNER TO app_admin;
ALTER TABLE employees OWNER TO app_admin;
ALTER TABLE departments OWNER TO app_admin;