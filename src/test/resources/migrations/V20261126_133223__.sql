DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    billing_email TEXT,
    tax_identifier TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER NOT NULL REFERENCES organizations(org_id),
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_email TEXT NOT NULL,
    role_type TEXT NOT NULL,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title TEXT NOT NULL,
    details TEXT,
    assigned_to TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    deadline TIMESTAMP WITH TIME ZONE
);

INSERT INTO organizations (org_name, billing_email) VALUES ('Global Tech Corp', 'finance@globaltech.com');
INSERT INTO projects (org_id, project_name, budget) VALUES (1, 'Cloud Migration', 50000.00);
INSERT INTO project_members (project_id, user_email, role_type) VALUES (1, 'lead@dev.com', 'admin');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Database Schema Setup', 20);

CREATE INDEX idx_org_name ON organizations(org_name);
CREATE INDEX idx_project_org ON projects(org_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);

GRANT SELECT, INSERT, UPDATE ON organizations TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_alpha;
GRANT SELECT ON organizations TO service_user_beta;
GRANT SELECT ON projects TO service_user_beta;

ALTER TABLE organizations ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN version_tag TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_label TEXT;
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE organizations ADD COLUMN contact_person TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE project_tasks ADD COLUMN created_by TEXT;
ALTER TABLE project_members ADD COLUMN department TEXT;
ALTER TABLE organizations ADD COLUMN office_location TEXT;
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN review_status TEXT;
ALTER TABLE project_members ADD COLUMN employee_id TEXT;
ALTER TABLE organizations ADD COLUMN partner_level INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE organizations ADD COLUMN foundation_year INTEGER;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE project_members ADD COLUMN skills TEXT[];
ALTER TABLE organizations ADD COLUMN website_url TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE project_tasks ADD COLUMN source_branch TEXT;
ALTER TABLE project_members ADD COLUMN reporting_manager TEXT;
ALTER TABLE organizations ADD COLUMN employee_count INTEGER;
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_members ADD COLUMN contract_type TEXT;
ALTER TABLE organizations ADD COLUMN sector TEXT;
ALTER TABLE projects ADD COLUMN slack_channel TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_note TEXT;
ALTER TABLE project_members ADD COLUMN office_desk_id TEXT;
ALTER TABLE organizations ADD COLUMN verification_status BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN target_market TEXT;
ALTER TABLE project_tasks ADD COLUMN deployment_env TEXT;
ALTER TABLE project_members ADD COLUMN shift_pattern TEXT;
ALTER TABLE organizations ADD COLUMN parent_company TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score NUMERIC(5,2);
ALTER TABLE project_members ADD COLUMN certification_level TEXT;
ALTER TABLE organizations ADD COLUMN annual_revenue NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_modified_by TEXT;
ALTER TABLE project_members ADD COLUMN emergency_contact TEXT;
ALTER TABLE organizations ADD COLUMN duns_number TEXT;
ALTER TABLE projects ADD COLUMN compliance_standard TEXT;
ALTER TABLE project_tasks ADD COLUMN jira_ticket_id TEXT;
ALTER TABLE project_members ADD COLUMN remote_work_status BOOLEAN DEFAULT TRUE;
ALTER TABLE organizations ADD COLUMN primary_currency TEXT;
ALTER TABLE projects ADD COLUMN launch_phase TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_hash TEXT;
ALTER TABLE project_members ADD COLUMN hire_date DATE;
ALTER TABLE organizations ADD COLUMN regional_hq TEXT;
ALTER TABLE projects ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN resolution_steps TEXT;
ALTER TABLE project_members ADD COLUMN cost_center_id TEXT;
ALTER TABLE organizations ADD COLUMN license_key TEXT;
ALTER TABLE projects ADD COLUMN client_segment TEXT;
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN access_expiry TIMESTAMP;
ALTER TABLE organizations ADD COLUMN support_level TEXT;
ALTER TABLE projects ADD COLUMN template_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN sync_status TEXT;
ALTER TABLE project_members ADD COLUMN manager_email TEXT;
ALTER TABLE organizations ADD COLUMN legal_entity_type TEXT;
ALTER TABLE projects ADD COLUMN sustainability_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependencies_list TEXT[];
ALTER TABLE project_members ADD COLUMN workspace_id TEXT;
ALTER TABLE organizations ADD COLUMN integration_id TEXT;
ALTER TABLE projects ADD COLUMN approval_date DATE;
ALTER TABLE project_tasks ADD COLUMN priority_level TEXT;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE organizations ADD COLUMN data_processing_region TEXT;
ALTER TABLE projects ADD COLUMN methodology TEXT;
ALTER TABLE project_tasks ADD COLUMN auto_close_after_days INTEGER;
ALTER TABLE project_members ADD COLUMN language_preference TEXT;
ALTER TABLE organizations ADD COLUMN cloud_provider TEXT;
ALTER TABLE projects ADD COLUMN architecture_type TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_members ADD COLUMN login_method TEXT;
ALTER TABLE organizations ADD COLUMN encryption_type TEXT;
ALTER TABLE projects ADD COLUMN security_policy_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN validation_rules TEXT;
ALTER TABLE project_members ADD COLUMN system_role_id INTEGER;
ALTER TABLE organizations ADD COLUMN terms_accepted BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN lifecycle_stage TEXT;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_members ADD COLUMN access_token_id TEXT;
ALTER TABLE organizations ADD COLUMN legacy_system_id TEXT;
ALTER TABLE projects ADD COLUMN marketing_campaign_id TEXT;
ALTER TABLE project_tasks ADD COLUMN related_url TEXT;
ALTER TABLE project_members ADD COLUMN last_login_ip TEXT;
ALTER TABLE organizations ADD COLUMN branding_color TEXT;
ALTER TABLE projects ADD COLUMN target_audience TEXT;
ALTER TABLE project_tasks ADD COLUMN template_version TEXT;
ALTER TABLE project_members ADD COLUMN device_id TEXT;
ALTER TABLE organizations ADD COLUMN security_level INTEGER;
ALTER TABLE projects ADD COLUMN progress_report_url TEXT;
ALTER TABLE project_tasks ADD COLUMN performance_metrics_id TEXT;
ALTER TABLE project_members ADD COLUMN auth_provider TEXT;
ALTER TABLE organizations ADD COLUMN industry_code TEXT;
ALTER TABLE projects ADD COLUMN deployment_frequency TEXT;
ALTER TABLE project_tasks ADD COLUMN test_coverage_pct INTEGER;
ALTER TABLE project_members ADD COLUMN secondary_email TEXT;
ALTER TABLE organizations ADD COLUMN timezone TEXT;
ALTER TABLE projects ADD COLUMN team_capacity_factor NUMERIC(3,2);
ALTER TABLE project_tasks ADD COLUMN severity_level TEXT;
ALTER TABLE project_members ADD COLUMN assigned_node_id TEXT;