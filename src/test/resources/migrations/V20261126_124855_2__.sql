DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    founded_date DATE,
    industry_sector VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    tax_identifier VARCHAR(50),
    headquarters_address VARCHAR(500),
    contact_email VARCHAR(255),
    revenue_last_year NUMERIC(20, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE company_departments (
    department_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    department_name VARCHAR(255) NOT NULL,
    cost_center_code VARCHAR(50),
    manager_name VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    floor_number INTEGER,
    building_code VARCHAR(10)
);
CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    role_level INTEGER DEFAULT 1,
    is_locked BOOLEAN DEFAULT FALSE,
    last_login_date TIMESTAMP,
    profile_bio TEXT,
    preferred_language VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    project_status VARCHAR(50),
    priority_level INTEGER,
    budget_limit NUMERIC(15, 2),
    description TEXT,
    owner_id INTEGER REFERENCES app_users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100),
    hours_allocated_per_week INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES app_users(user_id),
    task_name VARCHAR(255) NOT NULL,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    difficulty_score INTEGER,
    notes TEXT,
    priority_indicator VARCHAR(20),
    estimated_duration_hours INTEGER
);
GRANT SELECT, INSERT, UPDATE, DELETE ON companies TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON company_departments TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON app_users TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
INSERT INTO companies (name, industry_sector, tax_identifier) VALUES ('Tech Corp', 'Software', 'TC-12345');
INSERT INTO app_users (username, email, role_level) VALUES ('admin_user', 'admin@techcorp.local', 10);
INSERT INTO projects (project_name, project_status, priority_level) VALUES ('Alpha Project', 'In Progress', 1);
ALTER TABLE companies ADD COLUMN website_url VARCHAR(255);
ALTER TABLE company_departments ADD COLUMN region_code VARCHAR(5);
ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE companies ADD COLUMN registration_number VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN capacity_limit INTEGER;
ALTER TABLE app_users ADD COLUMN security_clearance_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE companies ADD COLUMN country_code VARCHAR(5);
ALTER TABLE company_departments ADD COLUMN is_remote_friendly BOOLEAN;
ALTER TABLE app_users ADD COLUMN mfa_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE companies ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE company_departments ADD COLUMN office_lat NUMERIC(10, 6);
ALTER TABLE company_departments ADD COLUMN office_long NUMERIC(10, 6);
ALTER TABLE app_users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN legal_clause_reference VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE companies ADD COLUMN annual_tax_year INTEGER;
ALTER TABLE company_departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE app_users ADD COLUMN primary_team_id INTEGER;
ALTER TABLE projects ADD COLUMN sustainability_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN automated_test_result VARCHAR(50);
ALTER TABLE companies ADD COLUMN parent_company_id INTEGER;
ALTER TABLE company_departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE app_users ADD COLUMN account_expiry_date DATE;
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN resource_group_id INTEGER;
ALTER TABLE companies ADD COLUMN stock_ticker VARCHAR(10);
ALTER TABLE company_departments ADD COLUMN operating_hours_start TIME;
ALTER TABLE company_departments ADD COLUMN operating_hours_end TIME;
ALTER TABLE app_users ADD COLUMN timezone_offset INTEGER;
ALTER TABLE projects ADD COLUMN external_contract_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN quality_assurance_note TEXT;
ALTER TABLE companies ADD COLUMN corporate_tier_level INTEGER;
ALTER TABLE company_departments ADD COLUMN disaster_recovery_site VARCHAR(255);
ALTER TABLE app_users ADD COLUMN ip_whitelist_enabled BOOLEAN;
ALTER TABLE projects ADD COLUMN market_impact_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN hardware_requirement_code VARCHAR(50)