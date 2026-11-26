DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    org_id INTEGER PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    region_code VARCHAR(10),
    headquarters_address TEXT,
    contact_email VARCHAR(255),
    fiscal_year_start INTEGER,
    tax_identifier VARCHAR(50)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    project_status VARCHAR(50),
    priority_level INTEGER,
    description TEXT,
    owner_id INTEGER,
    created_by VARCHAR(100),
    version_number INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    external_reference_id VARCHAR(100),
    tags TEXT[]
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_identifier VARCHAR(100),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER,
    department_code VARCHAR(50),
    last_login TIMESTAMP WITH TIME ZONE,
    status_flag CHAR(1)
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to VARCHAR(100),
    deadline DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_priority VARCHAR(20),
    parent_task_id INTEGER,
    completion_percentage INTEGER,
    notes TEXT,
    is_blocked BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE,
    updated_at TIMESTAMP WITH TIME ZONE,
    category VARCHAR(100),
    quality_score INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
INSERT INTO organizations (org_id, org_name, region_code) VALUES (1, 'Alpha Corp', 'US-EAST');
INSERT INTO organizations (org_id, org_name, region_code) VALUES (2, 'Beta Industries', 'EU-WEST');
INSERT INTO organizations (org_id, org_name, region_code) VALUES (3, 'Gamma Global', 'APAC');
INSERT INTO projects (project_id, org_id, project_name, budget) VALUES (101, 1, 'Infrastructure Upgrade', 50000.00);
INSERT INTO projects (project_id, org_id, project_name, budget) VALUES (102, 1, 'Security Patching', 12000.50);
INSERT INTO projects (project_id, org_id, project_name, budget) VALUES (103, 2, 'Migration Project', 75000.00);
INSERT INTO projects (project_id, org_id, project_name, budget) VALUES (104, 3, 'Data Warehouse', 250000.00);
INSERT INTO project_members (member_id, project_id, user_identifier, role_name) VALUES (1, 101, 'john_doe', 'ADMIN');
INSERT INTO project_members (member_id, project_id, user_identifier, role_name) VALUES (2, 101, 'jane_smith', 'DEVELOPER');
INSERT INTO project_members (member_id, project_id, user_identifier, role_name) VALUES (3, 103, 'bob_jones', 'MANAGER');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1001, 101, 'Server Setup', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1002, 101, 'Network Config', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1003, 103, 'Data Mapping', 120);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1004, 104, 'Schema Design', 80);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1005, 104, 'ETL Pipeline', 200);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1006, 102, 'Firewall Rules', 15);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1007, 102, 'Access Control', 25);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1008, 101, 'Load Testing', 30);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1009, 103, 'UAT Testing', 50);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1010, 104, 'Dashboard UI', 60);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1011, 101, 'Deployment Prep', 10);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1012, 102, 'Patch Verification', 5);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1013, 103, 'Bug Fixing', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1014, 104, 'Reporting Module', 90);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1015, 101, 'Post-Launch Audit', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1016, 102, 'Vulnerability Scan', 15);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1017, 103, 'System Training', 30);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1018, 104, 'API Documentation', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1019, 101, 'Support Transition', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (1020, 102, 'Compliance Report', 25);
ALTER TABLE organizations ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_order INTEGER;
ALTER TABLE project_members ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE organizations ALTER COLUMN org_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN user_identifier SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE organizations ADD COLUMN last_audit_date DATE;
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE project_members ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_weight FLOAT;
ALTER TABLE organizations ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN recurrence_cycle VARCHAR(50);
ALTER TABLE organizations ADD COLUMN billing_cycle_days INTEGER;
ALTER TABLE projects ADD COLUMN auto_archive_date DATE;
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN automated_testing_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE organizations ADD COLUMN tenant_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_group VARCHAR(100);
ALTER TABLE project_members ADD COLUMN skills_list TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_factor FLOAT;
ALTER TABLE organizations ADD COLUMN support_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_target_date DATE;
ALTER TABLE project_members ADD COLUMN certifications TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_ids TEXT;
ALTER TABLE organizations ADD COLUMN data_retention_policy_days INTEGER;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_members ADD COLUMN hire_date DATE;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE organizations ADD COLUMN domain_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN primary_technology_stack VARCHAR(100);
ALTER TABLE project_members ADD COLUMN clearance_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN impact_score INTEGER;
ALTER TABLE organizations ADD COLUMN encryption_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN project_visibility VARCHAR(20);
ALTER TABLE project_members ADD COLUMN manager_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_type VARCHAR(20);
ALTER TABLE organizations ADD COLUMN license_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN billing_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN availability_percent INTEGER;
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(20);
ALTER TABLE organizations ADD COLUMN partner_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN team_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE organizations ADD COLUMN tier_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_manager_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(20)