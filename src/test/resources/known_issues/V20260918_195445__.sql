DROP TABLE IF EXISTS public.audit_logs CASCADE;
DROP TABLE IF EXISTS public.user_sessions CASCADE;
DROP TABLE IF EXISTS public.permission_roles CASCADE;
DROP TABLE IF EXISTS public.user_permissions CASCADE;
DROP TABLE IF EXISTS public.department_assignments CASCADE;
DROP TABLE IF EXISTS public.employees CASCADE;
DROP TABLE IF EXISTS public.departments CASCADE;
DROP TABLE IF EXISTS public.roles CASCADE;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS content_manager;
DROP USER IF EXISTS viewer_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER content_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE public.roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE public.departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(150) NOT NULL UNIQUE,
  department_code VARCHAR(10) NOT NULL UNIQUE,
  manager_name VARCHAR(100),
  budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
  location_address TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  description TEXT
);

CREATE TABLE public.employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(150) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  department_id INTEGER REFERENCES public.departments(department_id),
  salary NUMERIC(12, 2) DEFAULT 0.00,
  employee_status VARCHAR(50) DEFAULT 'active',
  last_login_timestamp TIMESTAMP WITH TIME ZONE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  employment_type VARCHAR(50),
  performance_rating NUMERIC(3, 2),
  is_remote BOOLEAN DEFAULT FALSE
);

CREATE TABLE public.department_assignments (
  assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES public.employees(employee_id),
  department_id INTEGER NOT NULL REFERENCES public.departments(department_id),
  assignment_start_date DATE NOT NULL DEFAULT CURRENT_DATE,
  assignment_end_date DATE,
  assignment_percentage NUMERIC(5, 2) DEFAULT 100.00,
  role_in_department VARCHAR(100),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_primary_assignment BOOLEAN DEFAULT FALSE
);

CREATE TABLE public.user_permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(100) NOT NULL UNIQUE,
  permission_code VARCHAR(50) NOT NULL UNIQUE,
  permission_description TEXT,
  resource_type VARCHAR(100),
  action_type VARCHAR(50),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE public.permission_roles (
  permission_role_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES public.roles(role_id),
  permission_id INTEGER NOT NULL REFERENCES public.user_permissions(permission_id),
  granted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  granted_by VARCHAR(100),
  expiration_date DATE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_id, permission_id)
);

CREATE TABLE public.user_sessions (
  session_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES public.employees(employee_id),
  session_token VARCHAR(500) NOT NULL UNIQUE,
  session_start_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  session_end_time TIMESTAMP WITH TIME ZONE,
  ip_address VARCHAR(45),
  user_agent_string TEXT,
  is_active BOOLEAN DEFAULT TRUE,
  last_activity_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  session_duration_seconds INTEGER
);

CREATE TABLE public.audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  employee_id INTEGER REFERENCES public.employees(employee_id),
  action_performed VARCHAR(255) NOT NULL,
  table_modified VARCHAR(100),
  record_id INTEGER,
  old_values JSONB,
  new_values JSONB,
  audit_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  ip_address_source VARCHAR(45),
  session_id INTEGER REFERENCES public.user_sessions(session_id),
  change_status VARCHAR(50) DEFAULT 'pending',
  approver_id INTEGER REFERENCES public.employees(employee_id),
  approved_at TIMESTAMP WITH TIME ZONE,
  description_of_change TEXT
);

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO data_analyst;
GRANT USAGE ON SCHEMA public TO content_manager;
GRANT USAGE ON SCHEMA public TO viewer_user;

GRANT ALL PRIVILEGES ON TABLE public.roles TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE public.departments TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE public.employees TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE public.department_assignments TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE public.user_permissions TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE public.permission_roles TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE public.user_sessions TO migration_admin;
GRANT ALL PRIVILEGES ON TABLE public.audit_logs TO migration_admin;

GRANT ALL PRIVILEGES ON SEQUENCE public.roles_role_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE public.departments_department_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE public.employees_employee_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE public.department_assignments_assignment_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE public.user_permissions_permission_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE public.permission_roles_permission_role_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE public.user_sessions_session_id_seq TO migration_admin;
GRANT ALL PRIVILEGES ON SEQUENCE public.audit_logs_audit_id_seq TO migration_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE public.roles TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE public.departments TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE public.employees TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON TABLE public.department_assignments TO data_analyst;
GRANT SELECT ON TABLE public.user_permissions TO data_analyst;
GRANT SELECT ON TABLE public.permission_roles TO data_analyst;
GRANT SELECT ON TABLE public.user_sessions TO data_analyst;
GRANT SELECT, INSERT ON TABLE public.audit_logs TO data_analyst;

GRANT USAGE ON SEQUENCE public.roles_role_id_seq TO data_analyst;
GRANT USAGE ON SEQUENCE public.departments_department_id_seq TO data_analyst;
GRANT USAGE ON SEQUENCE public.employees_employee_id_seq TO data_analyst;
GRANT USAGE ON SEQUENCE public.department_assignments_assignment_id_seq TO data_analyst;
GRANT USAGE ON SEQUENCE public.audit_logs_audit_id_seq TO data_analyst;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.user_permissions TO content_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE public.permission_roles TO content_manager;
GRANT SELECT ON TABLE public.roles TO content_manager;
GRANT SELECT ON TABLE public.employees TO content_manager;
GRANT SELECT, INSERT ON TABLE public.audit_logs TO content_manager;

GRANT USAGE ON SEQUENCE public.user_permissions_permission_id_seq TO content_manager;
GRANT USAGE ON SEQUENCE public.permission_roles_permission_role_id_seq TO content_manager;
GRANT USAGE ON SEQUENCE public.audit_logs_audit_id_seq TO content_manager;

GRANT SELECT ON TABLE public.roles TO viewer_user;
GRANT SELECT ON TABLE public.departments TO viewer_user;
GRANT SELECT ON TABLE public.employees TO viewer_user;
GRANT SELECT ON TABLE public.department_assignments TO viewer_user;
GRANT SELECT ON TABLE public.user_permissions TO viewer_user;
GRANT SELECT ON TABLE public.permission_roles TO viewer_user;
GRANT SELECT ON TABLE public.user_sessions TO viewer_user;
GRANT SELECT ON TABLE public.audit_logs TO viewer_user;

CREATE INDEX idx_employees_department_id ON public.employees(department_id);
CREATE INDEX idx_employees_email ON public.employees(email_address);
CREATE INDEX idx_employees_hire_date ON public.employees(hire_date);
CREATE INDEX idx_department_assignments_employee_id ON public.department_assignments(employee_id);
CREATE INDEX idx_department_assignments_department_id ON public.department_assignments(department_id);
CREATE INDEX idx_permission_roles_role_id ON public.permission_roles(role_id);
CREATE INDEX idx_permission_roles_permission_id ON public.permission_roles(permission_id);
CREATE INDEX idx_user_sessions_employee_id ON public.user_sessions(employee_id);
CREATE INDEX idx_user_sessions_session_token ON public.user_sessions(session_token);
CREATE INDEX idx_audit_logs_employee_id ON public.audit_logs(employee_id);
CREATE INDEX idx_audit_logs_table_modified ON public.audit_logs(table_modified);
CREATE INDEX idx_audit_logs_audit_timestamp ON public.audit_logs(audit_timestamp);

INSERT INTO public.roles (role_name, role_description, is_active) VALUES
('Administrator', 'Full system access and control', TRUE),
('Data Manager', 'Can manage data records and generate reports', TRUE),
('Content Editor', 'Can create and edit content', TRUE),
('Viewer', 'Read-only access to system', TRUE),
('Auditor', 'Can view audit logs and compliance reports', TRUE);

INSERT INTO public.departments (department_name, department_code, manager_name, budget_allocation, location_address, is_active) VALUES
('Human Resources', 'HR', 'John Smith', 500000.00, '123 Main Street, Building A', TRUE),
('Information Technology', 'IT', 'Sarah Johnson', 1200000.00, '123 Main Street, Building B', TRUE),
('Finance', 'FIN', 'Michael Brown', 800000.00, '123 Main Street, Building C', TRUE),
('Operations', 'OPS', 'Emily Wilson', 600000.00, '123 Main Street, Building D', TRUE);

INSERT INTO public.user_permissions (permission_name, permission_code, permission_description, resource_type, action_type, is_active) VALUES
('Create Employee', 'PERM_CREATE_EMP', 'Permission to create new employee records', 'employees', 'CREATE', TRUE),
('Edit Employee', 'PERM_EDIT_EMP', 'Permission to edit existing employee records', 'employees', 'UPDATE', TRUE),
('Delete Employee', 'PERM_DELETE_EMP', 'Permission to delete employee records', 'employees', 'DELETE', TRUE),
('View Reports', 'PERM_VIEW_REPORTS', 'Permission to view system reports', 'reports', 'READ', TRUE),
('Manage Permissions', 'PERM_MANAGE_PERMS', 'Permission to manage user permissions', 'permissions', 'MANAGE', TRUE),
('View Audit Logs', 'PERM_VIEW_AUDIT', 'Permission to view audit logs', 'audit_logs', 'READ', TRUE),
('Approve Changes', 'PERM_APPROVE_CHANGES', 'Permission to approve pending changes', 'changes', 'APPROVE', TRUE);

INSERT INTO public.permission_roles (role_id, permission_id, granted_by, created_at) VALUES
((SELECT role_id FROM public.roles WHERE role_name = 'Administrator'), (SELECT permission_id FROM public.user_permissions WHERE permission_code = 'PERM_CREATE_EMP'), 'system', CURRENT_TIMESTAMP),
((SELECT role_id FROM public.roles WHERE role_name = 'Administrator'), (SELECT permission_id FROM public.user_permissions WHERE permission_code = 'PERM_EDIT_EMP'), 'system', CURRENT_TIMESTAMP),
((SELECT role_id FROM public.roles WHERE role_name = 'Administrator'), (SELECT permission_id FROM public.user_permissions WHERE permission_code = 'PERM_DELETE_EMP'), 'system', CURRENT_TIMESTAMP),
((SELECT role_id FROM public.roles WHERE role_name = 'Administrator'), (SELECT permission_id FROM public.user_permissions WHERE permission_code = 'PERM_MANAGE_PERMS'), 'system', CURRENT_TIMESTAMP),
((SELECT role_id FROM public.roles WHERE role_name = 'Data Manager'), (SELECT permission_id FROM public.user_permissions WHERE permission_code = 'PERM_CREATE_EMP'), 'system', CURRENT_TIMESTAMP),
((SELECT role_id FROM public.roles WHERE role_name = 'Data Manager'), (SELECT permission_id FROM public.user_permissions WHERE permission_code = 'PERM_EDIT_EMP'), 'system', CURRENT_TIMESTAMP),
((SELECT role_id FROM public.roles WHERE role_name = 'Data Manager'), (SELECT permission_id FROM public.user_permissions WHERE permission_code = 'PERM_VIEW_REPORTS'), 'system', CURRENT_TIMESTAMP),
((SELECT role_id FROM public.roles WHERE role_name = 'Auditor'), (SELECT permission_id FROM public.user_permissions WHERE permission_code = 'PERM_VIEW_AUDIT'), 'system', CURRENT_TIMESTAMP),
((SELECT role_id FROM public.roles WHERE role_name = 'Viewer'), (SELECT permission_id FROM public.user_permissions WHERE permission_code = 'PERM_VIEW_REPORTS'), 'system', CURRENT_TIMESTAMP);

ALTER TABLE public.audit_logs OWNER TO migration_admin;
ALTER TABLE public.user_sessions OWNER TO migration_admin;
ALTER TABLE public.permission_roles OWNER TO migration_admin;
ALTER TABLE public.user_permissions OWNER TO migration_admin;
ALTER TABLE public.department_assignments OWNER TO migration_admin;
ALTER TABLE public.employees OWNER TO migration_admin;
ALTER TABLE public.departments OWNER TO migration_admin;
ALTER TABLE public.roles OWNER TO migration_admin;