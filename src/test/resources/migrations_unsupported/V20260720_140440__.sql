DROP USER IF EXISTS migration_user_admin;
DROP USER IF EXISTS migration_user_readonly;
DROP USER IF EXISTS migration_user_developer;
CREATE USER migration_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_user_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_user_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE SCHEMA IF NOT EXISTS public;
DROP TABLE IF EXISTS public.audit_logs;
DROP TABLE IF EXISTS public.leave_requests;
DROP TABLE IF EXISTS public.salary_records;
DROP TABLE IF EXISTS public.performance_reviews;
DROP TABLE IF EXISTS public.employee_skills;
DROP TABLE IF EXISTS public.project_assignments;
DROP TABLE IF EXISTS public.projects;
DROP TABLE IF EXISTS public.employees;
DROP TABLE IF EXISTS public.departments;
DROP TABLE IF EXISTS public.skill_categories;
DROP TABLE IF EXISTS public.organizations;
CREATE TABLE public.organizations (
  organization_id BIGSERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_code VARCHAR(50) NOT NULL UNIQUE,
  headquarters_location VARCHAR(255),
  founded_year INTEGER CHECK (founded_year > 1900 AND founded_year <= EXTRACT(YEAR FROM CURRENT_DATE)),
  total_employees INTEGER DEFAULT 0,
  industry_type VARCHAR(100),
  website_url VARCHAR(500),
  contact_email VARCHAR(255),
  phone_number VARCHAR(20),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.departments (
  department_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES public.organizations(organization_id) ON DELETE RESTRICT,
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) NOT NULL,
  department_head_id BIGINT,
  budget_allocation NUMERIC(15,2) DEFAULT 0.00,
  location VARCHAR(255),
  description TEXT,
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(organization_id, department_code)
);
CREATE TABLE public.skill_categories (
  skill_category_id BIGSERIAL PRIMARY KEY,
  category_name VARCHAR(100) NOT NULL UNIQUE,
  category_description TEXT,
  parent_category_id BIGINT REFERENCES public.skill_categories(skill_category_id) ON DELETE RESTRICT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.employees (
  employee_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES public.organizations(organization_id) ON DELETE RESTRICT,
  department_id BIGINT NOT NULL REFERENCES public.departments(department_id) ON DELETE RESTRICT,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  date_of_birth DATE,
  hire_date DATE NOT NULL,
  employment_status VARCHAR(50) DEFAULT 'ACTIVE' CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'ON_LEAVE', 'TERMINATED', 'RETIRED')),
  job_title VARCHAR(150) NOT NULL,
  job_level VARCHAR(50),
  manager_id BIGINT REFERENCES public.employees(employee_id),
  salary NUMERIC(12,2),
  currency_code VARCHAR(3) DEFAULT 'USD',
  work_location VARCHAR(255),
  is_remote BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.projects (
  project_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES public.organizations(organization_id) ON DELETE RESTRICT,
  department_id BIGINT REFERENCES public.departments(department_id) ON DELETE RESTRICT,
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(50) NOT NULL,
  project_description TEXT,
  project_status VARCHAR(50) DEFAULT 'PLANNING' CHECK (project_status IN ('PLANNING', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED')),
  start_date DATE NOT NULL,
  expected_end_date DATE,
  actual_end_date DATE,
  budget NUMERIC(15,2),
  project_manager_id BIGINT REFERENCES public.employees(employee_id),
  client_name VARCHAR(255),
  priority_level VARCHAR(50) CHECK (priority_level IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(organization_id, project_code)
);
CREATE TABLE public.project_assignments (
  assignment_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES public.projects(project_id) ON DELETE RESTRICT,
  employee_id BIGINT NOT NULL REFERENCES public.employees(employee_id) ON DELETE RESTRICT,
  assignment_role VARCHAR(100) NOT NULL,
  allocation_percentage NUMERIC(5,2) DEFAULT 100.00 CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
  start_date DATE NOT NULL,
  end_date DATE,
  is_lead BOOLEAN DEFAULT FALSE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);
CREATE TABLE public.employee_skills (
  skill_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES public.employees(employee_id) ON DELETE RESTRICT,
  skill_category_id BIGINT NOT NULL REFERENCES public.skill_categories(skill_category_id) ON DELETE RESTRICT,
  skill_name VARCHAR(150) NOT NULL,
  proficiency_level VARCHAR(50) DEFAULT 'INTERMEDIATE' CHECK (proficiency_level IN ('BEGINNER', 'INTERMEDIATE', 'ADVANCED', 'EXPERT')),
  years_of_experience NUMERIC(5,2) DEFAULT 0,
  last_used_date DATE,
  certification_expiry_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, skill_name)
);
CREATE TABLE public.performance_reviews (
  review_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES public.employees(employee_id) ON DELETE RESTRICT,
  reviewer_id BIGINT NOT NULL REFERENCES public.employees(employee_id) ON DELETE RESTRICT,
  review_period_start DATE NOT NULL,
  review_period_end DATE NOT NULL,
  overall_rating NUMERIC(3,1) CHECK (overall_rating >= 1.0 AND overall_rating <= 5.0),
  technical_skills_rating NUMERIC(3,1) CHECK (technical_skills_rating >= 1.0 AND technical_skills_rating <= 5.0),
  communication_rating NUMERIC(3,1) CHECK (communication_rating >= 1.0 AND communication_rating <= 5.0),
  teamwork_rating NUMERIC(3,1) CHECK (teamwork_rating >= 1.0 AND teamwork_rating <= 5.0),
  leadership_rating NUMERIC(3,1) CHECK (leadership_rating >= 1.0 AND leadership_rating <= 5.0),
  review_comments TEXT,
  recommendations TEXT,
  review_status VARCHAR(50) DEFAULT 'DRAFT' CHECK (review_status IN ('DRAFT', 'SUBMITTED', 'APPROVED', 'ARCHIVED')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.salary_records (
  salary_record_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES public.employees(employee_id) ON DELETE RESTRICT,
  salary_amount NUMERIC(12,2) NOT NULL,
  effective_date DATE NOT NULL,
  currency_code VARCHAR(3) DEFAULT 'USD',
  salary_type VARCHAR(50) CHECK (salary_type IN ('MONTHLY', 'ANNUAL', 'HOURLY', 'CONTRACT')),
  change_reason VARCHAR(200),
  approved_by BIGINT REFERENCES public.employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.leave_requests (
  leave_request_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES public.employees(employee_id) ON DELETE RESTRICT,
  leave_type VARCHAR(50) NOT NULL CHECK (leave_type IN ('ANNUAL', 'SICK', 'PERSONAL', 'MATERNITY', 'PATERNITY', 'UNPAID', 'OTHER')),
  start_date DATE NOT NULL,
  end_date DATE NOT NULL,
  number_of_days NUMERIC(5,1),
  reason_description TEXT,
  approval_status VARCHAR(50) DEFAULT 'PENDING' CHECK (approval_status IN ('PENDING', 'APPROVED', 'REJECTED', 'CANCELLED')),
  approved_by BIGINT REFERENCES public.employees(employee_id),
  approval_date TIMESTAMP,
  rejection_reason TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.audit_logs (
  audit_log_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(100) NOT NULL,
  record_id BIGINT NOT NULL,
  action_type VARCHAR(50) NOT NULL CHECK (action_type IN ('INSERT', 'UPDATE', 'DELETE')),
  old_values JSON,
  new_values JSON,
  changed_by BIGINT REFERENCES public.employees(employee_id),
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255)
);
CREATE INDEX idx_organizations_code ON public.organizations(organization_code);
CREATE INDEX idx_organizations_industry ON public.organizations(industry_type);
CREATE INDEX idx_departments_org ON public.departments(organization_id);
CREATE INDEX idx_departments_active ON public.departments(is_active) WHERE is_active = TRUE;
CREATE INDEX idx_employees_org ON public.employees(organization_id);
CREATE INDEX idx_employees_dept ON public.employees(department_id);
CREATE INDEX idx_employees_email ON public.employees(email_address);
CREATE INDEX idx_employees_status ON public.employees(employment_status);
CREATE INDEX idx_employees_hire_date ON public.employees(hire_date);
CREATE INDEX idx_employees_manager ON public.employees(manager_id);
CREATE INDEX idx_projects_org ON public.projects(organization_id);
CREATE INDEX idx_projects_status ON public.projects(project_status);
CREATE INDEX idx_projects_manager ON public.projects(project_manager_id);
CREATE INDEX idx_project_assignments_project ON public.project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee ON public.project_assignments(employee_id);
CREATE INDEX idx_employee_skills_employee ON public.employee_skills(employee_id);
CREATE INDEX idx_employee_skills_category ON public.employee_skills(skill_category_id);
CREATE INDEX idx_performance_reviews_employee ON public.performance_reviews(employee_id);
CREATE INDEX idx_performance_reviews_reviewer ON public.performance_reviews(reviewer_id);
CREATE INDEX idx_performance_reviews_status ON public.performance_reviews(review_status);
CREATE INDEX idx_salary_records_employee ON public.salary_records(employee_id);
CREATE INDEX idx_salary_records_date ON public.salary_records(effective_date);
CREATE INDEX idx_leave_requests_employee ON public.leave_requests(employee_id);
CREATE INDEX idx_leave_requests_status ON public.leave_requests(approval_status);
CREATE INDEX idx_leave_requests_dates ON public.leave_requests(start_date, end_date);
CREATE INDEX idx_audit_logs_table ON public.audit_logs(table_name);
CREATE INDEX idx_audit_logs_timestamp ON public.audit_logs(change_timestamp);
CREATE INDEX idx_audit_logs_user ON public.audit_logs(changed_by);
GRANT USAGE ON SCHEMA public TO migration_user_admin, migration_user_readonly, migration_user_developer;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_user_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_user_readonly;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_user_readonly;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO migration_user_developer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_user_developer;
REVOKE DELETE ON ALL TABLES IN SCHEMA public FROM migration_user_developer;