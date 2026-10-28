DROP DATABASE IF EXISTS migration_db;
CREATE DATABASE migration_db;
CREATE SCHEMA IF NOT EXISTS auth_schema;
CREATE SCHEMA IF NOT EXISTS business_schema;
CREATE SCHEMA IF NOT EXISTS analytics_schema;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;
DROP USER IF EXISTS readonly_user;
DROP USER IF EXISTS analytics_user;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT ALL PRIVILEGES ON DATABASE migration_db TO app_admin;
GRANT CONNECT ON DATABASE migration_db TO app_user;
GRANT CONNECT ON DATABASE migration_db TO readonly_user;
GRANT CONNECT ON DATABASE migration_db TO analytics_user;
DROP TABLE IF EXISTS auth_schema.users CASCADE;
CREATE TABLE auth_schema.users (
  user_id BIGSERIAL PRIMARY KEY,
  username VARCHAR(255) UNIQUE NOT NULL,
  email VARCHAR(255) UNIQUE NOT NULL,
  password_hash VARCHAR(512) NOT NULL,
  first_name VARCHAR(128),
  last_name VARCHAR(128),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_login TIMESTAMP,
  account_status VARCHAR(50) DEFAULT 'PENDING' CHECK (account_status IN ('PENDING', 'ACTIVE', 'SUSPENDED', 'ARCHIVED')),
  verification_token VARCHAR(512),
  token_expiry TIMESTAMP
);
DROP TABLE IF EXISTS auth_schema.roles CASCADE;
CREATE TABLE auth_schema.roles (
  role_id BIGSERIAL PRIMARY KEY,
  role_name VARCHAR(128) UNIQUE NOT NULL,
  description TEXT,
  permissions TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_system_role BOOLEAN DEFAULT FALSE
);
DROP TABLE IF EXISTS auth_schema.user_roles CASCADE;
CREATE TABLE auth_schema.user_roles (
  user_role_id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES auth_schema.users(user_id) ON DELETE CASCADE,
  role_id BIGINT NOT NULL REFERENCES auth_schema.roles(role_id) ON DELETE CASCADE,
  assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  assigned_by BIGINT REFERENCES auth_schema.users(user_id),
  UNIQUE(user_id, role_id)
);
DROP TABLE IF EXISTS business_schema.organizations CASCADE;
CREATE TABLE business_schema.organizations (
  org_id BIGSERIAL PRIMARY KEY,
  org_name VARCHAR(255) NOT NULL,
  org_code VARCHAR(50) UNIQUE NOT NULL,
  description TEXT,
  owner_id BIGINT NOT NULL REFERENCES auth_schema.users(user_id) ON DELETE CASCADE,
  industry_sector VARCHAR(128),
  country VARCHAR(100),
  postal_code VARCHAR(20),
  registration_number VARCHAR(100),
  tax_id VARCHAR(50),
  website_url VARCHAR(255),
  phone_number VARCHAR(20),
  is_active BOOLEAN DEFAULT TRUE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS business_schema.departments CASCADE;
CREATE TABLE business_schema.departments (
  dept_id BIGSERIAL PRIMARY KEY,
  org_id BIGINT NOT NULL REFERENCES business_schema.organizations(org_id) ON DELETE CASCADE,
  dept_name VARCHAR(200) NOT NULL,
  dept_code VARCHAR(50) NOT NULL,
  department_head_id BIGINT REFERENCES auth_schema.users(user_id),
  budget_allocation NUMERIC(15,2),
  cost_center_code VARCHAR(50),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(org_id, dept_code)
);
DROP TABLE IF EXISTS business_schema.employees CASCADE;
CREATE TABLE business_schema.employees (
  emp_id BIGSERIAL PRIMARY KEY,
  org_id BIGINT NOT NULL REFERENCES business_schema.organizations(org_id) ON DELETE CASCADE,
  dept_id BIGINT NOT NULL REFERENCES business_schema.departments(dept_id) ON DELETE CASCADE,
  user_id BIGINT NOT NULL REFERENCES auth_schema.users(user_id) ON DELETE CASCADE,
  employee_code VARCHAR(50) UNIQUE NOT NULL,
  job_title VARCHAR(200),
  employment_type VARCHAR(50) CHECK (employment_type IN ('FULL_TIME', 'PART_TIME', 'CONTRACT', 'TEMPORARY')),
  hire_date DATE,
  termination_date DATE,
  manager_id BIGINT REFERENCES business_schema.employees(emp_id),
  base_salary NUMERIC(12,2),
  currency_code VARCHAR(3) DEFAULT 'USD',
  is_remote BOOLEAN DEFAULT FALSE,
  office_location VARCHAR(255),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS business_schema.projects CASCADE;
CREATE TABLE business_schema.projects (
  project_id BIGSERIAL PRIMARY KEY,
  org_id BIGINT NOT NULL REFERENCES business_schema.organizations(org_id) ON DELETE CASCADE,
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(50) NOT NULL,
  description TEXT,
  project_manager_id BIGINT NOT NULL REFERENCES business_schema.employees(emp_id),
  start_date DATE NOT NULL,
  planned_end_date DATE,
  actual_end_date DATE,
  status VARCHAR(50) DEFAULT 'PLANNING' CHECK (status IN ('PLANNING', 'ACTIVE', 'ON_HOLD', 'COMPLETED', 'CANCELLED')),
  budget NUMERIC(15,2),
  actual_cost NUMERIC(15,2),
  priority VARCHAR(20) CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(org_id, project_code)
);
DROP TABLE IF EXISTS business_schema.tasks CASCADE;
CREATE TABLE business_schema.tasks (
  task_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES business_schema.projects(project_id) ON DELETE CASCADE,
  task_name VARCHAR(255) NOT NULL,
  task_description TEXT,
  assigned_to BIGINT NOT NULL REFERENCES business_schema.employees(emp_id),
  assigned_by BIGINT NOT NULL REFERENCES business_schema.employees(emp_id),
  task_status VARCHAR(50) DEFAULT 'TODO' CHECK (task_status IN ('TODO', 'IN_PROGRESS', 'IN_REVIEW', 'COMPLETED', 'BLOCKED')),
  priority VARCHAR(20) CHECK (priority IN ('LOW', 'MEDIUM', 'HIGH', 'CRITICAL')),
  estimated_hours NUMERIC(8,2),
  actual_hours NUMERIC(8,2),
  due_date DATE,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  completed_at TIMESTAMP
);
DROP TABLE IF EXISTS analytics_schema.activity_logs CASCADE;
CREATE TABLE analytics_schema.activity_logs (
  log_id BIGSERIAL PRIMARY KEY,
  user_id BIGINT REFERENCES auth_schema.users(user_id),
  action_type VARCHAR(100) NOT NULL,
  entity_type VARCHAR(100),
  entity_id BIGINT,
  old_values TEXT,
  new_values TEXT,
  ip_address VARCHAR(45),
  user_agent TEXT,
  status_code INTEGER,
  error_message TEXT,
  duration_ms INTEGER,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  organization_id BIGINT REFERENCES business_schema.organizations(org_id)
);
DROP TABLE IF EXISTS analytics_schema.performance_metrics CASCADE;
CREATE TABLE analytics_schema.performance_metrics (
  metric_id BIGSERIAL PRIMARY KEY,
  org_id BIGINT NOT NULL REFERENCES business_schema.organizations(org_id) ON DELETE CASCADE,
  emp_id BIGINT NOT NULL REFERENCES business_schema.employees(emp_id) ON DELETE CASCADE,
  review_period_start DATE NOT NULL,
  review_period_end DATE NOT NULL,
  tasks_completed INTEGER,
  tasks_total INTEGER,
  average_hours_per_task NUMERIC(8,2),
  quality_score NUMERIC(3,1) CHECK (quality_score >= 0 AND quality_score <= 10),
  attendance_score NUMERIC(3,1) CHECK (attendance_score >= 0 AND attendance_score <= 10),
  overall_rating NUMERIC(3,1) CHECK (overall_rating >= 0 AND overall_rating <= 10),
  reviewer_id BIGINT REFERENCES business_schema.employees(emp_id),
  comments TEXT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS analytics_schema.financial_reports CASCADE;
CREATE TABLE analytics_schema.financial_reports (
  report_id BIGSERIAL PRIMARY KEY,
  org_id BIGINT NOT NULL REFERENCES business_schema.organizations(org_id) ON DELETE CASCADE,
  project_id BIGINT REFERENCES business_schema.projects(project_id),
  report_month DATE NOT NULL,
  revenue NUMERIC(15,2),
  expenses NUMERIC(15,2),
  labor_cost NUMERIC(15,2),
  material_cost NUMERIC(15,2),
  gross_profit NUMERIC(15,2),
  profit_margin NUMERIC(5,2),
  generated_by BIGINT NOT NULL REFERENCES auth_schema.users(user_id),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT USAGE ON SCHEMA auth_schema TO app_user;
GRANT USAGE ON SCHEMA auth_schema TO readonly_user;
GRANT USAGE ON SCHEMA auth_schema TO analytics_user;
GRANT USAGE ON SCHEMA business_schema TO app_user;
GRANT USAGE ON SCHEMA business_schema TO readonly_user;
GRANT USAGE ON SCHEMA business_schema TO analytics_user;
GRANT USAGE ON SCHEMA analytics_schema TO readonly_user;
GRANT USAGE ON SCHEMA analytics_schema TO analytics_user;
GRANT SELECT, INSERT, UPDATE ON auth_schema.users TO app_user;
GRANT SELECT, INSERT, UPDATE ON auth_schema.roles TO app_admin;
GRANT SELECT, INSERT, UPDATE ON auth_schema.user_roles TO app_admin;
GRANT SELECT ON auth_schema.users TO readonly_user;
GRANT SELECT ON auth_schema.roles TO readonly_user;
GRANT SELECT ON auth_schema.user_roles TO readonly_user;
GRANT SELECT, INSERT, UPDATE ON business_schema.organizations TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_schema.departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_schema.employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_schema.projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON business_schema.tasks TO app_user;
GRANT SELECT ON business_schema.organizations TO readonly_user;
GRANT SELECT ON business_schema.departments TO readonly_user;
GRANT SELECT ON business_schema.employees TO readonly_user;
GRANT SELECT ON business_schema.projects TO readonly_user;
GRANT SELECT ON business_schema.tasks TO readonly_user;
GRANT SELECT ON analytics_schema.activity_logs TO readonly_user;
GRANT SELECT ON analytics_schema.performance_metrics TO readonly_user;
GRANT SELECT ON analytics_schema.financial_reports TO readonly_user;
GRANT SELECT, INSERT ON analytics_schema.activity_logs TO analytics_user;
GRANT SELECT, INSERT ON analytics_schema.performance_metrics TO analytics_user;
GRANT SELECT, INSERT ON analytics_schema.financial_reports TO analytics_user;
GRANT USAGE, CREATE ON SCHEMA auth_schema TO app_admin;
GRANT USAGE, CREATE ON SCHEMA business_schema TO app_admin;
GRANT USAGE, CREATE ON SCHEMA analytics_schema TO app_admin;