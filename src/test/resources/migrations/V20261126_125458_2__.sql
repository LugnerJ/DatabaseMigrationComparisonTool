DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS service_user;
CREATE USER service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(100),
    contact_email VARCHAR(255),
    region_code VARCHAR(10),
    annual_revenue NUMERIC(15, 2),
    headquarters_address TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    organization_id INTEGER NOT NULL REFERENCES organizations(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    internal_ref_id VARCHAR(50) UNIQUE
);
CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    username VARCHAR(100) NOT NULL,
    role_type VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    clearance_level INTEGER,
    assigned_department VARCHAR(100)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to_user VARCHAR(100),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_rank INTEGER
);
INSERT INTO organizations (name, contact_email, region_code, annual_revenue) VALUES ('Alpha Corp', 'contact@alpha.com', 'US', 5000000.00);
INSERT INTO organizations (name, contact_email, region_code, annual_revenue) VALUES ('Beta Solutions', 'info@beta.com', 'EU', 250000.50);
INSERT INTO projects (organization_id, title, status, budget_allocated) VALUES (1, 'Infrastructure Upgrade', 'IN_PROGRESS', 150000.00);
INSERT INTO projects (organization_id, title, status, budget_allocated) VALUES (1, 'Cloud Migration', 'PLANNED', 75000.00);
INSERT INTO projects (organization_id, title, status, budget_allocated) VALUES (2, 'Website Overhaul', 'COMPLETED', 12000.00);
INSERT INTO project_members (project_id, username, role_type, is_lead) VALUES (1, 'admin_user', 'MANAGER', TRUE);
INSERT INTO project_members (project_id, username, role_type, is_lead) VALUES (1, 'dev_user', 'DEVELOPER', FALSE);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, severity_rank) VALUES (1, 'Network Setup', 40, 35, 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, severity_rank) VALUES (1, 'Security Audit', 20, 22, 2);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, severity_rank) VALUES (2, 'API Design', 50, 48, 1);
INSERT INTO project_tasks (project_id, task_name, estimated_hours, actual_hours, severity_rank) VALUES (3, 'UI Refactoring', 30, 30, 3);
GRANT SELECT, INSERT, UPDATE ON organizations TO service_user;
GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;
ALTER TABLE organizations ADD COLUMN metadata_info TEXT;
ALTER TABLE organizations ADD COLUMN version_number INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN last_updated_by VARCHAR(100);
ALTER TABLE project_members ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN external_ticket_id VARCHAR(50);
ALTER TABLE organizations ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE organizations ADD COLUMN verified_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN requires_review BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN work_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN approval_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN approved_by VARCHAR(100);
ALTER TABLE organizations ADD COLUMN risk_rating INTEGER;
ALTER TABLE organizations ADD COLUMN fiscal_year_start DATE;
ALTER TABLE projects ADD COLUMN client_feedback TEXT;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN skills_list TEXT;
ALTER TABLE project_members ADD COLUMN certifications TEXT;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_category VARCHAR(50);
ALTER TABLE organizations ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE organizations ADD COLUMN is_public_listed BOOLEAN;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE project_members ADD COLUMN access_token VARCHAR(256);
ALTER TABLE project_members ADD COLUMN last_access_ip VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE organizations ADD COLUMN audit_trail_id VARCHAR(50);
ALTER TABLE organizations ADD COLUMN registration_date DATE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE project_members ADD COLUMN full_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN escalation_path TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE organizations ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE organizations ADD COLUMN data_retention_period INTEGER;
ALTER TABLE projects ADD COLUMN primary_technology VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN story_points INTEGER;
ALTER TABLE organizations ADD COLUMN sector_type VARCHAR(100);
ALTER TABLE organizations ADD COLUMN founding_date DATE;
ALTER TABLE projects ADD COLUMN pipeline_stage VARCHAR(50);
ALTER TABLE projects ADD COLUMN team_capacity_units INTEGER;
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN work_type VARCHAR(50);
ALTER TABLE organizations ADD COLUMN website_url TEXT;
ALTER TABLE organizations ADD COLUMN stock_symbol VARCHAR(10);
ALTER TABLE projects ADD COLUMN license_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_date DATE;
ALTER TABLE project_members ADD COLUMN timezone_offset INTEGER;
ALTER TABLE project_members ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN completion_verification VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE organizations ADD COLUMN parent_organization_id INTEGER;
ALTER TABLE organizations ADD COLUMN total_employees INTEGER;
ALTER TABLE projects ADD COLUMN project_owner_id INTEGER;
ALTER TABLE projects ADD COLUMN secondary_stakeholder VARCHAR(255);
ALTER TABLE project_members ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN onboarding_complete BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN is_automated BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN automation_script_ref VARCHAR(255)