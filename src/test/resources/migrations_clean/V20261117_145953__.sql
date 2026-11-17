DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS service_user_alpha;
DROP USER IF EXISTS service_user_beta;

CREATE TABLE organizations (
    org_id INT PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    contact_email VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(100),
    industry_sector VARCHAR(100),
    hq_country VARCHAR(50),
    employee_count INT
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority_level SMALLINT,
    project_lead VARCHAR(100),
    description TEXT,
    department_code VARCHAR(10),
    tags TEXT[]
);

CREATE TABLE project_members (
    member_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    full_name VARCHAR(255),
    email VARCHAR(255),
    role_title VARCHAR(100),
    joining_date DATE,
    is_internal BOOLEAN,
    clearance_level INT,
    manager_id INT
);

CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INT REFERENCES project_members(member_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    complexity_score INT,
    risk_factor FLOAT,
    category_label VARCHAR(50)
);

CREATE USER service_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER service_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON organizations TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user_alpha;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user_alpha;

GRANT SELECT ON organizations TO service_user_beta;
GRANT SELECT ON projects TO service_user_beta;
GRANT SELECT ON project_members TO service_user_beta;
GRANT SELECT ON project_tasks TO service_user_beta;

ALTER TABLE organizations ADD COLUMN meta_data TEXT;
ALTER TABLE organizations ADD COLUMN internal_notes TEXT;
ALTER TABLE organizations ADD COLUMN fiscal_year_start DATE;
ALTER TABLE organizations ADD COLUMN region_code VARCHAR(10);
ALTER TABLE organizations ADD COLUMN audit_trail_id UUID;
ALTER TABLE organizations ADD COLUMN retention_policy VARCHAR(50);
ALTER TABLE organizations ADD COLUMN compliance_level INT;
ALTER TABLE organizations ADD COLUMN portal_url TEXT;
ALTER TABLE organizations ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE organizations ADD COLUMN parent_org_id INT;

ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN environment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN migration_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN backup_frequency_days INT;
ALTER TABLE projects ADD COLUMN auto_delete_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN access_scope VARCHAR(50);
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(20);
ALTER TABLE projects ADD COLUMN last_backup_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN encryption_key_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN audit_logging_enabled BOOLEAN DEFAULT TRUE;

ALTER TABLE project_members ADD COLUMN security_clearance_token VARCHAR(255);
ALTER TABLE project_members ADD COLUMN last_login_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN authentication_method VARCHAR(20);
ALTER TABLE project_members ADD COLUMN mfa_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE project_members ADD COLUMN notification_preferences JSON;
ALTER TABLE project_members ADD COLUMN session_timeout_minutes INT;
ALTER TABLE project_members ADD COLUMN temporary_access_expiry TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_members ADD COLUMN emergency_contact_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN skills_inventory TEXT[];

ALTER TABLE project_tasks ADD COLUMN priority_weight INT;
ALTER TABLE project_tasks ADD COLUMN blockers_list INT[];
ALTER TABLE project_tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_checksum VARCHAR(64);
ALTER TABLE project_tasks ADD COLUMN auto_assign_enabled BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN notification_channel VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN escalation_path VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN archival_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;