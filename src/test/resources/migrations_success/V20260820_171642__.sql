DROP DATABASE IF EXISTS migration_db;
CREATE DATABASE migration_db;
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT CONNECT ON DATABASE migration_db TO app_user;
GRANT CONNECT ON DATABASE migration_db TO readonly_user;
GRANT CONNECT ON DATABASE migration_db TO admin_user;
CREATE SCHEMA application_schema;
CREATE SCHEMA reporting_schema;
CREATE SCHEMA audit_schema;
GRANT USAGE ON SCHEMA application_schema TO app_user;
GRANT USAGE ON SCHEMA application_schema TO readonly_user;
GRANT USAGE ON SCHEMA application_schema TO admin_user;
GRANT USAGE ON SCHEMA reporting_schema TO app_user;
GRANT USAGE ON SCHEMA reporting_schema TO readonly_user;
GRANT USAGE ON SCHEMA reporting_schema TO admin_user;
GRANT USAGE ON SCHEMA audit_schema TO admin_user;
CREATE TABLE application_schema.organizations (
  organization_id BIGSERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  organization_code VARCHAR(50) NOT NULL UNIQUE,
  industry_type VARCHAR(100),
  country_location VARCHAR(100),
  establishment_date DATE NOT NULL,
  registration_number VARCHAR(100) UNIQUE,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  contact_email VARCHAR(255),
  phone_number VARCHAR(20),
  headquarters_address TEXT,
  employee_count INTEGER
);
CREATE TABLE application_schema.users (
  user_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES application_schema.organizations(organization_id) ON DELETE RESTRICT,
  username VARCHAR(100) NOT NULL UNIQUE,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  full_name VARCHAR(255),
  password_hash VARCHAR(512) NOT NULL,
  user_role VARCHAR(50) NOT NULL DEFAULT 'USER',
  is_account_active BOOLEAN DEFAULT true,
  last_login_timestamp TIMESTAMP,
  account_locked_until TIMESTAMP,
  failed_login_attempts INTEGER DEFAULT 0,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  email_verified BOOLEAN DEFAULT false,
  email_verification_token VARCHAR(500),
  two_factor_enabled BOOLEAN DEFAULT false,
  preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE application_schema.departments (
  department_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES application_schema.organizations(organization_id) ON DELETE RESTRICT,
  department_name VARCHAR(255) NOT NULL,
  department_code VARCHAR(50) NOT NULL,
  manager_user_id BIGINT REFERENCES application_schema.users(user_id) ON DELETE RESTRICT,
  budget_allocation NUMERIC(15, 2) DEFAULT 0.00,
  is_department_active BOOLEAN DEFAULT true,
  parent_department_id BIGINT REFERENCES application_schema.departments(department_id) ON DELETE RESTRICT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  description TEXT,
  location_office VARCHAR(255),
  CONSTRAINT unique_dept_per_org UNIQUE (organization_id, department_code)
);
CREATE TABLE application_schema.projects (
  project_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES application_schema.organizations(organization_id) ON DELETE RESTRICT,
  department_id BIGINT NOT NULL REFERENCES application_schema.departments(department_id) ON DELETE RESTRICT,
  project_name VARCHAR(255) NOT NULL,
  project_code VARCHAR(100) NOT NULL UNIQUE,
  project_description TEXT,
  project_status VARCHAR(50) DEFAULT 'PLANNED',
  project_start_date DATE NOT NULL,
  project_end_date DATE NOT NULL,
  project_manager_id BIGINT NOT NULL REFERENCES application_schema.users(user_id) ON DELETE RESTRICT,
  budget_amount NUMERIC(15, 2) NOT NULL DEFAULT 0.00,
  actual_expenditure NUMERIC(15, 2) DEFAULT 0.00,
  progress_percentage NUMERIC(5, 2) DEFAULT 0.00,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  priority_level VARCHAR(20) DEFAULT 'MEDIUM',
  client_name VARCHAR(255),
  is_confidential BOOLEAN DEFAULT false
);
CREATE TABLE application_schema.tasks (
  task_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES application_schema.projects(project_id) ON DELETE RESTRICT,
  organization_id BIGINT NOT NULL REFERENCES application_schema.organizations(organization_id) ON DELETE RESTRICT,
  task_title VARCHAR(255) NOT NULL,
  task_description TEXT,
  assigned_to_user_id BIGINT NOT NULL REFERENCES application_schema.users(user_id) ON DELETE RESTRICT,
  task_status VARCHAR(50) DEFAULT 'PENDING',
  task_priority VARCHAR(20) DEFAULT 'MEDIUM',
  estimated_hours NUMERIC(8, 2) DEFAULT 0.00,
  actual_hours_spent NUMERIC(8, 2) DEFAULT 0.00,
  start_date DATE,
  due_date DATE NOT NULL,
  completion_date DATE,
  created_by_user_id BIGINT NOT NULL REFERENCES application_schema.users(user_id) ON DELETE RESTRICT,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  tags VARCHAR(500),
  dependencies TEXT,
  is_blocking_other_tasks BOOLEAN DEFAULT false
);
CREATE TABLE application_schema.task_comments (
  comment_id BIGSERIAL PRIMARY KEY,
  task_id BIGINT NOT NULL REFERENCES application_schema.tasks(task_id) ON DELETE RESTRICT,
  user_id BIGINT NOT NULL REFERENCES application_schema.users(user_id) ON DELETE RESTRICT,
  comment_text TEXT NOT NULL,
  is_edited BOOLEAN DEFAULT false,
  edited_at TIMESTAMP,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  attachment_path VARCHAR(500),
  is_internal_note BOOLEAN DEFAULT false
);
CREATE TABLE application_schema.time_logs (
  time_log_id BIGSERIAL PRIMARY KEY,
  task_id BIGINT NOT NULL REFERENCES application_schema.tasks(task_id) ON DELETE RESTRICT,
  user_id BIGINT NOT NULL REFERENCES application_schema.users(user_id) ON DELETE RESTRICT,
  log_date DATE NOT NULL,
  hours_worked NUMERIC(8, 2) NOT NULL,
  activity_description TEXT NOT NULL,
  work_category VARCHAR(100),
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  is_billable BOOLEAN DEFAULT true,
  approval_status VARCHAR(50) DEFAULT 'PENDING',
  approved_by_user_id BIGINT REFERENCES application_schema.users(user_id) ON DELETE RESTRICT
);
CREATE TABLE audit_schema.user_activity_log (
  activity_log_id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES application_schema.users(user_id) ON DELETE RESTRICT,
  activity_type VARCHAR(100) NOT NULL,
  activity_description TEXT NOT NULL,
  affected_entity_type VARCHAR(100),
  affected_entity_id BIGINT,
  ip_address VARCHAR(50),
  user_agent_string VARCHAR(500),
  activity_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  status_code INTEGER,
  request_payload TEXT,
  response_payload TEXT
);
CREATE TABLE audit_schema.data_change_log (
  change_log_id BIGSERIAL PRIMARY KEY,
  user_id BIGINT NOT NULL REFERENCES application_schema.users(user_id) ON DELETE RESTRICT,
  table_name VARCHAR(255) NOT NULL,
  record_id BIGINT NOT NULL,
  change_type VARCHAR(20) NOT NULL,
  old_value_json TEXT,
  new_value_json TEXT,
  changed_columns VARCHAR(500),
  change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  change_reason VARCHAR(500)
);
CREATE TABLE reporting_schema.project_summary (
  summary_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES application_schema.projects(project_id) ON DELETE RESTRICT,
  organization_id BIGINT NOT NULL REFERENCES application_schema.organizations(organization_id) ON DELETE RESTRICT,
  total_tasks_created INTEGER DEFAULT 0,
  total_tasks_completed INTEGER DEFAULT 0,
  total_tasks_in_progress INTEGER DEFAULT 0,
  overall_progress_percentage NUMERIC(5, 2) DEFAULT 0.00,
  total_budget_spent NUMERIC(15, 2) DEFAULT 0.00,
  total_budget_allocated NUMERIC(15, 2) DEFAULT 0.00,
  total_hours_logged NUMERIC(10, 2) DEFAULT 0.00,
  summary_generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  last_updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  number_of_team_members INTEGER DEFAULT 0
);
CREATE TABLE reporting_schema.department_performance (
  performance_id BIGSERIAL PRIMARY KEY,
  department_id BIGINT NOT NULL REFERENCES application_schema.departments(department_id) ON DELETE RESTRICT,
  organization_id BIGINT NOT NULL REFERENCES application_schema.organizations(organization_id) ON DELETE RESTRICT,
  quarter_year VARCHAR(10) NOT NULL,
  completed_projects_count INTEGER DEFAULT 0,
  on_time_projects_count INTEGER DEFAULT 0,
  delayed_projects_count INTEGER DEFAULT 0,
  overbudget_projects_count INTEGER DEFAULT 0,
  total_department_expenditure NUMERIC(15, 2) DEFAULT 0.00,
  average_project_completion_time INTEGER DEFAULT 0,
  performance_score NUMERIC(5, 2) DEFAULT 0.00,
  performance_generated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE INDEX idx_organizations_active_status ON application_schema.organizations(is_active);
CREATE INDEX idx_users_organization_id ON application_schema.users(organization_id);
CREATE INDEX idx_users_email ON application_schema.users(email_address);
CREATE INDEX idx_departments_org_id ON application_schema.departments(organization_id);
CREATE INDEX idx_departments_manager ON application_schema.departments(manager_user_id);
CREATE INDEX idx_projects_org_id ON application_schema.projects(organization_id);
CREATE INDEX idx_projects_department_id ON application_schema.projects(department_id);
CREATE INDEX idx_projects_status ON application_schema.projects(project_status);
CREATE INDEX idx_tasks_project_id ON application_schema.tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON application_schema.tasks(assigned_to_user_id);
CREATE INDEX idx_tasks_status ON application_schema.tasks(task_status);
CREATE INDEX idx_tasks_due_date ON application_schema.tasks(due_date);
CREATE INDEX idx_task_comments_task_id ON application_schema.task_comments(task_id);
CREATE INDEX idx_time_logs_task_id ON application_schema.time_logs(task_id);
CREATE INDEX idx_time_logs_user_id ON application_schema.time_logs(user_id);
CREATE INDEX idx_time_logs_log_date ON application_schema.time_logs(log_date);
CREATE INDEX idx_activity_log_user_id ON audit_schema.user_activity_log(user_id);
CREATE INDEX idx_activity_log_timestamp ON audit_schema.user_activity_log(activity_timestamp);
CREATE INDEX idx_data_change_log_table ON audit_schema.data_change_log(table_name);
CREATE INDEX idx_project_summary_project_id ON reporting_schema.project_summary(project_id);
CREATE INDEX idx_department_performance_department_id ON reporting_schema.department_performance(department_id);
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA application_schema TO app_user;
GRANT SELECT ON ALL TABLES IN SCHEMA application_schema TO readonly_user;
GRANT EXECUTE ON ALL FUNCTIONS IN SCHEMA application_schema TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA application_schema TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA application_schema TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting_schema TO readonly_user;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA reporting_schema TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA reporting_schema TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA reporting_schema TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA audit_schema TO admin_user;
GRANT INSERT ON ALL TABLES IN SCHEMA audit_schema TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA audit_schema TO admin_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA audit_schema TO admin_user;