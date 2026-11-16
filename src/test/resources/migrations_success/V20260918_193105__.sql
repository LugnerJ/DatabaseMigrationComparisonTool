DROP TABLE IF EXISTS public.audit_log CASCADE;
DROP TABLE IF EXISTS public.user_permissions CASCADE;
DROP TABLE IF EXISTS public.role_definitions CASCADE;
DROP TABLE IF EXISTS public.department_assignments CASCADE;
DROP TABLE IF EXISTS public.employee_records CASCADE;
DROP TABLE IF EXISTS public.project_tasks CASCADE;
DROP TABLE IF EXISTS public.project_information CASCADE;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_viewer;
DROP USER IF EXISTS migration_editor;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE public.project_information (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL UNIQUE,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
    status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE' CHECK (status IN ('ACTIVE', 'INACTIVE', 'COMPLETED', 'ON_HOLD')),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.employee_records (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email_address VARCHAR(255) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    department VARCHAR(100) NOT NULL,
    job_title VARCHAR(100) NOT NULL,
    salary_amount NUMERIC(12, 2),
    employment_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'ON_LEAVE', 'TERMINATED')),
    hire_date DATE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.department_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INTEGER NOT NULL REFERENCES public.employee_records(employee_id),
    project_id INTEGER NOT NULL REFERENCES public.project_information(project_id),
    assignment_date DATE NOT NULL DEFAULT CURRENT_DATE,
    role_in_project VARCHAR(100) NOT NULL,
    hours_allocated_per_week NUMERIC(5, 2),
    assignment_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE' CHECK (assignment_status IN ('ACTIVE', 'INACTIVE', 'COMPLETED', 'SUSPENDED')),
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(employee_id, project_id)
);

CREATE TABLE public.role_definitions (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL UNIQUE,
    role_description TEXT,
    privilege_level INTEGER NOT NULL CHECK (privilege_level BETWEEN 1 AND 10),
    can_read BOOLEAN NOT NULL DEFAULT FALSE,
    can_write BOOLEAN NOT NULL DEFAULT FALSE,
    can_delete BOOLEAN NOT NULL DEFAULT FALSE,
    can_modify_permissions BOOLEAN NOT NULL DEFAULT FALSE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.user_permissions (
    permission_id SERIAL PRIMARY KEY,
    role_id INTEGER NOT NULL REFERENCES public.role_definitions(role_id),
    employee_id INTEGER NOT NULL REFERENCES public.employee_records(employee_id),
    project_id INTEGER REFERENCES public.project_information(project_id),
    permission_type VARCHAR(100) NOT NULL,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    expires_on DATE,
    granted_by VARCHAR(255),
    granted_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(employee_id, role_id, project_id)
);

CREATE TABLE public.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(255) NOT NULL,
    record_id INTEGER,
    action_type VARCHAR(50) NOT NULL CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE', 'PERMISSION_CHANGE')),
    changed_by VARCHAR(255),
    change_timestamp TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    old_values TEXT,
    new_values TEXT,
    change_description TEXT,
    ip_address INET,
    user_agent TEXT
);

CREATE INDEX idx_employee_email ON public.employee_records(email_address);
CREATE INDEX idx_employee_department ON public.employee_records(department);
CREATE INDEX idx_employee_status ON public.employee_records(employment_status);
CREATE INDEX idx_project_status ON public.project_information(status);
CREATE INDEX idx_assignment_employee ON public.department_assignments(employee_id);
CREATE INDEX idx_assignment_project ON public.department_assignments(project_id);
CREATE INDEX idx_assignment_status ON public.department_assignments(assignment_status);
CREATE INDEX idx_permission_role ON public.user_permissions(role_id);
CREATE INDEX idx_permission_employee ON public.user_permissions(employee_id);
CREATE INDEX idx_permission_project ON public.user_permissions(project_id);
CREATE INDEX idx_audit_table ON public.audit_log(table_name);
CREATE INDEX idx_audit_timestamp ON public.audit_log(change_timestamp);

GRANT CONNECT ON DATABASE postgres TO migration_admin;
GRANT CONNECT ON DATABASE postgres TO migration_viewer;
GRANT CONNECT ON DATABASE postgres TO migration_editor;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO migration_viewer;
GRANT USAGE ON SCHEMA public TO migration_editor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
GRANT SELECT, INSERT, UPDATE ON public.project_information TO migration_editor;
GRANT SELECT, INSERT, UPDATE ON public.employee_records TO migration_editor;
GRANT SELECT, INSERT, UPDATE ON public.department_assignments TO migration_editor;
GRANT SELECT ON public.role_definitions TO migration_editor;
GRANT SELECT ON public.user_permissions TO migration_editor;
GRANT SELECT ON public.audit_log TO migration_editor;
GRANT SELECT ON public.project_information TO migration_viewer;
GRANT SELECT ON public.employee_records TO migration_viewer;
GRANT SELECT ON public.department_assignments TO migration_viewer;
GRANT SELECT ON public.role_definitions TO migration_viewer;
GRANT SELECT ON public.user_permissions TO migration_viewer;
GRANT SELECT ON public.audit_log TO migration_viewer;

GRANT USAGE ON SEQUENCE public.project_information_project_id_seq TO migration_editor;
GRANT USAGE ON SEQUENCE public.employee_records_employee_id_seq TO migration_editor;
GRANT USAGE ON SEQUENCE public.department_assignments_assignment_id_seq TO migration_editor;
GRANT USAGE ON SEQUENCE public.role_definitions_role_id_seq TO migration_editor;
GRANT USAGE ON SEQUENCE public.user_permissions_permission_id_seq TO migration_editor;
GRANT USAGE ON SEQUENCE public.audit_log_audit_id_seq TO migration_admin;

INSERT INTO public.role_definitions (role_name, role_description, privilege_level, can_read, can_write, can_delete, can_modify_permissions) VALUES
    ('SUPER_ADMIN', 'Full system access with all privileges and permission management capabilities', 10, TRUE, TRUE, TRUE, TRUE),
    ('ADMIN', 'Administrative access with write and delete capabilities on all tables', 9, TRUE, TRUE, TRUE, FALSE),
    ('MANAGER', 'Management level access with read and write capabilities on most tables', 7, TRUE, TRUE, FALSE, FALSE),
    ('SUPERVISOR', 'Supervisory access with read and limited write capabilities', 5, TRUE, TRUE, FALSE, FALSE),
    ('ANALYST', 'Analysis role with read and write capabilities on specific tables', 4, TRUE, TRUE, FALSE, FALSE),
    ('VIEWER', 'Read-only access to all non-sensitive information and reports', 2, TRUE, FALSE, FALSE, FALSE),
    ('GUEST', 'Guest access with minimal read-only permissions on public data', 1, TRUE, FALSE, FALSE, FALSE);

ALTER TABLE public.project_information OWNER TO migration_admin;
ALTER TABLE public.employee_records OWNER TO migration_admin;
ALTER TABLE public.department_assignments OWNER TO migration_admin;
ALTER TABLE public.role_definitions OWNER TO migration_admin;
ALTER TABLE public.user_permissions OWNER TO migration_admin;
ALTER TABLE public.audit_log OWNER TO migration_admin;

COMMIT;