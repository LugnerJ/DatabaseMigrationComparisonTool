DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS users;

DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS read_only_role;

DROP USER IF EXISTS alice_dev;
DROP USER IF EXISTS bob_manager;
DROP USER IF EXISTS charlie_guest;

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(100) UNIQUE,
    headquarters_city VARCHAR(100),
    annual_revenue NUMERIC(15, 2),
    contact_email VARCHAR(255)
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    role_type VARCHAR(50),
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    bio TEXT,
    account_status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(org_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255),
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    tags VARCHAR(255),
    created_by INTEGER REFERENCES users(user_id)
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE read_only_role;

CREATE USER alice_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER charlie_guest WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT developer_role TO alice_dev;
GRANT manager_role TO bob_manager;
GRANT read_only_role TO charlie_guest;

GRANT SELECT, INSERT, UPDATE ON users TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20) DEFAULT 'dark';
ALTER TABLE users ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN locked_until TIMESTAMP;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE users ADD COLUMN bio_length INTEGER;
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN slack_id VARCHAR(100);
ALTER TABLE users ADD COLUMN github_username VARCHAR(100);
ALTER TABLE users ADD COLUMN jira_id VARCHAR(100);
ALTER TABLE users ADD COLUMN linked_in_profile VARCHAR(255);

ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN quality_assurance_lead VARCHAR(100);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN deployment_url TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN governance_policy VARCHAR(255);
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN retention_days INTEGER DEFAULT 365;
ALTER TABLE projects ADD COLUMN owner_team VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_currency VARCHAR(3);
ALTER TABLE projects ADD COLUMN tax_vat_rate NUMERIC(5, 2);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN complexity_multiplier NUMERIC(3, 2);
ALTER TABLE project_tasks ADD COLUMN attachment_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN comment_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN resolution_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN root_cause_category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN business_impact_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN engineering_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN customer_facing_desc TEXT;
ALTER TABLE project_tasks ADD COLUMN is_subtask BOOLEAN DEFAULT FALSE