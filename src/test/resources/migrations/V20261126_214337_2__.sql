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
    is_active BOOLEAN DEFAULT TRUE,
    region_code CHAR(3)
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE,
    role_type VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to_member_id INTEGER REFERENCES project_members(member_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    notes TEXT
);
INSERT INTO organizations (org_id, org_name, region_code) VALUES (1, 'Global Tech Solutions', 'USA');
INSERT INTO organizations (org_id, org_name, region_code) VALUES (2, 'European Logistics', 'EUR');
INSERT INTO organizations (org_id, org_name, region_code) VALUES (3, 'Asia Softworks', 'JPN');
INSERT INTO projects (project_id, org_id, title, budget) VALUES (101, 1, 'Cloud Migration Phase 1', 50000.00);
INSERT INTO projects (project_id, org_id, title, budget) VALUES (102, 2, 'Fleet Management System', 75000.50);
INSERT INTO projects (project_id, org_id, title, budget) VALUES (103, 3, 'Mobile App Refactor', 25000.00);
INSERT INTO project_members (member_id, project_id, full_name, email) VALUES (1, 101, 'Alice Smith', 'alice@tech.com');
INSERT INTO project_members (member_id, project_id, full_name, email) VALUES (2, 101, 'Bob Johnson', 'bob@tech.com');
INSERT INTO project_members (member_id, project_id, full_name, email) VALUES (3, 102, 'Charlie Brown', 'charlie@logistics.com');
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to_member_id) VALUES (1001, 101, 'Initialize Database', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to_member_id) VALUES (1002, 101, 'Configure Servers', 2);
INSERT INTO project_tasks (task_id, project_id, task_name, assigned_to_member_id) VALUES (1003, 102, 'GPS Integration', 3);
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
ALTER TABLE organizations ADD COLUMN meta_data TEXT;
ALTER TABLE projects ADD COLUMN last_reviewed_by VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE organizations ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN version_number INTEGER;
ALTER TABLE project_members ADD COLUMN department VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN attachment_url TEXT;
ALTER TABLE organizations ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_members ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE organizations ADD COLUMN parent_org_id INTEGER;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE organizations ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE project_members ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN;
ALTER TABLE organizations ADD COLUMN billing_address TEXT;
ALTER TABLE projects ADD COLUMN launch_phase VARCHAR(50);
ALTER TABLE project_members ADD COLUMN skill_set TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_cost NUMERIC(10, 2);
ALTER TABLE organizations ADD COLUMN currency_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE organizations ADD COLUMN ceo_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN roadmap_url TEXT;
ALTER TABLE project_members ADD COLUMN start_date DATE;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE organizations ADD COLUMN industry_sector VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN alternate_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE organizations ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN feedback_url TEXT;
ALTER TABLE project_members ADD COLUMN active_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE organizations ADD COLUMN employee_count INTEGER;
ALTER TABLE projects ADD COLUMN sprint_frequency VARCHAR(50);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE organizations ADD COLUMN stock_symbol VARCHAR(10);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE project_members ADD COLUMN language_preference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN quality_gate_status VARCHAR(50);
ALTER TABLE organizations ADD COLUMN web_url TEXT;
ALTER TABLE projects ADD COLUMN quality_assurance_lead VARCHAR(100);
ALTER TABLE project_members ADD COLUMN badge_number VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE organizations ADD COLUMN founded_year INTEGER;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_members ADD COLUMN training_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN verification_code VARCHAR(50);
ALTER TABLE organizations ADD COLUMN headquarters_city VARCHAR(100);
ALTER TABLE projects ADD COLUMN meeting_cadence VARCHAR(50);
ALTER TABLE project_members ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_time_hours NUMERIC(10, 2);
ALTER TABLE organizations ADD COLUMN annual_revenue NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN internal_priority_rank INTEGER;
ALTER TABLE project_members ADD COLUMN access_key VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE organizations ADD COLUMN legal_registration_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE project_members ADD COLUMN clearance_expiry DATE;
ALTER TABLE project_tasks ADD COLUMN target_release_version VARCHAR(50)