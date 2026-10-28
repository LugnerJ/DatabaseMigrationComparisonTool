DROP TABLE IF EXISTS public.audit_log CASCADE;
DROP TABLE IF EXISTS public.user_permissions CASCADE;
DROP TABLE IF EXISTS public.role_assignments CASCADE;
DROP TABLE IF EXISTS public.departments CASCADE;
DROP TABLE IF EXISTS public.employees CASCADE;
DROP TABLE IF EXISTS public.projects CASCADE;
DROP TABLE IF EXISTS public.project_assignments CASCADE;
DROP TABLE IF EXISTS public.task_categories CASCADE;
DROP TABLE IF EXISTS public.tasks CASCADE;
DROP TABLE IF EXISTS public.task_comments CASCADE;
DROP TABLE IF EXISTS public.performance_reviews CASCADE;
DROP TABLE IF EXISTS public.salary_records CASCADE;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;
DROP USER IF EXISTS reporting_user;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE public.departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  department_code VARCHAR(10) NOT NULL UNIQUE,
  description TEXT,
  budget_allocation NUMERIC(12,2) DEFAULT 0.00,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.employees (
  employee_id SERIAL PRIMARY KEY,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_id INTEGER NOT NULL REFERENCES public.departments(department_id),
  hire_date DATE NOT NULL,
  job_title VARCHAR(150) NOT NULL,
  employment_status VARCHAR(50) NOT NULL DEFAULT 'ACTIVE',
  manager_id INTEGER REFERENCES public.employees(employee_id) ON UPDATE CASCADE,
  salary NUMERIC(10,2),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  department_id INTEGER NOT NULL REFERENCES public.departments(department_id),
  project_status VARCHAR(50) NOT NULL DEFAULT 'PLANNING',
  start_date DATE NOT NULL,
  end_date DATE,
  budget NUMERIC(12,2),
  priority_level VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES public.projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES public.employees(employee_id),
  assignment_role VARCHAR(100) NOT NULL,
  allocation_percentage NUMERIC(5,2) DEFAULT 100.00,
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);
CREATE TABLE public.task_categories (
  category_id SERIAL PRIMARY KEY,
  category_name VARCHAR(100) NOT NULL UNIQUE,
  category_description TEXT,
  color_code VARCHAR(7),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.tasks (
  task_id SERIAL PRIMARY KEY,
  task_title VARCHAR(255) NOT NULL,
  task_description TEXT,
  project_id INTEGER REFERENCES public.projects(project_id),
  category_id INTEGER REFERENCES public.task_categories(category_id),
  assigned_to INTEGER REFERENCES public.employees(employee_id),
  created_by INTEGER NOT NULL REFERENCES public.employees(employee_id),
  task_status VARCHAR(50) NOT NULL DEFAULT 'TODO',
  priority_level VARCHAR(20) NOT NULL DEFAULT 'MEDIUM',
  due_date DATE,
  estimated_hours NUMERIC(8,2),
  actual_hours NUMERIC(8,2),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.task_comments (
  comment_id SERIAL PRIMARY KEY,
  task_id INTEGER NOT NULL REFERENCES public.tasks(task_id),
  commented_by INTEGER NOT NULL REFERENCES public.employees(employee_id),
  comment_text TEXT NOT NULL,
  attachment_url VARCHAR(500),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.performance_reviews (
  review_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES public.employees(employee_id),
  reviewer_id INTEGER NOT NULL REFERENCES public.employees(employee_id),
  review_date DATE NOT NULL,
  overall_rating NUMERIC(3,2) DEFAULT 0.00,
  technical_skills_rating NUMERIC(3,2),
  communication_rating NUMERIC(3,2),
  teamwork_rating NUMERIC(3,2),
  leadership_rating NUMERIC(3,2),
  review_comments TEXT,
  recommendations TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.salary_records (
  salary_record_id SERIAL PRIMARY KEY,
  employee_id INTEGER NOT NULL REFERENCES public.employees(employee_id),
  salary_amount NUMERIC(10,2) NOT NULL,
  currency_code VARCHAR(3) DEFAULT 'USD',
  effective_from_date DATE NOT NULL,
  effective_to_date DATE,
  salary_type VARCHAR(50) NOT NULL,
  notes TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.role_assignments (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  permission_level INTEGER NOT NULL DEFAULT 1,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.user_permissions (
  permission_id SERIAL PRIMARY KEY,
  user_name VARCHAR(100) NOT NULL,
  role_id INTEGER NOT NULL REFERENCES public.role_assignments(role_id),
  resource_name VARCHAR(255) NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  granted_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  expires_date TIMESTAMP WITH TIME ZONE,
  UNIQUE(user_name, role_id, resource_name, action_type)
);
CREATE TABLE public.audit_log (
  audit_id SERIAL PRIMARY KEY,
  user_name VARCHAR(100) NOT NULL,
  action_performed VARCHAR(255) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER,
  old_values JSON,
  new_values JSON,
  action_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  session_id VARCHAR(255)
);
CREATE INDEX idx_employees_department_id ON public.employees(department_id);
CREATE INDEX idx_employees_manager_id ON public.employees(manager_id);
CREATE INDEX idx_employees_email ON public.employees(email_address);
CREATE INDEX idx_projects_department_id ON public.projects(department_id);
CREATE INDEX idx_project_assignments_project_id ON public.project_assignments(project_id);
CREATE INDEX idx_project_assignments_employee_id ON public.project_assignments(employee_id);
CREATE INDEX idx_tasks_project_id ON public.tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON public.tasks(assigned_to);
CREATE INDEX idx_tasks_created_by ON public.tasks(created_by);
CREATE INDEX idx_tasks_category_id ON public.tasks(category_id);
CREATE INDEX idx_task_comments_task_id ON public.task_comments(task_id);
CREATE INDEX idx_task_comments_commented_by ON public.task_comments(commented_by);
CREATE INDEX idx_performance_reviews_employee_id ON public.performance_reviews(employee_id);
CREATE INDEX idx_performance_reviews_reviewer_id ON public.performance_reviews(reviewer_id);
CREATE INDEX idx_salary_records_employee_id ON public.salary_records(employee_id);
CREATE INDEX idx_audit_log_user_name ON public.audit_log(user_name);
CREATE INDEX idx_audit_log_table_name ON public.audit_log(table_name);
CREATE INDEX idx_audit_log_action_timestamp ON public.audit_log(action_timestamp);
GRANT USAGE ON SCHEMA public TO migration_admin, app_user_read, app_user_write, reporting_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT SELECT ON public.audit_log, public.performance_reviews, public.salary_records, public.employees, public.departments, public.projects TO reporting_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO migration_admin, app_user_read, app_user_write, reporting_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO migration_admin;
INSERT INTO public.role_assignments (role_name, role_description, permission_level) VALUES ('ADMIN', 'System Administrator with full access to all resources', 5);
INSERT INTO public.role_assignments (role_name, role_description, permission_level) VALUES ('MANAGER', 'Manager role with access to team and project management', 3);
INSERT INTO public.role_assignments (role_name, role_description, permission_level) VALUES ('EMPLOYEE', 'Standard employee role with access to assigned tasks and projects', 2);
INSERT INTO public.role_assignments (role_name, role_description, permission_level) VALUES ('VIEWER', 'Read-only viewer role with access to reports and dashboards', 1);
INSERT INTO public.role_assignments (role_name, role_description, permission_level) VALUES ('AUDITOR', 'Auditor role with access to audit logs and system records', 4);