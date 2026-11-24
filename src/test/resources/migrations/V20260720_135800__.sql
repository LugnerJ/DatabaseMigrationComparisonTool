CREATE USER analytics_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analytics_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_generator WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE SCHEMA IF NOT EXISTS core_data;
CREATE SCHEMA IF NOT EXISTS reporting;
CREATE SCHEMA IF NOT EXISTS audit_logs;
CREATE SCHEMA IF NOT EXISTS api_gateway;

DROP TABLE IF EXISTS core_data.project_assignments CASCADE;
DROP TABLE IF EXISTS core_data.projects CASCADE;
DROP TABLE IF EXISTS core_data.employees CASCADE;
DROP TABLE IF EXISTS core_data.organizations CASCADE;
DROP TABLE IF EXISTS reporting.department_reports CASCADE;
DROP TABLE IF EXISTS reporting.performance_metrics CASCADE;
DROP TABLE IF EXISTS audit_logs.system_audit CASCADE;
DROP TABLE IF EXISTS api_gateway.api_request_logs CASCADE;
DROP TABLE IF EXISTS api_gateway.api_integrations CASCADE;

CREATE TABLE core_data.organizations (
  organization_id BIGSERIAL PRIMARY KEY,
  organization_name VARCHAR(255) NOT NULL UNIQUE,
  industry_sector VARCHAR(100) NOT NULL,
  founding_date DATE NOT NULL,
  headquarters_city VARCHAR(100),
  headquarters_state_province VARCHAR(100),
  headquarters_country VARCHAR(100),
  annual_revenue NUMERIC(15, 2),
  employee_count INTEGER,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  last_modified_by VARCHAR(100)
);

CREATE TABLE core_data.employees (
  employee_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES core_data.organizations(organization_id),
  first_name VARCHAR(100) NOT NULL,
  last_name VARCHAR(100) NOT NULL,
  email_address VARCHAR(255) NOT NULL UNIQUE,
  phone_number VARCHAR(20),
  department_name VARCHAR(100),
  job_title VARCHAR(100),
  employment_status VARCHAR(50),
  salary_amount NUMERIC(12, 2),
  hire_date DATE NOT NULL,
  manager_employee_id BIGINT REFERENCES core_data.employees(employee_id),
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE core_data.projects (
  project_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES core_data.organizations(organization_id),
  project_name VARCHAR(255) NOT NULL,
  project_description TEXT,
  project_status VARCHAR(50),
  start_date DATE NOT NULL,
  end_date DATE,
  budget_amount NUMERIC(15, 2),
  actual_spend NUMERIC(15, 2),
  project_manager_id BIGINT REFERENCES core_data.employees(employee_id),
  priority_level VARCHAR(50),
  risk_assessment VARCHAR(50),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE core_data.project_assignments (
  assignment_id BIGSERIAL PRIMARY KEY,
  project_id BIGINT NOT NULL REFERENCES core_data.projects(project_id),
  employee_id BIGINT NOT NULL REFERENCES core_data.employees(employee_id),
  role_on_project VARCHAR(100),
  hours_allocated INTEGER,
  start_date DATE NOT NULL,
  end_date DATE,
  is_active BOOLEAN DEFAULT true,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE reporting.performance_metrics (
  metric_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES core_data.organizations(organization_id),
  project_id BIGINT REFERENCES core_data.projects(project_id),
  metric_name VARCHAR(255) NOT NULL,
  metric_value NUMERIC(18, 4),
  measurement_unit VARCHAR(50),
  measurement_date DATE NOT NULL,
  benchmark_value NUMERIC(18, 4),
  variance_percentage NUMERIC(8, 2),
  performance_status VARCHAR(50),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE reporting.department_reports (
  report_id BIGSERIAL PRIMARY KEY,
  organization_id BIGINT NOT NULL REFERENCES core_data.organizations(organization_id),
  department_name VARCHAR(100) NOT NULL,
  reporting_period_start DATE NOT NULL,
  reporting_period_end DATE NOT NULL,
  total_headcount INTEGER,
  active_projects_count INTEGER,
  total_allocated_budget NUMERIC(15, 2),
  total_spent_budget NUMERIC(15, 2),
  efficiency_ratio NUMERIC(8, 2),
  report_generated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  report_generated_by VARCHAR(100)
);

CREATE TABLE audit_logs.system_audit (
  audit_id BIGSERIAL PRIMARY KEY,
  event_type VARCHAR(100) NOT NULL,
  affected_table_name VARCHAR(100),
  affected_record_id BIGINT,
  action_performed VARCHAR(50),
  old_values TEXT,
  new_values TEXT,
  executed_by VARCHAR(100),
  execution_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  ip_address VARCHAR(50),
  session_identifier UUID
);

CREATE TABLE api_gateway.api_request_logs (
  request_id BIGSERIAL PRIMARY KEY,
  api_endpoint VARCHAR(500) NOT NULL,
  http_method VARCHAR(10),
  request_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  response_status_code INTEGER,
  response_time_milliseconds INTEGER,
  request_size_bytes INTEGER,
  response_size_bytes INTEGER,
  requesting_user VARCHAR(100),
  requesting_ip_address VARCHAR(50),
  request_headers TEXT,
  response_error_message TEXT,
  is_authenticated BOOLEAN,
  authentication_method VARCHAR(50)
);

CREATE TABLE api_gateway.api_integrations (
  integration_id BIGSERIAL PRIMARY KEY,
  integration_name VARCHAR(255) NOT NULL,
  api_provider_name VARCHAR(100),
  api_base_url VARCHAR(500),
  api_version VARCHAR(50),
  is_active BOOLEAN DEFAULT true,
  authentication_type VARCHAR(50),
  last_sync_timestamp TIMESTAMP WITH TIME ZONE,
  sync_frequency_minutes INTEGER,
  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE INDEX idx_employees_organization ON core_data.employees(organization_id);
CREATE INDEX idx_employees_email ON core_data.employees(email_address);
CREATE INDEX idx_projects_organization ON core_data.projects(organization_id);
CREATE INDEX idx_projects_status ON core_data.projects(project_status);
CREATE INDEX idx_assignments_project ON core_data.project_assignments(project_id);
CREATE INDEX idx_assignments_employee ON core_data.project_assignments(employee_id);
CREATE INDEX idx_metrics_organization ON reporting.performance_metrics(organization_id);
CREATE INDEX idx_metrics_date ON reporting.performance_metrics(measurement_date);
CREATE INDEX idx_audit_timestamp ON audit_logs.system_audit(execution_timestamp);
CREATE INDEX idx_api_logs_timestamp ON api_gateway.api_request_logs(request_timestamp);
CREATE INDEX idx_api_logs_endpoint ON api_gateway.api_request_logs(api_endpoint);

GRANT USAGE ON SCHEMA core_data TO analytics_admin;
GRANT USAGE ON SCHEMA core_data TO analytics_developer;
GRANT USAGE ON SCHEMA core_data TO analytics_viewer;
GRANT USAGE ON SCHEMA reporting TO analytics_admin;
GRANT USAGE ON SCHEMA reporting TO analytics_developer;
GRANT USAGE ON SCHEMA reporting TO analytics_viewer;
GRANT USAGE ON SCHEMA audit_logs TO analytics_admin;
GRANT USAGE ON SCHEMA api_gateway TO analytics_admin;
GRANT USAGE ON SCHEMA api_gateway TO report_generator;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA core_data TO analytics_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA core_data TO analytics_developer;
GRANT SELECT ON ALL TABLES IN SCHEMA core_data TO analytics_viewer;
GRANT SELECT ON ALL TABLES IN SCHEMA core_data TO report_generator;

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA reporting TO analytics_admin;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA reporting TO analytics_developer;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting TO analytics_viewer;
GRANT SELECT ON ALL TABLES IN SCHEMA reporting TO report_generator;

GRANT SELECT ON ALL TABLES IN SCHEMA audit_logs TO analytics_admin;

GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA api_gateway TO analytics_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA api_gateway TO report_generator;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA core_data TO analytics_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA core_data TO analytics_developer;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA core_data TO analytics_viewer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA reporting TO analytics_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA reporting TO analytics_developer;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA audit_logs TO analytics_admin;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA api_gateway TO analytics_admin;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA api_gateway TO report_generator;