DROP TABLE IF EXISTS public.audit_logs CASCADE;
DROP TABLE IF EXISTS public.user_permissions CASCADE;
DROP TABLE IF EXISTS public.role_permissions CASCADE;
DROP TABLE IF EXISTS public.system_roles CASCADE;
DROP TABLE IF EXISTS public.departments CASCADE;
DROP TABLE IF EXISTS public.employees CASCADE;
DROP TABLE IF EXISTS public.company_info CASCADE;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS migration_readonly;
DROP USER IF EXISTS migration_editor;

CREATE TABLE public.company_info (
  company_id SERIAL PRIMARY KEY,
  company_name VARCHAR(255) NOT NULL UNIQUE,
  company_registration_number VARCHAR(50) NOT NULL UNIQUE,
  company_email VARCHAR(255) NOT NULL,
  company_phone VARCHAR(20),
  company_address TEXT,
  company_country VARCHAR(100),
  company_founded_year INTEGER CHECK (company_founded_year > 1800 AND company_founded_year <= EXTRACT(YEAR FROM CURRENT_DATE)),
  company_employee_count INTEGER DEFAULT 0,
  company_status VARCHAR(20) DEFAULT 'active' CHECK (company_status IN ('active', 'inactive', 'suspended')),
  company_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  company_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.departments (
  department_id SERIAL PRIMARY KEY,
  company_id INTEGER NOT NULL REFERENCES public.company_info(company_id),
  department_name VARCHAR(255) NOT NULL,
  department_description TEXT,
  department_code VARCHAR(10) NOT NULL UNIQUE,
  department_budget DECIMAL(15,2) DEFAULT 0.00,
  department_manager_id INTEGER,
  department_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  department_status VARCHAR(20) DEFAULT 'active' CHECK (department_status IN ('active', 'inactive', 'archived')),
  CONSTRAINT unique_dept_per_company UNIQUE(company_id, department_name)
);

CREATE TABLE public.employees (
  employee_id SERIAL PRIMARY KEY,
  company_id INTEGER NOT NULL REFERENCES public.company_info(company_id),
  department_id INTEGER NOT NULL REFERENCES public.departments(department_id),
  employee_first_name VARCHAR(100) NOT NULL,
  employee_last_name VARCHAR(100) NOT NULL,
  employee_email VARCHAR(255) NOT NULL UNIQUE,
  employee_phone VARCHAR(20),
  employee_job_title VARCHAR(100),
  employee_salary DECIMAL(12,2),
  employee_hire_date DATE NOT NULL DEFAULT CURRENT_DATE,
  employee_birth_date DATE,
  employee_gender VARCHAR(20),
  employee_address TEXT,
  employee_city VARCHAR(100),
  employee_state VARCHAR(100),
  employee_postal_code VARCHAR(20),
  employee_country VARCHAR(100),
  employee_status VARCHAR(20) DEFAULT 'active' CHECK (employee_status IN ('active', 'inactive', 'on_leave', 'terminated')),
  employee_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  employee_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT employee_age_check CHECK (EXTRACT(YEAR FROM AGE(employee_birth_date)) >= 18 OR employee_birth_date IS NULL)
);

ALTER TABLE public.departments ADD CONSTRAINT fk_dept_manager FOREIGN KEY (department_manager_id) REFERENCES public.employees(employee_id);

CREATE TABLE public.system_roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  role_level INTEGER NOT NULL CHECK (role_level BETWEEN 1 AND 10),
  role_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  role_is_system_role BOOLEAN DEFAULT FALSE
);

CREATE TABLE public.role_permissions (
  permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES public.system_roles(role_id),
  permission_name VARCHAR(255) NOT NULL,
  permission_resource VARCHAR(100) NOT NULL,
  permission_action VARCHAR(50) NOT NULL CHECK (permission_action IN ('create', 'read', 'update', 'delete', 'execute', 'export', 'import')),
  permission_granted BOOLEAN DEFAULT TRUE,
  permission_created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT unique_role_permission UNIQUE(role_id, permission_resource, permission_action)
);

CREATE TABLE public.user_permissions (
  user_permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES public.employees(employee_id),
  role_id INTEGER NOT NULL REFERENCES public.system_roles(role_id),
  permission_granted_by INTEGER REFERENCES public.employees(employee_id),
  permission_granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  permission_expires_at TIMESTAMP,
  permission_is_active BOOLEAN DEFAULT TRUE,
  CONSTRAINT unique_user_role_permission UNIQUE(employee_id, role_id),
  CONSTRAINT permission_date_check CHECK (permission_expires_at IS NULL OR permission_expires_at > CURRENT_TIMESTAMP)
);

CREATE TABLE public.audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  employee_id INTEGER REFERENCES public.employees(employee_id),
  audit_action VARCHAR(50) NOT NULL CHECK (audit_action IN ('insert', 'update', 'delete', 'select', 'login', 'logout', 'permission_grant', 'permission_revoke')),
  audit_table_name VARCHAR(100),
  audit_record_id INTEGER,
  audit_old_values TEXT,
  audit_new_values TEXT,
  audit_ip_address VARCHAR(45),
  audit_user_agent TEXT,
  audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  audit_status VARCHAR(20) DEFAULT 'success' CHECK (audit_status IN ('success', 'failed', 'pending')),
  audit_details TEXT
);

CREATE INDEX idx_employees_company_id ON public.employees(company_id);
CREATE INDEX idx_employees_department_id ON public.employees(department_id);
CREATE INDEX idx_employees_email ON public.employees(employee_email);
CREATE INDEX idx_departments_company_id ON public.departments(company_id);
CREATE INDEX idx_user_permissions_employee_id ON public.user_permissions(employee_id);
CREATE INDEX idx_user_permissions_role_id ON public.user_permissions(role_id);
CREATE INDEX idx_audit_logs_employee_id ON public.audit_logs(employee_id);
CREATE INDEX idx_audit_logs_timestamp ON public.audit_logs(audit_timestamp);
CREATE INDEX idx_role_permissions_role_id ON public.role_permissions(role_id);

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT CONNECT ON DATABASE postgres TO migration_admin;
GRANT CONNECT ON DATABASE postgres TO migration_readonly;
GRANT CONNECT ON DATABASE postgres TO migration_editor;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO migration_readonly;
GRANT USAGE ON SCHEMA public TO migration_editor;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;

GRANT SELECT ON public.company_info TO migration_readonly;
GRANT SELECT ON public.departments TO migration_readonly;
GRANT SELECT ON public.employees TO migration_readonly;
GRANT SELECT ON public.system_roles TO migration_readonly;
GRANT SELECT ON public.role_permissions TO migration_readonly;
GRANT SELECT ON public.user_permissions TO migration_readonly;
GRANT SELECT ON public.audit_logs TO migration_readonly;

GRANT SELECT, INSERT, UPDATE ON public.employees TO migration_editor;
GRANT SELECT, INSERT, UPDATE ON public.departments TO migration_editor;
GRANT SELECT ON public.company_info TO migration_editor;
GRANT SELECT ON public.system_roles TO migration_editor;
GRANT SELECT, INSERT ON public.audit_logs TO migration_editor;

REVOKE ALL ON public.role_permissions FROM PUBLIC;
REVOKE ALL ON public.user_permissions FROM PUBLIC;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.role_permissions TO migration_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON public.user_permissions TO migration_admin;

INSERT INTO public.company_info (company_name, company_registration_number, company_email, company_phone, company_address, company_country, company_founded_year, company_employee_count, company_status) VALUES ('TechCorp International', 'REG-2024-001', 'info@techcorp.com', '+1-555-0100', '123 Innovation Drive, Tech City', 'United States', 2015, 0, 'active');

INSERT INTO public.system_roles (role_name, role_description, role_level, role_is_system_role) VALUES 
('Administrator', 'Full system access and control', 10, TRUE),
('Manager', 'Department and team management', 7, TRUE),
('Editor', 'Content creation and modification', 5, FALSE),
('Viewer', 'Read-only access to resources', 2, FALSE);

INSERT INTO public.departments (company_id, department_name, department_description, department_code, department_budget, department_status) VALUES 
(1, 'Human Resources', 'Personnel management and recruitment', 'HR', 500000.00, 'active'),
(1, 'Information Technology', 'Technology infrastructure and support', 'IT', 1500000.00, 'active'),
(1, 'Finance', 'Financial planning and accounting', 'FIN', 750000.00, 'active');

INSERT INTO public.role_permissions (role_id, permission_name, permission_resource, permission_action, permission_granted) VALUES 
(1, 'Full Administration Access', 'system', 'execute', TRUE),
(1, 'User Management', 'employees', 'create', TRUE),
(1, 'User Management', 'employees', 'read', TRUE),
(1, 'User Management', 'employees', 'update', TRUE),
(1, 'User Management', 'employees', 'delete', TRUE),
(2, 'Department Management', 'departments', 'read', TRUE),
(2, 'Employee Viewing', 'employees', 'read', TRUE),
(3, 'Content Creation', 'documents', 'create', TRUE),
(3, 'Content Reading', 'documents', 'read', TRUE),
(4, 'View Documents', 'documents', 'read', TRUE);

GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA public TO migration_admin WITH GRANT OPTION;

ALTER TABLE public.company_info OWNER TO migration_admin;
ALTER TABLE public.departments OWNER TO migration_admin;
ALTER TABLE public.employees OWNER TO migration_admin;
ALTER TABLE public.system_roles OWNER TO migration_admin;
ALTER TABLE public.role_permissions OWNER TO migration_admin;
ALTER TABLE public.user_permissions OWNER TO migration_admin;
ALTER TABLE public.audit_logs OWNER TO migration_admin;