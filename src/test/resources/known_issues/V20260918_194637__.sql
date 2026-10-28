DROP TABLE IF EXISTS public.audit_logs CASCADE;
DROP TABLE IF EXISTS public.user_permissions CASCADE;
DROP TABLE IF EXISTS public.role_definitions CASCADE;
DROP TABLE IF EXISTS public.department_budgets CASCADE;
DROP TABLE IF EXISTS public.employee_records CASCADE;
DROP TABLE IF EXISTS public.company_divisions CASCADE;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS finance_officer;
DROP USER IF EXISTS hr_specialist;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER finance_officer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER hr_specialist WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE public.company_divisions (
  division_id SERIAL PRIMARY KEY,
  division_name VARCHAR(255) NOT NULL UNIQUE,
  division_code VARCHAR(50) NOT NULL UNIQUE,
  headquarters_location VARCHAR(255),
  established_date DATE NOT NULL DEFAULT CURRENT_DATE,
  annual_budget NUMERIC(15, 2) NOT NULL CHECK (annual_budget > 0),
  division_status VARCHAR(50) DEFAULT 'active',
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.employee_records (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  division_id INTEGER NOT NULL REFERENCES public.company_divisions(division_id),
  job_title VARCHAR(150) NOT NULL,
  salary NUMERIC(12, 2) NOT NULL CHECK (salary >= 0),
  employment_status VARCHAR(50) DEFAULT 'active',
  manager_id INTEGER REFERENCES public.employee_records(employee_id),
  date_of_birth DATE,
  ssn_encrypted VARCHAR(255),
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.department_budgets (
  budget_id SERIAL PRIMARY KEY,
  division_id INTEGER NOT NULL REFERENCES public.company_divisions(division_id),
  fiscal_year INTEGER NOT NULL,
  budget_amount NUMERIC(15, 2) NOT NULL CHECK (budget_amount > 0),
  allocated_amount NUMERIC(15, 2) DEFAULT 0 CHECK (allocated_amount >= 0),
  remaining_amount NUMERIC(15, 2) GENERATED ALWAYS AS (budget_amount - allocated_amount) STORED,
  budget_category VARCHAR(100) NOT NULL,
  approval_status VARCHAR(50) DEFAULT 'pending',
  approved_by INTEGER REFERENCES public.employee_records(employee_id),
  approval_date TIMESTAMP WITH TIME ZONE,
  notes TEXT,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(division_id, fiscal_year, budget_category)
);

CREATE TABLE public.role_definitions (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  permission_level INTEGER NOT NULL CHECK (permission_level BETWEEN 1 AND 10),
  can_view_financial_reports BOOLEAN DEFAULT FALSE,
  can_modify_employee_records BOOLEAN DEFAULT FALSE,
  can_approve_budgets BOOLEAN DEFAULT FALSE,
  can_manage_users BOOLEAN DEFAULT FALSE,
  can_view_audit_logs BOOLEAN DEFAULT FALSE,
  can_export_data BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE public.user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES public.employee_records(employee_id),
  role_id INTEGER NOT NULL REFERENCES public.role_definitions(role_id),
  division_id INTEGER REFERENCES public.company_divisions(division_id),
  permission_start_date DATE NOT NULL DEFAULT CURRENT_DATE,
  permission_end_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  assigned_by INTEGER REFERENCES public.employee_records(employee_id),
  assignment_reason VARCHAR(255),
  created_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, role_id, division_id)
);

CREATE TABLE public.audit_logs (
  audit_id SERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  performed_by INTEGER REFERENCES public.employee_records(employee_id),
  old_values JSON,
  new_values JSON,
  ip_address VARCHAR(45),
  user_agent TEXT,
  action_timestamp TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT CURRENT_TIMESTAMP,
  query_hash VARCHAR(64),
  affected_rows INTEGER DEFAULT 1,
  transaction_id BIGINT,
  session_id VARCHAR(255)
);

CREATE INDEX idx_employee_division ON public.employee_records(division_id);
CREATE INDEX idx_employee_status ON public.employee_records(employment_status);
CREATE INDEX idx_budget_division_year ON public.department_budgets(division_id, fiscal_year);
CREATE INDEX idx_user_perms_employee ON public.user_permissions(employee_id);
CREATE INDEX idx_user_perms_role ON public.user_permissions(role_id);
CREATE INDEX idx_audit_timestamp ON public.audit_logs(action_timestamp);
CREATE INDEX idx_audit_table_record ON public.audit_logs(table_name, record_id);
CREATE INDEX idx_audit_performed_by ON public.audit_logs(performed_by);

GRANT CONNECT ON DATABASE postgres TO migration_admin;
GRANT CONNECT ON DATABASE postgres TO data_analyst;
GRANT CONNECT ON DATABASE postgres TO finance_officer;
GRANT CONNECT ON DATABASE postgres TO hr_specialist;

GRANT USAGE ON SCHEMA public TO migration_admin;
GRANT USAGE ON SCHEMA public TO data_analyst;
GRANT USAGE ON SCHEMA public TO finance_officer;
GRANT USAGE ON SCHEMA public TO hr_specialist;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON public.company_divisions TO data_analyst;
GRANT SELECT ON public.employee_records TO data_analyst;
GRANT SELECT ON public.department_budgets TO data_analyst;
GRANT SELECT ON public.audit_logs TO data_analyst;

GRANT SELECT, INSERT, UPDATE ON public.department_budgets TO finance_officer;
GRANT SELECT ON public.company_divisions TO finance_officer;
GRANT SELECT ON public.employee_records TO finance_officer;
GRANT SELECT, INSERT, UPDATE ON public.audit_logs TO finance_officer;

GRANT SELECT, INSERT, UPDATE ON public.employee_records TO hr_specialist;
GRANT SELECT ON public.company_divisions TO hr_specialist;
GRANT SELECT ON public.role_definitions TO hr_specialist;
GRANT SELECT, INSERT, UPDATE ON public.user_permissions TO hr_specialist;
GRANT SELECT ON public.audit_logs TO hr_specialist;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO data_analyst;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO finance_officer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO hr_specialist;

INSERT INTO public.role_definitions (role_name, role_description, permission_level, can_view_financial_reports, can_modify_employee_records, can_approve_budgets, can_manage_users, can_view_audit_logs, can_export_data) 
VALUES ('system_administrator', 'Full system access with all permissions enabled', 10, TRUE, TRUE, TRUE, TRUE, TRUE, TRUE),
       ('financial_director', 'Senior financial management with budget approval authority', 9, TRUE, FALSE, TRUE, FALSE, TRUE, TRUE),
       ('hr_director', 'Human resources management with employee record modification', 8, FALSE, TRUE, FALSE, TRUE, TRUE, FALSE),
       ('data_analyst', 'Read-only access to financial and employee data for analysis', 4, TRUE, FALSE, FALSE, FALSE, FALSE, TRUE),
       ('department_manager', 'Limited access to division-specific records and budgets', 5, TRUE, FALSE, FALSE, FALSE, FALSE, FALSE);

ALTER TABLE public.company_divisions OWNER TO migration_admin;
ALTER TABLE public.employee_records OWNER TO migration_admin;
ALTER TABLE public.department_budgets OWNER TO migration_admin;
ALTER TABLE public.role_definitions OWNER TO migration_admin;
ALTER TABLE public.user_permissions OWNER TO migration_admin;
ALTER TABLE public.audit_logs OWNER TO migration_admin;