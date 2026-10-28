DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;
DROP USER IF EXISTS app_writer;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_writer WITH PASSWORD 'iAmAHighlySecure!Password!1';
DROP TABLE IF EXISTS public.audit_logs;
DROP TABLE IF EXISTS public.user_permissions;
DROP TABLE IF EXISTS public.role_definitions;
DROP TABLE IF EXISTS public.department_budgets;
DROP TABLE IF EXISTS public.project_assignments;
DROP TABLE IF EXISTS public.employee_records;
DROP TABLE IF EXISTS public.company_divisions;
DROP TABLE IF EXISTS public.system_configurations;
CREATE TABLE public.system_configurations (
  config_id SERIAL PRIMARY KEY,
  config_key VARCHAR(255) NOT NULL UNIQUE,
  config_value TEXT NOT NULL,
  config_type VARCHAR(50) NOT NULL CHECK (config_type IN ('string', 'integer', 'boolean', 'decimal')),
  last_modified TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  modified_by VARCHAR(100) DEFAULT CURRENT_USER,
  is_active BOOLEAN DEFAULT TRUE,
  description TEXT,
  version_number INTEGER DEFAULT 1
);
CREATE TABLE public.company_divisions (
  division_id BIGSERIAL PRIMARY KEY,
  division_name VARCHAR(255) NOT NULL UNIQUE,
  division_code VARCHAR(50) NOT NULL UNIQUE,
  parent_division_id BIGINT REFERENCES public.company_divisions(division_id),
  head_of_division VARCHAR(255),
  budget_allocation NUMERIC(15, 2) NOT NULL CHECK (budget_allocation >= 0),
  establishment_date DATE NOT NULL,
  is_active BOOLEAN DEFAULT TRUE,
  operational_status VARCHAR(50) CHECK (operational_status IN ('active', 'inactive', 'dormant', 'suspended')),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.employee_records (
  employee_id BIGSERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  middle_name VARCHAR(100),
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20) UNIQUE,
  date_of_birth DATE NOT NULL CHECK (date_of_birth < CURRENT_DATE),
  hire_date DATE NOT NULL CHECK (hire_date <= CURRENT_DATE),
  termination_date DATE CHECK (termination_date IS NULL OR termination_date > hire_date),
  department_id BIGINT NOT NULL REFERENCES public.company_divisions(division_id),
  job_title VARCHAR(255) NOT NULL,
  employment_type VARCHAR(50) CHECK (employment_type IN ('full-time', 'part-time', 'contractor', 'intern')),
  salary NUMERIC(12, 2) CHECK (salary > 0),
  currency_code VARCHAR(3) DEFAULT 'USD',
  manager_id BIGINT REFERENCES public.employee_records(employee_id),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.role_definitions (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT NOT NULL,
  permission_level INTEGER NOT NULL CHECK (permission_level BETWEEN 1 AND 100),
  can_create_records BOOLEAN DEFAULT FALSE,
  can_read_records BOOLEAN DEFAULT FALSE,
  can_update_records BOOLEAN DEFAULT FALSE,
  can_delete_records BOOLEAN DEFAULT FALSE,
  can_export_data BOOLEAN DEFAULT FALSE,
  can_manage_users BOOLEAN DEFAULT FALSE,
  can_audit_logs BOOLEAN DEFAULT FALSE,
  can_modify_configuration BOOLEAN DEFAULT FALSE,
  is_system_role BOOLEAN DEFAULT FALSE,
  created_by VARCHAR(100) NOT NULL,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.user_permissions (
  permission_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES public.employee_records(employee_id),
  role_id INTEGER NOT NULL REFERENCES public.role_definitions(role_id),
  assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  expiration_date TIMESTAMP WITH TIME ZONE CHECK (expiration_date IS NULL OR expiration_date > assigned_date),
  assigned_by VARCHAR(100) NOT NULL,
  reason_for_assignment TEXT,
  approval_status VARCHAR(50) CHECK (approval_status IN ('pending', 'approved', 'rejected', 'revoked')),
  is_active BOOLEAN DEFAULT TRUE,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.project_assignments (
  assignment_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES public.employee_records(employee_id),
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(100) NOT NULL,
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE CHECK (assignment_end_date IS NULL OR assignment_end_date > assignment_start_date),
  allocation_percentage NUMERIC(5, 2) NOT NULL CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
  project_status VARCHAR(50) CHECK (project_status IN ('planning', 'active', 'on-hold', 'completed', 'cancelled')),
  assigned_role_on_project VARCHAR(255),
  assignment_reason TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.department_budgets (
  budget_id BIGSERIAL PRIMARY KEY,
  division_id BIGINT NOT NULL REFERENCES public.company_divisions(division_id),
  fiscal_year INTEGER NOT NULL CHECK (fiscal_year >= 2000 AND fiscal_year <= 2100),
  total_budget NUMERIC(15, 2) NOT NULL CHECK (total_budget >= 0),
  allocated_budget NUMERIC(15, 2) NOT NULL CHECK (allocated_budget >= 0 AND allocated_budget <= total_budget),
  spent_budget NUMERIC(15, 2) NOT NULL CHECK (spent_budget >= 0 AND spent_budget <= allocated_budget),
  contingency_reserve NUMERIC(15, 2) CHECK (contingency_reserve >= 0),
  budget_status VARCHAR(50) CHECK (budget_status IN ('draft', 'submitted', 'approved', 'active', 'closed')),
  approval_date DATE,
  approved_by VARCHAR(100),
  notes TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  record_id BIGINT NOT NULL,
  operation_type VARCHAR(50) NOT NULL CHECK (operation_type IN ('INSERT', 'UPDATE', 'DELETE', 'SELECT')),
  performed_by VARCHAR(100) NOT NULL,
  performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  old_values JSON,
  new_values JSON,
  session_id VARCHAR(255),
  change_description TEXT,
  affected_columns TEXT
);
CREATE INDEX idx_employee_department ON public.employee_records(department_id);
CREATE INDEX idx_employee_manager ON public.employee_records(manager_id);
CREATE INDEX idx_employee_email ON public.employee_records(email_address);
CREATE INDEX idx_user_permissions_employee ON public.user_permissions(employee_id);
CREATE INDEX idx_user_permissions_role ON public.user_permissions(role_id);
CREATE INDEX idx_project_assignments_employee ON public.project_assignments(employee_id);
CREATE INDEX idx_budget_division ON public.department_budgets(division_id);
CREATE INDEX idx_budget_fiscal_year ON public.department_budgets(fiscal_year);
CREATE INDEX idx_audit_table_record ON public.audit_logs(table_name, record_id);
CREATE INDEX idx_audit_performed_at ON public.audit_logs(performed_at);
CREATE INDEX idx_division_parent ON public.company_divisions(parent_division_id);
GRANT USAGE ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_readonly;
GRANT USAGE ON SCHEMA public TO app_writer;
GRANT CREATE ON SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_writer;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_writer;
GRANT DELETE ON public.audit_logs TO app_admin;
GRANT DELETE ON public.system_configurations TO app_admin;
INSERT INTO public.system_configurations (config_key, config_value, config_type, description) VALUES ('max_session_timeout', '3600', 'integer', 'Maximum session timeout in seconds');
INSERT INTO public.system_configurations (config_key, config_value, config_type, description) VALUES ('enable_audit_logging', 'true', 'boolean', 'Enable comprehensive audit logging');
INSERT INTO public.system_configurations (config_key, config_value, config_type, description) VALUES ('system_version', '1.0.0', 'string', 'Current system version');
INSERT INTO public.role_definitions (role_name, role_description, permission_level, can_create_records, can_read_records, can_update_records, can_delete_records, can_export_data, can_manage_users, can_audit_logs, can_modify_configuration, is_system_role, created_by) VALUES ('Administrator', 'Full system access with all permissions', 100, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE, 'system');
INSERT INTO public.role_definitions (role_name, role_description, permission_level, can_create_records, can_read_records, can_update_records, can_delete_records, can_export_data, can_manage_users, can_audit_logs, can_modify_configuration, is_system_role, created_by) VALUES ('Manager', 'Department management with reporting capabilities', 75, TRUE, TRUE, TRUE, FALSE, TRUE, FALSE, TRUE, FALSE, TRUE, 'system');
INSERT INTO public.role_definitions (role_name, role_description, permission_level, can_create_records, can_read_records, can_update_records, can_delete_records, can_export_data, can_manage_users, can_audit_logs, can_modify_configuration, is_system_role, created_by) VALUES ('Analyst', 'Read and report access with limited modifications', 50, TRUE, TRUE, TRUE, FALSE, TRUE, FALSE, FALSE, FALSE, TRUE, 'system');
INSERT INTO public.role_definitions (role_name, role_description, permission_level, can_create_records, can_read_records, can_update_records, can_delete_records, can_export_data, can_manage_users, can_audit_logs, can_modify_configuration, is_system_role, created_by) VALUES ('Viewer', 'Read-only access to system data', 25, FALSE, TRUE, FALSE, FALSE, FALSE, FALSE, FALSE, FALSE, TRUE, 'system');
INSERT INTO public.company_divisions (division_name, division_code, head_of_division, budget_allocation, establishment_date, operational_status) VALUES ('Engineering', 'ENG', 'John Smith', 500000.00, '2015-01-15'::date, 'active');
INSERT INTO public.company_divisions (division_name, division_code, head_of_division, budget_allocation, establishment_date, operational_status) VALUES ('Sales and Marketing', 'SAM', 'Sarah Johnson', 350000.00, '2016-03-20'::date, 'active');
INSERT INTO public.company_divisions (division_name, division_code, head_of_division, budget_allocation, establishment_date, operational_status) VALUES ('Human Resources', 'HRS', 'Michael Brown', 200000.00, '2015-06-10'::date, 'active');