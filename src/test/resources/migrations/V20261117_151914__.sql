DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_app_user;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    bio TEXT,
    profile_picture_url VARCHAR(500),
    metadata_json TEXT
);

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(255) NOT NULL,
    registration_number VARCHAR(100) UNIQUE,
    founded_date DATE,
    industry VARCHAR(100),
    tax_id VARCHAR(50),
    website_url VARCHAR(255),
    hq_address TEXT,
    contact_email VARCHAR(255),
    is_verified BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES app_users(user_id),
    budget NUMERIC(15, 2),
    location_code VARCHAR(10),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    company_id INTEGER REFERENCES companies(company_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    description TEXT,
    priority_level INTEGER,
    budget_allocated NUMERIC(15, 2),
    actual_spend NUMERIC(15, 2),
    client_contact VARCHAR(255),
    internal_notes TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    role_title VARCHAR(100),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    hourly_rate NUMERIC(10, 2)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES app_users(user_id),
    task_name VARCHAR(255) NOT NULL,
    due_date DATE,
    estimated_hours INTEGER,
    completed_at TIMESTAMP WITH TIME ZONE,
    difficulty_score INTEGER,
    task_tags VARCHAR(100)[],
    comments TEXT
);

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app_user;

INSERT INTO app_users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@corp.local', 'System', 'Admin');
INSERT INTO companies (company_name, industry) VALUES ('Global Tech Solutions', 'Software Development');

ALTER TABLE app_users ADD COLUMN IF NOT EXISTS timezone VARCHAR(50) DEFAULT 'UTC';
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(5) DEFAULT 'en';
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS notification_settings TEXT DEFAULT 'all';
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS security_level INTEGER DEFAULT 1;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS account_status VARCHAR(20) DEFAULT 'active';
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS login_count INTEGER DEFAULT 0;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS recovery_email VARCHAR(255);
ALTER TABLE app_users ADD COLUMN IF NOT EXISTS user_theme VARCHAR(20) DEFAULT 'light';

ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS complexity_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS funding_source VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS compliance_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS audit_trail_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category_id INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS milestone_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS delivery_phase VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS review_cycle_days INTEGER;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS primary_stakeholder VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS urgency_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS quality_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS work_log_hours NUMERIC(10, 2) DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS external_reference VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS sprint_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS blocker_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS reviewer_id INTEGER;

ALTER TABLE companies ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS parent_company_id INTEGER;
ALTER TABLE companies ADD COLUMN IF NOT EXISTS fiscal_year_end VARCHAR(10);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS employee_count INTEGER;
ALTER TABLE companies ADD COLUMN IF NOT EXISTS revenue_tier VARCHAR(20);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS headquarters_country VARCHAR(100);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS contact_phone VARCHAR(20);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS fax_number VARCHAR(20);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS social_media_link VARCHAR(255);
ALTER TABLE companies ADD COLUMN IF NOT EXISTS mission_statement TEXT;
ALTER TABLE companies ADD COLUMN IF NOT EXISTS corporate_tier INTEGER DEFAULT 1;