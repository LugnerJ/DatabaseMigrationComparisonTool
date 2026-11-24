DROP TABLE IF EXISTS public.audit_log CASCADE;
DROP TABLE IF EXISTS public.user_activity CASCADE;
DROP TABLE IF EXISTS public.department CASCADE;
DROP TABLE IF EXISTS public.employee CASCADE;
DROP TABLE IF EXISTS public.project_assignment CASCADE;
DROP TABLE IF EXISTS public.project CASCADE;
DROP TABLE IF EXISTS public.user_role CASCADE;
DROP TABLE IF EXISTS public.role CASCADE;
DROP TABLE IF EXISTS public.users CASCADE;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS employee_viewer;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER employee_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO migration_admin;
GRANT CONNECT ON DATABASE postgres TO data_analyst;
GRANT CONNECT ON DATABASE postgres TO project_manager;
GRANT CONNECT ON DATABASE postgres TO employee_viewer;

CREATE TABLE public.role (
    role_id SERIAL PRIMARY KEY NOT NULL,
    role_name VARCHAR(128) UNIQUE NOT NULL,
    role_description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL
);

CREATE TABLE public.users (
    user_id SERIAL PRIMARY KEY NOT NULL,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(128) NOT NULL,
    last_name VARCHAR(128) NOT NULL,
    password_hash VARCHAR(512) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    failed_login_attempts INTEGER DEFAULT 0 NOT NULL,
    account_locked_until TIMESTAMP
);

CREATE TABLE public.user_role (
    user_role_id SERIAL PRIMARY KEY NOT NULL,
    user_id INTEGER NOT NULL REFERENCES public.users(user_id),
    role_id INTEGER NOT NULL REFERENCES public.role(role_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    assigned_by INTEGER REFERENCES public.users(user_id),
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    UNIQUE(user_id, role_id)
);

CREATE TABLE public.department (
    department_id SERIAL PRIMARY KEY NOT NULL,
    department_name VARCHAR(255) UNIQUE NOT NULL,
    department_code VARCHAR(50) UNIQUE NOT NULL,
    description TEXT,
    manager_id INTEGER REFERENCES public.users(user_id),
    budget_allocation NUMERIC(12, 2) DEFAULT 0.00 NOT NULL,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public.employee (
    employee_id SERIAL PRIMARY KEY NOT NULL,
    user_id INTEGER NOT NULL UNIQUE REFERENCES public.users(user_id),
    department_id INTEGER NOT NULL REFERENCES public.department(department_id),
    employee_code VARCHAR(50) UNIQUE NOT NULL,
    position_title VARCHAR(255) NOT NULL,
    salary NUMERIC(12, 2) NOT NULL,
    hire_date DATE NOT NULL,
    employment_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
    manager_id INTEGER REFERENCES public.employee(employee_id),
    phone_number VARCHAR(20),
    office_location VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public.project (
    project_id SERIAL PRIMARY KEY NOT NULL,
    project_name VARCHAR(255) NOT NULL,
    project_code VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    status VARCHAR(50) NOT NULL DEFAULT 'PLANNING',
    budget NUMERIC(14, 2) NOT NULL,
    department_id INTEGER NOT NULL REFERENCES public.department(department_id),
    project_manager_id INTEGER REFERENCES public.employee(employee_id),
    priority_level VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL
);

CREATE TABLE public.project_assignment (
    assignment_id SERIAL PRIMARY KEY NOT NULL,
    project_id INTEGER NOT NULL REFERENCES public.project(project_id),
    employee_id INTEGER NOT NULL REFERENCES public.employee(employee_id),
    role_on_project VARCHAR(128) NOT NULL,
    assigned_date DATE NOT NULL DEFAULT CURRENT_DATE,
    unassigned_date DATE,
    allocation_percentage NUMERIC(5, 2) NOT NULL DEFAULT 100.00,
    is_active BOOLEAN DEFAULT TRUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    UNIQUE(project_id, employee_id, assigned_date)
);

CREATE TABLE public.user_activity (
    activity_id SERIAL PRIMARY KEY NOT NULL,
    user_id INTEGER NOT NULL REFERENCES public.users(user_id),
    activity_type VARCHAR(100) NOT NULL,
    activity_description TEXT,
    ip_address VARCHAR(45),
    user_agent TEXT,
    activity_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    activity_result VARCHAR(20) NOT NULL DEFAULT 'SUCCESS',
    affected_table VARCHAR(128),
    affected_record_id INTEGER
);

CREATE TABLE public.audit_log (
    audit_id SERIAL PRIMARY KEY NOT NULL,
    table_name VARCHAR(128) NOT NULL,
    operation_type VARCHAR(20) NOT NULL,
    record_id INTEGER NOT NULL,
    old_values JSON,
    new_values JSON,
    changed_by INTEGER REFERENCES public.users(user_id),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP NOT NULL,
    change_reason VARCHAR(512),
    session_id VARCHAR(128)
);

CREATE INDEX idx_users_email ON public.users(email);
CREATE INDEX idx_users_username ON public.users(username);
CREATE INDEX idx_users_is_active ON public.users(is_active);
CREATE INDEX idx_user_role_user_id ON public.user_role(user_id);
CREATE INDEX idx_user_role_role_id ON public.user_role(role_id);
CREATE INDEX idx_employee_department_id ON public.employee(department_id);
CREATE INDEX idx_employee_user_id ON public.employee(user_id);
CREATE INDEX idx_employee_manager_id ON public.employee(manager_id);
CREATE INDEX idx_project_department_id ON public.project(department_id);
CREATE INDEX idx_project_status ON public.project(status);
CREATE INDEX idx_project_manager_id ON public.project(project_manager_id);
CREATE INDEX idx_assignment_project_id ON public.project_assignment(project_id);
CREATE INDEX idx_assignment_employee_id ON public.project_assignment(employee_id);
CREATE INDEX idx_activity_user_id ON public.user_activity(user_id);
CREATE INDEX idx_activity_timestamp ON public.user_activity(activity_timestamp);
CREATE INDEX idx_audit_table_name ON public.audit_log(table_name);
CREATE INDEX idx_audit_changed_by ON public.audit_log(changed_by);
CREATE INDEX idx_audit_timestamp ON public.audit_log(change_timestamp);

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO data_analyst;
GRANT USAGE ON SCHEMA public TO project_manager;
GRANT USAGE ON SCHEMA public TO employee_viewer;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT, INSERT, UPDATE ON public.users TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON public.employee TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON public.department TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON public.user_activity TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON public.audit_log TO data_analyst;
GRANT SELECT ON public.role TO data_analyst;
GRANT SELECT ON public.user_role TO data_analyst;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO data_analyst;

GRANT SELECT, INSERT, UPDATE ON public.project TO project_manager;
GRANT SELECT, INSERT, UPDATE ON public.project_assignment TO project_manager;
GRANT SELECT ON public.employee TO project_manager;
GRANT SELECT ON public.department TO project_manager;
GRANT SELECT ON public.user_activity TO project_manager;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO project_manager;

GRANT SELECT ON public.employee TO employee_viewer;
GRANT SELECT ON public.department TO employee_viewer;
GRANT SELECT ON public.project TO employee_viewer;
GRANT SELECT ON public.project_assignment TO employee_viewer;
GRANT SELECT ON public.users TO employee_viewer;
GRANT SELECT ON public.role TO employee_viewer;

COMMIT;

INSERT INTO public.role (role_name, role_description, is_active) VALUES
('System Administrator', 'Full system access and control', TRUE),
('Data Administrator', 'Database and data management privileges', TRUE),
('Project Manager', 'Project oversight and assignment management', TRUE),
('Employee', 'Standard employee access', TRUE),
('Viewer', 'Read-only access to company information', TRUE);

COMMIT;