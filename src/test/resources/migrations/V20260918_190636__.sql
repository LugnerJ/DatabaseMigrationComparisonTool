DROP TABLE IF EXISTS public.audit_logs CASCADE;
DROP TABLE IF EXISTS public.user_permissions CASCADE;
DROP TABLE IF EXISTS public.role_assignments CASCADE;
DROP TABLE IF EXISTS public.departments CASCADE;
DROP TABLE IF EXISTS public.employees CASCADE;
DROP TABLE IF EXISTS public.projects CASCADE;
DROP TABLE IF EXISTS public.project_assignments CASCADE;
DROP TABLE IF EXISTS public.activity_logs CASCADE;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS analyst_user;
DROP USER IF EXISTS viewer_user;
DROP USER IF EXISTS data_processor;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_processor WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE public.departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL UNIQUE,
    department_code VARCHAR(50) NOT NULL UNIQUE,
    budget_allocation NUMERIC(15, 2) NOT NULL CHECK (budget_allocation >= 0),
    manager_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    department_id INTEGER NOT NULL REFERENCES public.departments(department_id),
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2) NOT NULL CHECK (salary > 0),
    job_title VARCHAR(150) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL UNIQUE,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2) NOT NULL CHECK (budget > 0),
    status VARCHAR(50) DEFAULT 'planning' CHECK (status IN ('planning', 'active', 'paused', 'completed', 'cancelled')),
    department_id INTEGER NOT NULL REFERENCES public.departments(department_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES public.projects(project_id),
    employee_id INTEGER NOT NULL REFERENCES public.employees(employee_id),
    role_on_project VARCHAR(100) NOT NULL,
    hours_allocated NUMERIC(8, 2) NOT NULL CHECK (hours_allocated > 0),
    assignment_date DATE NOT NULL,
    completion_date DATE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(project_id, employee_id)
);

CREATE TABLE public.role_assignments (
    role_assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES public.employees(employee_id),
    role_name VARCHAR(100) NOT NULL CHECK (role_name IN ('admin', 'manager', 'analyst', 'viewer', 'processor')),
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    revoked_date TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE public.user_permissions (
    permission_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    resource_type VARCHAR(100) NOT NULL CHECK (resource_type IN ('employees', 'projects', 'departments', 'reports', 'audit')),
    action_type VARCHAR(50) NOT NULL CHECK (action_type IN ('read', 'create', 'update', 'delete', 'execute')),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(role_name, resource_type, action_type)
);

CREATE TABLE public.activity_logs (
    log_id BIGSERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES public.employees(employee_id),
    action_type VARCHAR(100) NOT NULL,
    resource_type VARCHAR(100) NOT NULL,
    resource_id INTEGER,
    old_values JSONB,
    new_values JSONB,
    ip_address VARCHAR(45),
    user_agent TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.audit_logs (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(255) NOT NULL,
    operation_type VARCHAR(20) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE')),
    record_id INTEGER NOT NULL,
    changed_by VARCHAR(255) NOT NULL,
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    previous_data JSONB,
    new_data JSONB,
    change_reason TEXT
);

CREATE INDEX idx_employees_department_id ON public.employees(department_id);
CREATE INDEX idx_employees_email ON public.employees(email);
CREATE INDEX idx_projects_department_id ON public.projects(department_id);
CREATE INDEX idx_projects_status ON public.projects(status);
CREATE INDEX idx_project_assignments_project_id ON public.project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON public.project_assignments(employee_id);
CREATE INDEX idx_role_assignments_employee_id ON public.role_assignments(employee_id);
CREATE INDEX idx_role_assignments_is_active ON public.role_assignments(is_active);
CREATE INDEX idx_activity_logs_user_id ON public.activity_logs(user_id);
CREATE INDEX idx_activity_logs_created_at ON public.activity_logs(created_at);
CREATE INDEX idx_audit_logs_table_name ON public.audit_logs(table_name);
CREATE INDEX idx_audit_logs_change_timestamp ON public.audit_logs(change_timestamp);
CREATE INDEX idx_user_permissions_role_name ON public.user_permissions(role_name);

GRANT CONNECT ON DATABASE postgres TO migration_admin;
GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE public.departments TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE public.employees TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE public.projects TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE public.project_assignments TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE public.role_assignments TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE public.user_permissions TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE public.activity_logs TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE public.audit_logs TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE public.departments_department_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE public.employees_employee_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE public.projects_project_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE public.project_assignments_assignment_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE public.role_assignments_role_assignment_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE public.user_permissions_permission_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE public.activity_logs_log_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE public.audit_logs_audit_id_seq TO migration_admin;

GRANT USAGE ON SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.employees TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.projects TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON TABLE public.project_assignments TO analyst_user;
GRANT SELECT ON TABLE public.departments TO analyst_user;
GRANT SELECT ON TABLE public.role_assignments TO analyst_user;
GRANT SELECT ON TABLE public.activity_logs TO analyst_user;
GRANT SELECT ON SEQUENCE public.employees_employee_id_seq TO analyst_user;
GRANT SELECT ON SEQUENCE public.projects_project_id_seq TO analyst_user;
GRANT SELECT ON SEQUENCE public.project_assignments_assignment_id_seq TO analyst_user;

GRANT USAGE ON SCHEMA public TO viewer_user;
GRANT SELECT ON TABLE public.departments TO viewer_user;
GRANT SELECT ON TABLE public.employees TO viewer_user;
GRANT SELECT ON TABLE public.projects TO viewer_user;
GRANT SELECT ON TABLE public.project_assignments TO viewer_user;
GRANT SELECT ON TABLE public.role_assignments TO viewer_user;
GRANT SELECT ON TABLE public.activity_logs TO viewer_user;
GRANT SELECT ON TABLE public.audit_logs TO viewer_user;

GRANT USAGE ON SCHEMA public TO data_processor;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.activity_logs TO data_processor;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.audit_logs TO data_processor;
GRANT SELECT, INSERT, UPDATE ON TABLE public.project_assignments TO data_processor;
GRANT SELECT ON TABLE public.employees TO data_processor;
GRANT SELECT ON TABLE public.projects TO data_processor;
GRANT SELECT ON SEQUENCE public.activity_logs_log_id_seq TO data_processor;
GRANT SELECT ON SEQUENCE public.audit_logs_audit_id_seq TO data_processor;
GRANT SELECT ON SEQUENCE public.project_assignments_assignment_id_seq TO data_processor;

INSERT INTO public.user_permissions (role_name, resource_type, action_type) VALUES
('admin', 'employees', 'read'),
('admin', 'employees', 'create'),
('admin', 'employees', 'update'),
('admin', 'employees', 'delete'),
('admin', 'projects', 'read'),
('admin', 'projects', 'create'),
('admin', 'projects', 'update'),
('admin', 'projects', 'delete'),
('admin', 'departments', 'read'),
('admin', 'departments', 'create'),
('admin', 'departments', 'update'),
('admin', 'departments', 'delete'),
('admin', 'reports', 'read'),
('admin', 'reports', 'execute'),
('admin', 'audit', 'read'),
('manager', 'employees', 'read'),
('manager', 'employees', 'update'),
('manager', 'projects', 'read'),
('manager', 'projects', 'create'),
('manager', 'projects', 'update'),
('manager', 'reports', 'read'),
('manager', 'reports', 'execute'),
('analyst', 'employees', 'read'),
('analyst', 'projects', 'read'),
('analyst', 'projects', 'create'),
('analyst', 'projects', 'update'),
('analyst', 'reports', 'read'),
('analyst', 'reports', 'execute'),
('viewer', 'employees', 'read'),
('viewer', 'projects', 'read'),
('viewer', 'departments', 'read'),
('viewer', 'reports', 'read'),
('processor', 'employees', 'read'),
('processor', 'projects', 'read'),
('processor', 'audit', 'read'),
('processor', 'audit', 'create'),
('processor', 'audit', 'update');