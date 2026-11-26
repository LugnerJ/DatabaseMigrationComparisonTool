DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS employee_assignments;
DROP TABLE IF EXISTS project_metadata;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS department_resources;
DROP TABLE IF EXISTS company_assets;
DROP TABLE IF EXISTS client_contacts;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS department_leads;
DROP TABLE IF EXISTS user_roles;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE department_leads (
    lead_id SERIAL PRIMARY KEY,
    lead_name VARCHAR(255) NOT NULL,
    lead_email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary_grade INTEGER
);

CREATE TABLE user_roles (
    role_id SERIAL PRIMARY KEY,
    role_name VARCHAR(100) NOT NULL,
    access_level INTEGER
);

CREATE TABLE company_assets (
    asset_id SERIAL PRIMARY KEY,
    asset_code VARCHAR(50) UNIQUE,
    purchase_date TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    depreciation_rate NUMERIC(5, 2)
);

CREATE TABLE client_contacts (
    contact_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_resources (
    resource_id SERIAL PRIMARY KEY,
    resource_name VARCHAR(255),
    allocated_budget NUMERIC(15, 2),
    department_head_id INTEGER REFERENCES department_leads(lead_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    title VARCHAR(255),
    deadline DATE,
    priority_weight INTEGER
);

CREATE TABLE project_metadata (
    meta_id SERIAL PRIMARY KEY,
    project_codename VARCHAR(100),
    confidentiality_level VARCHAR(50),
    last_audit_date TIMESTAMP
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    log_entry TEXT,
    event_severity VARCHAR(20),
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_name VARCHAR(255),
    department_id INTEGER REFERENCES department_resources(resource_id),
    role_id INTEGER REFERENCES user_roles(role_id),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    task_name VARCHAR(255),
    task_description TEXT,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    assigned_by_id INTEGER REFERENCES department_leads(lead_id),
    complexity_score INTEGER,
    estimated_hours NUMERIC(10, 2),
    is_completed BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON department_leads TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON user_roles TO analyst_user;
GRANT SELECT ON company_assets TO analyst_user;
GRANT SELECT, INSERT ON client_contacts TO analyst_user;
GRANT SELECT ON department_resources TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO analyst_user;
GRANT SELECT ON project_metadata TO analyst_user;
GRANT SELECT, INSERT ON project_logs TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON employee_assignments TO analyst_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO analyst_user;

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_user;

ALTER TABLE department_leads ADD COLUMN location_code VARCHAR(10);
ALTER TABLE department_leads ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE department_leads ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE department_leads ADD COLUMN office_floor INTEGER;
ALTER TABLE department_leads ADD COLUMN last_review_score NUMERIC(4, 2);

ALTER TABLE user_roles ADD COLUMN role_description TEXT;
ALTER TABLE user_roles ADD COLUMN requires_mfa BOOLEAN DEFAULT TRUE;
ALTER TABLE user_roles ADD COLUMN internal_code VARCHAR(20);

ALTER TABLE company_assets ADD COLUMN maintenance_interval_days INTEGER;
ALTER TABLE company_assets ADD COLUMN last_service_date DATE;
ALTER TABLE company_assets ADD COLUMN vendor_name VARCHAR(200);

ALTER TABLE client_contacts ADD COLUMN company_name VARCHAR(255);
ALTER TABLE client_contacts ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE client_contacts ADD COLUMN preferred_language VARCHAR(10);

ALTER TABLE department_resources ADD COLUMN resource_type VARCHAR(50);
ALTER TABLE department_resources ADD COLUMN is_shared BOOLEAN DEFAULT FALSE;
ALTER TABLE department_resources ADD COLUMN inventory_count INTEGER;

ALTER TABLE project_milestones ADD COLUMN progress_percentage NUMERIC(5, 2);
ALTER TABLE project_milestones ADD COLUMN dependency_milestone_id INTEGER;

ALTER TABLE project_metadata ADD COLUMN tags TEXT;
ALTER TABLE project_metadata ADD COLUMN archived_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_metadata ADD COLUMN parent_project_id INTEGER;

ALTER TABLE project_logs ADD COLUMN user_responsible VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN source_ip_address VARCHAR(45);

ALTER TABLE employee_assignments ADD COLUMN skill_set_primary VARCHAR(100);
ALTER TABLE employee_assignments ADD COLUMN skill_set_secondary VARCHAR(100);
ALTER TABLE employee_assignments ADD COLUMN bonus_eligibility BOOLEAN DEFAULT TRUE;

ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN task_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_task_completion ON project_tasks(is_completed);
CREATE INDEX idx_lead_email ON department_leads(lead_email);
CREATE INDEX idx_assignment_dates ON employee_assignments(start_date, end_date);
CREATE INDEX idx_resource_name ON department_resources(resource_name);
CREATE INDEX idx_log_severity ON project_logs(event_severity);
CREATE INDEX idx_contact_name ON client_contacts(last_name, first_name);
CREATE INDEX idx_asset_code ON company_assets(asset_code);
CREATE INDEX idx_milestone_deadline ON project_milestones(deadline);
CREATE INDEX idx_role_name ON user_roles(role_name);
CREATE INDEX idx_meta_codename ON project_metadata(project_codename);