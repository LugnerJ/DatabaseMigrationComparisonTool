DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS app_readonly;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT CONNECT ON DATABASE complex_migration_db TO app_admin;
GRANT CONNECT ON DATABASE complex_migration_db TO app_user;
GRANT CONNECT ON DATABASE complex_migration_db TO app_readonly;
DROP TABLE IF EXISTS public.audit_logs;
DROP TABLE IF EXISTS public.user_permissions;
DROP TABLE IF EXISTS public.role_assignments;
DROP TABLE IF EXISTS public.system_configurations;
DROP TABLE IF EXISTS public.department_budgets;
DROP TABLE IF EXISTS public.employee_performance_reviews;
DROP TABLE IF EXISTS public.project_milestones;
DROP TABLE IF EXISTS public.task_assignments;
DROP TABLE IF EXISTS public.departments;
DROP TABLE IF EXISTS public.projects;
DROP TABLE IF EXISTS public.employees;
CREATE TABLE public.employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) UNIQUE NOT NULL,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  employment_status VARCHAR(50),
  base_salary NUMERIC(12, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(150) NOT NULL UNIQUE,
  department_description TEXT,
  manager_id INTEGER REFERENCES public.employees(employee_id),
  budget_allocation NUMERIC(15, 2),
  location VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(200) NOT NULL,
  project_description TEXT NOT NULL,
  department_id INTEGER NOT NULL REFERENCES public.departments(department_id),
  project_start_date DATE NOT NULL,
  project_end_date DATE NOT NULL,
  project_status VARCHAR(50),
  budget_allocated NUMERIC(15, 2),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.task_assignments (
  task_assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES public.projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES public.employees(employee_id),
  task_description TEXT NOT NULL,
  task_status VARCHAR(50),
  assignment_date DATE NOT NULL,
  expected_completion_date DATE,
  actual_completion_date DATE,
  estimated_hours NUMERIC(8, 2),
  actual_hours_worked NUMERIC(8, 2),
  priority_level VARCHAR(20),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.project_milestones (
  milestone_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES public.projects(project_id),
  milestone_name VARCHAR(200) NOT NULL,
  milestone_description TEXT,
  target_completion_date DATE NOT NULL,
  actual_completion_date DATE,
  completion_percentage NUMERIC(5, 2) DEFAULT 0,
  milestone_status VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.employee_performance_reviews (
  review_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES public.employees(employee_id),
  reviewer_id INTEGER REFERENCES public.employees(employee_id),
  review_period_start DATE NOT NULL,
  review_period_end DATE NOT NULL,
  performance_score NUMERIC(5, 2),
  technical_skills_rating NUMERIC(5, 2),
  communication_skills_rating NUMERIC(5, 2),
  teamwork_rating NUMERIC(5, 2),
  leadership_rating NUMERIC(5, 2),
  review_comments TEXT,
  recommendations TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.department_budgets (
  budget_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES public.departments(department_id),
  fiscal_year INTEGER NOT NULL,
  budgeted_amount NUMERIC(15, 2),
  spent_amount NUMERIC(15, 2) DEFAULT 0,
  remaining_amount NUMERIC(15, 2),
  budget_status VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(department_id, fiscal_year)
);
CREATE TABLE public.system_configurations (
  config_id SERIAL PRIMARY KEY,
  config_key VARCHAR(255) NOT NULL UNIQUE,
  config_value TEXT NOT NULL,
  config_description TEXT,
  configuration_type VARCHAR(50),
  last_modified_by INTEGER REFERENCES public.employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.role_assignments (
  role_assignment_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES public.employees(employee_id),
  role_name VARCHAR(100) NOT NULL,
  role_description TEXT,
  assignment_date DATE NOT NULL,
  expiration_date DATE,
  is_active BOOLEAN DEFAULT TRUE,
  assigned_by INTEGER REFERENCES public.employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.user_permissions (
  permission_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES public.employees(employee_id),
  permission_name VARCHAR(150) NOT NULL,
  resource_type VARCHAR(100) NOT NULL,
  access_level VARCHAR(50),
  permission_granted_date DATE NOT NULL,
  permission_expiration_date DATE,
  granted_by INTEGER REFERENCES public.employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  employee_id INTEGER REFERENCES public.employees(employee_id),
  action_type VARCHAR(100) NOT NULL,
  table_name VARCHAR(100),
  record_id INTEGER,
  old_values TEXT,
  new_values TEXT,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  session_id VARCHAR(255)
);
CREATE INDEX idx_employees_email ON public.employees(email_address);
CREATE INDEX idx_employees_hire_date ON public.employees(hire_date);
CREATE INDEX idx_departments_manager ON public.departments(manager_id);
CREATE INDEX idx_projects_department ON public.projects(department_id);
CREATE INDEX idx_projects_status ON public.projects(project_status);
CREATE INDEX idx_task_assignments_employee ON public.task_assignments(employee_id);
CREATE INDEX idx_task_assignments_project ON public.task_assignments(project_id);
CREATE INDEX idx_task_assignments_status ON public.task_assignments(task_status);
CREATE INDEX idx_milestones_project ON public.project_milestones(project_id);
CREATE INDEX idx_reviews_employee ON public.employee_performance_reviews(employee_id);
CREATE INDEX idx_reviews_period ON public.employee_performance_reviews(review_period_start, review_period_end);
CREATE INDEX idx_budgets_department ON public.department_budgets(department_id);
CREATE INDEX idx_budgets_year ON public.department_budgets(fiscal_year);
CREATE INDEX idx_configurations_key ON public.system_configurations(config_key);
CREATE INDEX idx_role_assignments_employee ON public.role_assignments(employee_id);
CREATE INDEX idx_permissions_employee ON public.user_permissions(employee_id);
CREATE INDEX idx_audit_logs_employee ON public.audit_logs(employee_id);
CREATE INDEX idx_audit_logs_timestamp ON public.audit_logs(action_timestamp);
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_readonly;