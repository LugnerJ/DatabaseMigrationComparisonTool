DROP DATABASE IF EXISTS complex_migration_db;
CREATE DATABASE complex_migration_db;

DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS admin_user;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SCHEMA IF NOT EXISTS public;

CREATE TABLE IF NOT EXISTS public.organizations (
  organization_id BIGSERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_description TEXT,
  registration_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  country_code VARCHAR(2),
  region VARCHAR(100),
  contact_email VARCHAR(255),
  contact_phone VARCHAR(20),
  website_url VARCHAR(500),
  employee_count INTEGER,
  annual_revenue NUMERIC(15,2),
  industry_sector VARCHAR(100),
  company_registration_number VARCHAR(100) UNIQUE
);

CREATE TABLE IF NOT EXISTS public.users (
  user_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES public.organizations(organization_id),
  username VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  first_name VARCHAR(100),
  last_name VARCHAR(100),
  middle_name VARCHAR(100),
  phone_number VARCHAR(20),
  user_role VARCHAR(50) DEFAULT 'user',
  account_status VARCHAR(20) DEFAULT 'active',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_login TIMESTAMP,
  login_attempt_count INTEGER DEFAULT 0,
  account_locked_until TIMESTAMP,
  preferred_language VARCHAR(10) DEFAULT 'en',
  timezone VARCHAR(50) DEFAULT 'UTC',
  two_factor_enabled BOOLEAN DEFAULT FALSE,
  profile_picture_url VARCHAR(500),
  bio_text TEXT,
  department VARCHAR(100),
  job_title VARCHAR(100),
  manager_id BIGINT REFERENCES public.users(user_id),
  UNIQUE(organization_id, username)
);

CREATE TABLE IF NOT EXISTS public.projects (
  project_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES public.organizations(organization_id),
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  project_status VARCHAR(50) DEFAULT 'planning',
  start_date DATE,
  end_date DATE,
  expected_budget NUMERIC(15,2),
  actual_budget NUMERIC(15,2),
  project_owner_id BIGINT NOT NULL REFERENCES public.users(user_id),
  created_by_id BIGINT NOT NULL REFERENCES public.users(user_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  priority_level VARCHAR(20) DEFAULT 'medium',
  risk_assessment VARCHAR(20),
  completion_percentage NUMERIC(5,2) DEFAULT 0.00,
  resource_allocation_text TEXT,
  estimated_effort_hours NUMERIC(10,2),
  actual_effort_hours NUMERIC(10,2)
);

CREATE TABLE IF NOT EXISTS public.project_members (
  project_member_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES public.projects(project_id),
  user_id BIGINT NOT NULL REFERENCES public.users(user_id),
  role_on_project VARCHAR(50),
  allocation_percentage NUMERIC(5,2) DEFAULT 100.00,
  start_date DATE DEFAULT CURRENT_DATE,
  end_date DATE,
  contribution_hours NUMERIC(10,2) DEFAULT 0.00,
  assignment_notes TEXT,
  is_lead BOOLEAN DEFAULT FALSE,
  approval_status VARCHAR(20) DEFAULT 'pending',
  UNIQUE(project_id, user_id)
);

CREATE TABLE IF NOT EXISTS public.tasks (
  task_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES public.projects(project_id),
  task_name VARCHAR(255) NOT NULL,
  task_description TEXT,
  task_status VARCHAR(50) DEFAULT 'todo',
  priority_level VARCHAR(20) DEFAULT 'medium',
  assigned_to_user_id BIGINT REFERENCES public.users(user_id),
  created_by_user_id BIGINT NOT NULL REFERENCES public.users(user_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  start_date DATE,
  due_date DATE,
  completion_date DATE,
  estimated_hours NUMERIC(10,2),
  actual_hours NUMERIC(10,2),
  dependencies_text TEXT,
  acceptance_criteria TEXT,
  subtask_count INTEGER DEFAULT 0,
  completed_subtasks INTEGER DEFAULT 0
);

CREATE TABLE IF NOT EXISTS public.audit_logs (
  audit_log_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES public.organizations(organization_id),
  user_id BIGINT REFERENCES public.users(user_id),
  action_type VARCHAR(100) NOT NULL,
  entity_type VARCHAR(100),
  entity_id BIGINT,
  old_values TEXT,
  new_values TEXT,
  timestamp_of_action TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(45),
  user_agent_string TEXT,
  session_id VARCHAR(255),
  is_sensitive_action BOOLEAN DEFAULT FALSE,
  impact_assessment VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS public.permissions (
  permission_id BIGSERIAL PRIMARY KEY,
  permission_name VARCHAR(100) NOT NULL UNIQUE,
  permission_description TEXT,
  resource_type VARCHAR(100),
  action_type VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS public.role_permissions (
  role_permission_id BIGSERIAL PRIMARY KEY,
  role_name VARCHAR(100) NOT NULL,
  permission_id BIGINT NOT NULL REFERENCES public.permissions(permission_id),
  organization_id BIGINT NOT NULL REFERENCES public.organizations(organization_id),
  granted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  granted_by_user_id BIGINT REFERENCES public.users(user_id),
  UNIQUE(role_name, permission_id, organization_id)
);

CREATE TABLE IF NOT EXISTS public.activity_logs (
  activity_log_id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES public.users(user_id),
  activity_description TEXT NOT NULL,
  activity_type VARCHAR(100),
  related_entity_type VARCHAR(100),
  related_entity_id BIGINT,
  activity_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  duration_seconds INTEGER,
  success_flag BOOLEAN DEFAULT TRUE,
  error_message TEXT,
  metadata_text TEXT
);

CREATE INDEX IF NOT EXISTS idx_organizations_active ON public.organizations(is_active) WHERE is_active = TRUE;
CREATE INDEX IF NOT EXISTS idx_users_organization ON public.users(organization_id);
CREATE INDEX IF NOT EXISTS idx_users_email ON public.users(email_address);
CREATE INDEX IF NOT EXISTS idx_users_role ON public.users(user_role);
CREATE INDEX IF NOT EXISTS idx_users_status ON public.users(account_status);
CREATE INDEX IF NOT EXISTS idx_projects_organization ON public.projects(organization_id);
CREATE INDEX IF NOT EXISTS idx_projects_owner ON public.projects(project_owner_id);
CREATE INDEX IF NOT EXISTS idx_projects_status ON public.projects(project_status);
CREATE INDEX IF NOT EXISTS idx_project_members_project ON public.project_members(project_id);
CREATE INDEX IF NOT EXISTS idx_project_members_user ON public.project_members(user_id);
CREATE INDEX IF NOT EXISTS idx_tasks_project ON public.tasks(project_id);
CREATE INDEX IF NOT EXISTS idx_tasks_assigned_user ON public.tasks(assigned_to_user_id);
CREATE INDEX IF NOT EXISTS idx_tasks_status ON public.tasks(task_status);
CREATE INDEX IF NOT EXISTS idx_tasks_due_date ON public.tasks(due_date);
CREATE INDEX IF NOT EXISTS idx_audit_logs_organization ON public.audit_logs(organization_id);
CREATE INDEX IF NOT EXISTS idx_audit_logs_user ON public.audit_logs(user_id);
CREATE INDEX IF NOT EXISTS idx_audit_logs_timestamp ON public.audit_logs(timestamp_of_action);
CREATE INDEX IF NOT EXISTS idx_audit_logs_entity ON public.audit_logs(entity_type, entity_id);
CREATE INDEX IF NOT EXISTS idx_activity_logs_user ON public.activity_logs(user_id);
CREATE INDEX IF NOT EXISTS idx_activity_logs_timestamp ON public.activity_logs(activity_timestamp);
CREATE INDEX IF NOT EXISTS idx_activity_logs_type ON public.activity_logs(activity_type);

GRANT USAGE ON SCHEMA public TO app_user;
GRANT USAGE ON SCHEMA public TO readonly_user;
GRANT USAGE ON SCHEMA public TO admin_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO readonly_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;

INSERT INTO public.organizations (organization_name, organization_description, country_code, region, contact_email, industry_sector) VALUES ('TechCorp International', 'Leading technology innovation company specializing in cloud solutions and digital transformation services for enterprises globally', 'US', 'North America', 'contact@techcorp.com', 'Information Technology');
INSERT INTO public.organizations (organization_name, organization_description, country_code, region, contact_email, industry_sector) VALUES ('GlobalFinance Solutions', 'Premier financial services organization providing comprehensive investment banking and wealth management services across multiple continents', 'UK', 'Europe', 'info@globalfinance.com', 'Financial Services');
INSERT INTO public.organizations (organization_name, organization_description, country_code, region, contact_email, industry_sector) VALUES ('InnovateLab Research', 'Advanced research and development facility focused on cutting-edge scientific breakthroughs in biotechnology and pharmaceutical development', 'DE', 'Europe', 'research@innovatelab.com', 'Pharmaceuticals')