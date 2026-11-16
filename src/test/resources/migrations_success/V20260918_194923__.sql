DROP TABLE IF EXISTS public.audit_logs CASCADE;
DROP TABLE IF EXISTS public.user_roles CASCADE;
DROP TABLE IF EXISTS public.permissions CASCADE;
DROP TABLE IF EXISTS public.role_permissions CASCADE;
DROP TABLE IF EXISTS public.departments CASCADE;
DROP TABLE IF EXISTS public.employees CASCADE;
DROP TABLE IF EXISTS public.projects CASCADE;
DROP TABLE IF EXISTS public.project_assignments CASCADE;
DROP TABLE IF EXISTS public.task_comments CASCADE;
DROP TABLE IF EXISTS public.tasks CASCADE;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE public.departments (
  department_id SERIAL PRIMARY KEY,
  department_name VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT true
);
CREATE TABLE public.employees (
  employee_id SERIAL PRIMARY KEY,
  department_id INTEGER NOT NULL REFERENCES public.departments(department_id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2) CHECK (salary > 0),
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.projects (
  project_id SERIAL PRIMARY KEY,
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  start_date DATE NOT NULL,
  end_date DATE,
  budget_amount NUMERIC(15, 2) CHECK (budget_amount >= 0),
  project_status VARCHAR(50) DEFAULT 'PLANNING',
  manager_employee_id INTEGER NOT NULL REFERENCES public.employees(employee_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.tasks (
  task_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES public.projects(project_id),
  task_title VARCHAR(255) NOT NULL,
  task_description TEXT,
  assigned_to_employee_id INTEGER REFERENCES public.employees(employee_id),
  task_status VARCHAR(50) DEFAULT 'TODO',
  priority_level VARCHAR(20) DEFAULT 'MEDIUM',
  due_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  completion_percentage NUMERIC(5, 2) CHECK (completion_percentage >= 0 AND completion_percentage <= 100)
);
CREATE TABLE public.project_assignments (
  assignment_id SERIAL PRIMARY KEY,
  project_id INTEGER NOT NULL REFERENCES public.projects(project_id),
  employee_id INTEGER NOT NULL REFERENCES public.employees(employee_id),
  assignment_role VARCHAR(100) NOT NULL,
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  allocation_percentage NUMERIC(5, 2) CHECK (allocation_percentage > 0 AND allocation_percentage <= 100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);
CREATE TABLE public.task_comments (
  comment_id SERIAL PRIMARY KEY,
  task_id INTEGER NOT NULL REFERENCES public.tasks(task_id),
  employee_id INTEGER NOT NULL REFERENCES public.employees(employee_id),
  comment_text TEXT NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.permissions (
  permission_id SERIAL PRIMARY KEY,
  permission_name VARCHAR(100) NOT NULL UNIQUE,
  permission_description TEXT,
  resource_type VARCHAR(50) NOT NULL,
  action_type VARCHAR(50) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.user_roles (
  role_id SERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL UNIQUE,
  role_description TEXT,
  is_system_role BOOLEAN DEFAULT false,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE public.role_permissions (
  role_permission_id SERIAL PRIMARY KEY,
  role_id INTEGER NOT NULL REFERENCES public.user_roles(role_id),
  permission_id INTEGER NOT NULL REFERENCES public.permissions(permission_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(role_id, permission_id)
);
CREATE TABLE public.audit_logs (
  audit_id SERIAL PRIMARY KEY,
  action_type VARCHAR(50) NOT NULL,
  table_name VARCHAR(100) NOT NULL,
  record_id INTEGER NOT NULL,
  changed_by_employee_id INTEGER REFERENCES public.employees(employee_id),
  changed_values JSON,
  action_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45)
);
CREATE INDEX idx_employees_department_id ON public.employees(department_id);
CREATE INDEX idx_employees_email ON public.employees(email_address);
CREATE INDEX idx_projects_manager_id ON public.projects(manager_employee_id);
CREATE INDEX idx_tasks_project_id ON public.tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON public.tasks(assigned_to_employee_id);
CREATE INDEX idx_project_assignments_employee_id ON public.project_assignments(employee_id);
CREATE INDEX idx_task_comments_task_id ON public.task_comments(task_id);
CREATE INDEX idx_audit_logs_table_record ON public.audit_logs(table_name, record_id);
CREATE INDEX idx_audit_logs_timestamp ON public.audit_logs(action_timestamp);
CREATE INDEX idx_role_permissions_role_id ON public.role_permissions(role_id);
INSERT INTO public.permissions (permission_name, permission_description, resource_type, action_type)
VALUES
  ('VIEW_EMPLOYEES', 'Permission to view employee records', 'EMPLOYEE', 'READ'),
  ('EDIT_EMPLOYEES', 'Permission to edit employee records', 'EMPLOYEE', 'UPDATE'),
  ('DELETE_EMPLOYEES', 'Permission to delete employee records', 'EMPLOYEE', 'DELETE'),
  ('VIEW_PROJECTS', 'Permission to view projects', 'PROJECT', 'READ'),
  ('EDIT_PROJECTS', 'Permission to edit projects', 'PROJECT', 'UPDATE'),
  ('DELETE_PROJECTS', 'Permission to delete projects', 'PROJECT', 'DELETE'),
  ('VIEW_TASKS', 'Permission to view tasks', 'TASK', 'READ'),
  ('EDIT_TASKS', 'Permission to edit tasks', 'TASK', 'UPDATE'),
  ('DELETE_TASKS', 'Permission to delete tasks', 'TASK', 'DELETE'),
  ('VIEW_AUDIT_LOGS', 'Permission to view audit logs', 'AUDIT_LOG', 'READ');
INSERT INTO public.user_roles (role_name, role_description, is_system_role)
VALUES
  ('ADMINISTRATOR', 'Full system access with all permissions', true),
  ('PROJECT_MANAGER', 'Can manage projects and assigned tasks', false),
  ('EMPLOYEE', 'Standard employee with limited view access', false),
  ('AUDITOR', 'Can view audit logs and reports', false);
INSERT INTO public.role_permissions (role_id, permission_id)
SELECT ur.role_id, p.permission_id
FROM public.user_roles ur, public.permissions p
WHERE ur.role_name = 'ADMINISTRATOR';
INSERT INTO public.role_permissions (role_id, permission_id)
SELECT ur.role_id, p.permission_id
FROM public.user_roles ur, public.permissions p
WHERE ur.role_name = 'PROJECT_MANAGER'
  AND p.permission_name IN ('VIEW_EMPLOYEES', 'VIEW_PROJECTS', 'EDIT_PROJECTS', 'VIEW_TASKS', 'EDIT_TASKS');
INSERT INTO public.role_permissions (role_id, permission_id)
SELECT ur.role_id, p.permission_id
FROM public.user_roles ur, public.permissions p
WHERE ur.role_name = 'EMPLOYEE'
  AND p.permission_name IN ('VIEW_EMPLOYEES', 'VIEW_PROJECTS', 'VIEW_TASKS');
INSERT INTO public.role_permissions (role_id, permission_id)
SELECT ur.role_id, p.permission_id
FROM public.user_roles ur, public.permissions p
WHERE ur.role_name = 'AUDITOR'
  AND p.permission_name = 'VIEW_AUDIT_LOGS';
GRANT CONNECT ON DATABASE postgres TO app_user;
GRANT CONNECT ON DATABASE postgres TO readonly_user;
GRANT CONNECT ON DATABASE postgres TO admin_user;
GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO admin_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO readonly_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO admin_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE ON TABLES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT ON TABLES TO readonly_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL PRIVILEGES ON TABLES TO admin_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE, SELECT ON SEQUENCES TO app_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE, SELECT ON SEQUENCES TO readonly_user;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT ALL PRIVILEGES ON SEQUENCES TO admin_user;