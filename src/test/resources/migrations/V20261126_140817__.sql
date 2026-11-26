DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_departments;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS employees;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE organization_departments (
    dept_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    dept_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2)
);

CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES organization_departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE
);

CREATE TABLE employee_profiles (
    profile_id INTEGER PRIMARY KEY,
    emp_id INTEGER UNIQUE REFERENCES employees(emp_id),
    bio TEXT,
    skills TEXT[],
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    owner_id INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_assigned VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES employees(emp_id),
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT developer_role TO app_user;

INSERT INTO organizations VALUES (1, 'Tech Corp', CURRENT_TIMESTAMP, TRUE);
INSERT INTO organization_departments VALUES (101, 1, 'Engineering', 500000.00);
INSERT INTO employees VALUES (1, 101, 'John', 'Doe', 'john.doe@tech.com');
INSERT INTO employee_profiles VALUES (1, 1, 'Senior Engineer', ARRAY['SQL', 'Java', 'Python'], CURRENT_TIMESTAMP);
INSERT INTO projects VALUES (1, 1, 'System Migration', '2023-01-01', '2024-12-31', 'IN_PROGRESS');
INSERT INTO project_members VALUES (1, 1, 1, 'Lead');
INSERT INTO project_tasks VALUES (1, 1, 'Database Schema Design', 1, 1, FALSE);

ALTER TABLE projects ADD COLUMN version_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN metadata_info TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN archive_status BOOLEAN;
ALTER TABLE projects ADD COLUMN owner_dept INTEGER;
ALTER TABLE projects ADD COLUMN review_needed BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_trail VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_factor INTEGER;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN dependency_id INTEGER;
ALTER TABLE projects ADD COLUMN template_used VARCHAR(100);
ALTER TABLE projects ADD COLUMN auto_close BOOLEAN;
ALTER TABLE projects ADD COLUMN notification_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN jira_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN confluence_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN resource_group VARCHAR(50);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_level INTEGER;
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE projects ADD COLUMN partner_id INTEGER;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE projects ADD COLUMN build_version VARCHAR(20);
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN staging_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN production_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(50);
ALTER TABLE projects ADD COLUMN service_level_agreement VARCHAR(100);
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_retention_years INTEGER;
ALTER TABLE projects ADD COLUMN encryption_required BOOLEAN;
ALTER TABLE projects ADD COLUMN backup_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN disaster_recovery_plan VARCHAR(255);
ALTER TABLE projects ADD COLUMN primary_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN secondary_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN escalations_list TEXT;
ALTER TABLE projects ADD COLUMN feature_flags TEXT;
ALTER TABLE projects ADD COLUMN experimental_mode BOOLEAN;
ALTER TABLE projects ADD COLUMN logs_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN metrics_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN security_scan_required BOOLEAN;
ALTER TABLE projects ADD COLUMN penetration_test_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN legal_clearance_date DATE;
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN spending_to_date NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN forecast_spend NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN variance_threshold NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN renewal_date DATE;
ALTER TABLE projects ADD COLUMN approval_required BOOLEAN;
ALTER TABLE projects ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE projects ADD COLUMN feedback_score INTEGER;
ALTER TABLE projects ADD COLUMN user_survey_url VARCHAR(255);
ALTER TABLE projects ADD COLUMN support_hours VARCHAR(50);
ALTER TABLE projects ADD COLUMN training_required BOOLEAN;
ALTER TABLE projects ADD COLUMN training_material_link VARCHAR(255);
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN hours_logged NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE projects ADD COLUMN utilization_rate NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN efficiency_index NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN quality_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN productivity_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN success_probability NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN churn_risk NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN market_fit_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN innovation_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN sustainability_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN community_engagement_score NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN public_visibility_index NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN accessibility_compliance_level NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN internationalization_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN translation_supported BOOLEAN;
ALTER TABLE projects ADD COLUMN locale_codes TEXT;
ALTER TABLE projects ADD COLUMN storage_bucket_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN database_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN cache_cluster_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN messaging_queue_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN load_balancer_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN domain_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN certificate_arn VARCHAR(255);
ALTER TABLE projects ADD COLUMN firewall_rules_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN vpc_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN subnet_ids TEXT;
ALTER TABLE projects ADD COLUMN security_group_ids TEXT;
ALTER TABLE projects ADD COLUMN dns_zone_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN auto_scaling_group_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN instance_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN ami_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN key_pair_name VARCHAR(50)