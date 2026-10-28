DROP DATABASE IF EXISTS migration_db;
CREATE DATABASE migration_db;
CREATE SCHEMA IF NOT EXISTS enterprise_schema;
CREATE SCHEMA IF NOT EXISTS analytics_schema;
CREATE SCHEMA IF NOT EXISTS audit_schema;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS data_analyst;
DROP USER IF EXISTS audit_officer;
DROP USER IF EXISTS service_account;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_officer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_account WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT CONNECT ON DATABASE migration_db TO app_admin;
GRANT CONNECT ON DATABASE migration_db TO data_analyst;
GRANT CONNECT ON DATABASE migration_db TO audit_officer;
GRANT CONNECT ON DATABASE migration_db TO service_account;
GRANT USAGE ON SCHEMA enterprise_schema TO app_admin;
GRANT USAGE ON SCHEMA enterprise_schema TO data_analyst;
GRANT USAGE ON SCHEMA enterprise_schema TO service_account;
GRANT USAGE ON SCHEMA analytics_schema TO data_analyst;
GRANT USAGE ON SCHEMA analytics_schema TO app_admin;
GRANT USAGE ON SCHEMA audit_schema TO audit_officer;
GRANT USAGE ON SCHEMA audit_schema TO app_admin;
DROP TABLE IF EXISTS enterprise_schema.organizations;
CREATE TABLE enterprise_schema.organizations (
  organization_id BIGSERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_code VARCHAR(50) NOT NULL UNIQUE,
  industry_classification VARCHAR(100),
  registration_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  last_modified TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_active BOOLEAN DEFAULT TRUE,
  headquarters_location VARCHAR(255),
  employee_count INTEGER,
  annual_revenue NUMERIC(15, 2),
  website_url VARCHAR(500),
  contact_email VARCHAR(255),
  contact_phone VARCHAR(20)
);
DROP TABLE IF EXISTS enterprise_schema.departments;
CREATE TABLE enterprise_schema.departments (
  department_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES enterprise_schema.organizations(organization_id),
  department_name VARCHAR(200) NOT NULL,
  department_code VARCHAR(50) NOT NULL,
  budget_allocation NUMERIC(15, 2),
  manager_email VARCHAR(255),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  is_operational BOOLEAN DEFAULT TRUE,
  department_description TEXT,
  UNIQUE(organization_id, department_code)
);
DROP TABLE IF EXISTS enterprise_schema.employees;
CREATE TABLE enterprise_schema.employees (
  employee_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES enterprise_schema.organizations(organization_id),
  department_id BIGINT NOT NULL REFERENCES enterprise_schema.departments(department_id),
  employee_first_name VARCHAR(100) NOT NULL,
  employee_last_name VARCHAR(100) NOT NULL,
  employee_email VARCHAR(255) NOT NULL UNIQUE,
  employee_phone VARCHAR(20),
  position_title VARCHAR(150) NOT NULL,
  employment_status VARCHAR(50) DEFAULT 'ACTIVE',
  hire_date DATE NOT NULL,
  salary NUMERIC(12, 2),
  benefits_package VARCHAR(255),
  emergency_contact_name VARCHAR(200),
  emergency_contact_phone VARCHAR(20),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS enterprise_schema.projects;
CREATE TABLE enterprise_schema.projects (
  project_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES enterprise_schema.organizations(organization_id),
  department_id BIGINT NOT NULL REFERENCES enterprise_schema.departments(department_id),
  project_name VARCHAR(300) NOT NULL,
  project_code VARCHAR(100) NOT NULL UNIQUE,
  project_description TEXT,
  project_status VARCHAR(50) DEFAULT 'PLANNING',
  start_date DATE NOT NULL,
  expected_end_date DATE,
  actual_end_date DATE,
  budget NUMERIC(15, 2),
  lead_employee_id BIGINT REFERENCES enterprise_schema.employees(employee_id),
  priority_level VARCHAR(50) DEFAULT 'MEDIUM',
  resource_allocation VARCHAR(255),
  deliverables TEXT,
  risks_identified TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(organization_id, project_code)
);
DROP TABLE IF EXISTS enterprise_schema.project_team_members;
CREATE TABLE enterprise_schema.project_team_members (
  team_member_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES enterprise_schema.projects(project_id),
  employee_id BIGINT NOT NULL REFERENCES enterprise_schema.employees(employee_id),
  role_on_project VARCHAR(100) NOT NULL,
  allocation_percentage NUMERIC(5, 2),
  assignment_start_date DATE NOT NULL,
  assignment_end_date DATE,
  performance_rating NUMERIC(3, 1),
  contribution_summary TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, employee_id)
);
DROP TABLE IF EXISTS enterprise_schema.tasks;
CREATE TABLE enterprise_schema.tasks (
  task_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES enterprise_schema.projects(project_id),
  assigned_employee_id BIGINT NOT NULL REFERENCES enterprise_schema.employees(employee_id),
  task_name VARCHAR(300) NOT NULL,
  task_description TEXT,
  task_status VARCHAR(50) DEFAULT 'PENDING',
  priority_level VARCHAR(50) DEFAULT 'NORMAL',
  estimated_hours NUMERIC(8, 2),
  actual_hours_spent NUMERIC(8, 2),
  start_date DATE,
  due_date DATE NOT NULL,
  completion_date DATE,
  dependencies_text TEXT,
  notes TEXT,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
DROP TABLE IF EXISTS enterprise_schema.time_tracking;
CREATE TABLE enterprise_schema.time_tracking (
  time_entry_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES enterprise_schema.employees(employee_id),
  task_id BIGINT REFERENCES enterprise_schema.tasks(task_id),
  project_id BIGINT NOT NULL REFERENCES enterprise_schema.projects(project_id),
  hours_worked NUMERIC(8, 2) NOT NULL,
  work_date DATE NOT NULL,
  work_description TEXT,
  submission_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  approval_status VARCHAR(50) DEFAULT 'PENDING',
  approver_employee_id BIGINT REFERENCES enterprise_schema.employees(employee_id),
  approval_timestamp TIMESTAMP WITH TIME ZONE,
  approval_notes TEXT,
  UNIQUE(employee_id, task_id, work_date)
);
DROP TABLE IF EXISTS analytics_schema.employee_performance_metrics;
CREATE TABLE analytics_schema.employee_performance_metrics (
  metric_id BIGSERIAL PRIMARY KEY,
  employee_id BIGINT NOT NULL REFERENCES enterprise_schema.employees(employee_id),
  metric_month DATE NOT NULL,
  projects_completed INTEGER DEFAULT 0,
  tasks_completed INTEGER DEFAULT 0,
  total_hours_worked NUMERIC(10, 2) DEFAULT 0,
  average_task_completion_rate NUMERIC(5, 2),
  quality_score NUMERIC(5, 2),
  attendance_percentage NUMERIC(5, 2),
  customer_satisfaction_score NUMERIC(5, 2),
  training_hours_completed NUMERIC(8, 2) DEFAULT 0,
  certifications_obtained VARCHAR(255),
  promotion_eligibility BOOLEAN DEFAULT FALSE,
  performance_review_notes TEXT,
  calculated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(employee_id, metric_month)
);
DROP TABLE IF EXISTS analytics_schema.project_performance_metrics;
CREATE TABLE analytics_schema.project_performance_metrics (
  metric_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES enterprise_schema.projects(project_id),
  metric_week DATE NOT NULL,
  planned_hours NUMERIC(10, 2),
  actual_hours NUMERIC(10, 2),
  budget_variance NUMERIC(12, 2),
  completion_percentage NUMERIC(5, 2),
  on_schedule_status VARCHAR(50),
  risk_level VARCHAR(50),
  team_satisfaction_score NUMERIC(5, 2),
  stakeholder_satisfaction_score NUMERIC(5, 2),
  calculated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(project_id, metric_week)
);
DROP TABLE IF EXISTS analytics_schema.departmental_statistics;
CREATE TABLE analytics_schema.departmental_statistics (
  statistic_id BIGSERIAL PRIMARY KEY,
  department_id BIGINT NOT NULL REFERENCES enterprise_schema.departments(department_id),
  statistic_month DATE NOT NULL,
  total_employees INTEGER,
  active_projects INTEGER,
  completed_projects INTEGER,
  total_budget_allocated NUMERIC(15, 2),
  total_budget_spent NUMERIC(15, 2),
  average_employee_salary NUMERIC(12, 2),
  headcount_changes INTEGER,
  training_budget_spent NUMERIC(12, 2),
  retention_rate NUMERIC(5, 2),
  generated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  UNIQUE(department_id, statistic_month)
);
DROP TABLE IF EXISTS audit_schema.audit_logs;
CREATE TABLE audit_schema.audit_logs (
  audit_id BIGSERIAL PRIMARY KEY,
  table_name VARCHAR(255) NOT NULL,
  operation_type VARCHAR(50) NOT NULL,
  record_id BIGINT,
  changed_by_user VARCHAR(255),
  changed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  old_values JSON,
  new_values JSON,
  ip_address VARCHAR(45),
  session_id VARCHAR(255),
  operation_status VARCHAR(50) DEFAULT 'SUCCESS',
  error_message TEXT
);
DROP TABLE IF EXISTS audit_schema.data_access_logs;
CREATE TABLE audit_schema.data_access_logs (
  access_id BIGSERIAL PRIMARY KEY,
  accessed_by_user VARCHAR(255) NOT NULL,
  accessed_table VARCHAR(255) NOT NULL,
  access_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  access_type VARCHAR(50) NOT NULL,
  record_count INTEGER,
  query_execution_time NUMERIC(10, 3),
  ip_address VARCHAR(45),
  session_id VARCHAR(255),
  status_code INTEGER
);
DROP TABLE IF EXISTS audit_schema.system_events;
CREATE TABLE audit_schema.system_events (
  event_id BIGSERIAL PRIMARY KEY,
  event_type VARCHAR(100) NOT NULL,
  event_description TEXT NOT NULL,
  severity_level VARCHAR(50) DEFAULT 'INFO',
  triggered_by_user VARCHAR(255),
  event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  affected_records INTEGER,
  additional_context JSON,
  resolution_status VARCHAR(50) DEFAULT 'OPEN'
);
GRANT SELECT, INSERT, UPDATE ON enterprise_schema.organizations TO app_admin;
GRANT SELECT, INSERT, UPDATE ON enterprise_schema.departments TO app_admin;
GRANT SELECT, INSERT, UPDATE ON enterprise_schema.employees TO app_admin;
GRANT SELECT, INSERT, UPDATE ON enterprise_schema.projects TO app_admin;
GRANT SELECT, INSERT, UPDATE ON enterprise_schema.project_team_members TO app_admin;
GRANT SELECT, INSERT, UPDATE ON enterprise_schema.tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE ON enterprise_schema.time_tracking TO app_admin;
GRANT SELECT, USAGE ON ALL SEQUENCES IN SCHEMA enterprise_schema TO app_admin;
GRANT SELECT ON enterprise_schema.organizations TO data_analyst;
GRANT SELECT ON enterprise_schema.departments TO data_analyst;
GRANT SELECT ON enterprise_schema.employees TO data_analyst;
GRANT SELECT ON enterprise_schema.projects TO data_analyst;
GRANT SELECT ON enterprise_schema.tasks TO data_analyst;
GRANT SELECT ON enterprise_schema.time_tracking TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON analytics_schema.employee_performance_metrics TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON analytics_schema.project_performance_metrics TO data_analyst;
GRANT SELECT, INSERT, UPDATE ON analytics_schema.departmental_statistics TO data_analyst;
GRANT SELECT ON analytics_schema.employee_performance_metrics TO app_admin;
GRANT SELECT ON analytics_schema.project_performance_metrics TO app_admin;
GRANT SELECT ON analytics_schema.departmental_statistics TO app_admin;
GRANT SELECT, INSERT ON audit_schema.audit_logs TO app_admin;
GRANT SELECT, INSERT ON audit_schema.data_access_logs TO app_admin;
GRANT SELECT, INSERT ON audit_schema.system_events TO app_admin;
GRANT SELECT ON audit_schema.audit_logs TO audit_officer;
GRANT SELECT ON audit_schema.data_access_logs TO audit_officer;
GRANT SELECT ON audit_schema.system_events TO audit_officer;
GRANT SELECT ON enterprise_schema.organizations TO service_account;
GRANT SELECT ON enterprise_schema.projects TO service_account;
GRANT SELECT ON enterprise_schema.employees TO service_account;
GRANT SELECT ON audit_schema.system_events TO service_account;