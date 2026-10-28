DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_admin;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS app_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP USER IF EXISTS app_readonly;
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

DROP TABLE IF EXISTS public.performance_reviews CASCADE;
DROP TABLE IF EXISTS public.tasks CASCADE;
DROP TABLE IF EXISTS public.project_assignments CASCADE;
DROP TABLE IF EXISTS public.projects CASCADE;
DROP TABLE IF EXISTS public.employees CASCADE;
DROP TABLE IF EXISTS public.departments CASCADE;
DROP TABLE IF EXISTS public.organizations CASCADE;

CREATE TABLE public.organizations (
  organization_id BIGSERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_description TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  contact_email VARCHAR(255),
  contact_phone VARCHAR(20),
  CONSTRAINT org_email_format CHECK (contact_email ~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$' OR contact_email IS NULL)
);

CREATE TABLE public.departments (
  department_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES public.organizations(organization_id),
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) UNIQUE NOT NULL,
  budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
  manager_id BIGINT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_operational BOOLEAN DEFAULT TRUE,
  CONSTRAINT positive_budget CHECK (budget_allocation >= 0)
);

CREATE TABLE public.employees (
  employee_id BIGSERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  organization_id BIGINT NOT NULL REFERENCES public.organizations(organization_id),
  department_id BIGINT NOT NULL REFERENCES public.departments(department_id),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2),
  job_title VARCHAR(150),
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_email CHECK (email_address ~ '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'),
  CONSTRAINT positive_salary CHECK (salary > 0 OR salary IS NULL),
  CONSTRAINT valid_status CHECK (employment_status IN ('ACTIVE', 'INACTIVE', 'ON_LEAVE', 'TERMINATED'))
);

CREATE TABLE public.projects (
  project_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES public.organizations(organization_id),
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  start_date DATE NOT NULL,
  estimated_end_date DATE,
  actual_end_date DATE,
  budget NUMERIC(15, 2) DEFAULT 0.00,
  status VARCHAR(50) DEFAULT 'PLANNING',
  priority_level VARCHAR(50) DEFAULT 'MEDIUM',
  lead_employee_id BIGINT REFERENCES public.employees(employee_id),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT positive_budget_projects CHECK (budget >= 0),
  CONSTRAINT valid_project_status CHECK (status IN ('PLANNING', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED')),
  CONSTRAINT valid_priority CHECK (priority_level IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
  CONSTRAINT date_logic CHECK (estimated_end_date >= start_date),
  CONSTRAINT completion_date_logic CHECK (actual_end_date >= start_date OR actual_end_date IS NULL)
);

CREATE TABLE public.project_assignments (
  assignment_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES public.projects(project_id),
  employee_id BIGINT NOT NULL REFERENCES public.employees(employee_id),
  role_on_project VARCHAR(100),
  allocation_percentage NUMERIC(5, 2) DEFAULT 100.00,
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_allocation CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
  CONSTRAINT assignment_date_logic CHECK (assignment_end_date >= assignment_start_date OR assignment_end_date IS NULL),
  UNIQUE(project_id, employee_id)
);

CREATE TABLE public.tasks (
  task_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES public.projects(project_id),
  task_name VARCHAR(255) NOT NULL,
  task_description TEXT,
  assigned_to_employee_id BIGINT REFERENCES public.employees(employee_id),
  priority VARCHAR(50) DEFAULT 'MEDIUM',
  status VARCHAR(50) DEFAULT 'TODO',
  estimated_hours NUMERIC(8, 2),
  actual_hours NUMERIC(8, 2),
  due_date DATE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT positive_estimated_hours CHECK (estimated_hours > 0 OR estimated_hours IS NULL),
  CONSTRAINT positive_actual_hours CHECK (actual_hours >= 0 OR actual_hours IS NULL),
  CONSTRAINT valid_task_priority CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
  CONSTRAINT valid_task_status CHECK (status IN ('TODO', 'IN_PROGRESS', 'IN_REVIEW', 'COMPLETED', 'BLOCKED'))
);

CREATE TABLE public.performance_reviews (
  review_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES public.employees(employee_id),
  reviewer_employee_id BIGINT NOT NULL REFERENCES public.employees(employee_id),
  review_period_start DATE NOT NULL,
  review_period_end DATE NOT NULL,
  overall_rating NUMERIC(3, 1),
  communication_rating NUMERIC(3, 1),
  technical_skills_rating NUMERIC(3, 1),
  teamwork_rating NUMERIC(3, 1),
  comments TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT valid_rating CHECK (overall_rating >= 1 AND overall_rating <= 5),
  CONSTRAINT valid_communication_rating CHECK (communication_rating >= 1 AND communication_rating <= 5 OR communication_rating IS NULL),
  CONSTRAINT valid_technical_rating CHECK (technical_skills_rating >= 1 AND technical_skills_rating <= 5 OR technical_skills_rating IS NULL),
  CONSTRAINT valid_teamwork_rating CHECK (teamwork_rating >= 1 AND teamwork_rating <= 5 OR teamwork_rating IS NULL),
  CONSTRAINT review_period_logic CHECK (review_period_end >= review_period_start)
);

ALTER TABLE public.departments ADD CONSTRAINT fk_departments_manager_id FOREIGN KEY (manager_id) REFERENCES public.employees(employee_id);

GRANT CONNECT ON DATABASE complex_migration_db TO app_admin;
GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO app_readonly;

GRANT ALL PRIVILEGES ON SCHEMA public TO app_admin;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;

GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO app_readonly;

CREATE INDEX idx_organizations_is_active ON public.organizations(is_active);
CREATE INDEX idx_organizations_created_at ON public.organizations(created_at);
CREATE INDEX idx_departments_organization_id ON public.departments(organization_id);
CREATE INDEX idx_departments_department_code ON public.departments(department_code);
CREATE INDEX idx_employees_organization_id ON public.employees(organization_id);
CREATE INDEX idx_employees_department_id ON public.employees(department_id);
CREATE INDEX idx_employees_email_address ON public.employees(email_address);
CREATE INDEX idx_employees_hire_date ON public.employees(hire_date);
CREATE INDEX idx_employees_employment_status ON public.employees(employment_status);
CREATE INDEX idx_projects_organization_id ON public.projects(organization_id);
CREATE INDEX idx_projects_status ON public.projects(status);
CREATE INDEX idx_projects_priority_level ON public.projects(priority_level);
CREATE INDEX idx_projects_lead_employee_id ON public.projects(lead_employee_id);
CREATE INDEX idx_projects_created_at ON public.projects(created_at);
CREATE INDEX idx_project_assignments_project_id ON public.project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON public.project_assignments(employee_id);
CREATE INDEX idx_tasks_project_id ON public.tasks(project_id);
CREATE INDEX idx_tasks_assigned_to_employee_id ON public.tasks(assigned_to_employee_id);
CREATE INDEX idx_tasks_status ON public.tasks(status);
CREATE INDEX idx_tasks_priority ON public.tasks(priority);
CREATE INDEX idx_performance_reviews_employee_id ON public.performance_reviews(employee_id);
CREATE INDEX idx_performance_reviews_reviewer_employee_id ON public.performance_reviews(reviewer_employee_id);