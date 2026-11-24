DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS user_projects;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users_auth;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_user;

CREATE TABLE users_auth (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_login_attempts INTEGER DEFAULT 0,
    mfa_enabled BOOLEAN DEFAULT FALSE,
    account_locked BOOLEAN DEFAULT FALSE
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY REFERENCES users_auth(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(512),
    location VARCHAR(200),
    website_url VARCHAR(200),
    theme_preference VARCHAR(50) DEFAULT 'light',
    notification_settings TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    slug VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    color_code VARCHAR(7),
    is_public BOOLEAN DEFAULT TRUE,
    created_by INTEGER REFERENCES users_auth(id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES users_auth(id),
    category_id INTEGER REFERENCES project_categories(id),
    title VARCHAR(255) NOT NULL,
    slug VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'draft',
    priority_level INTEGER DEFAULT 1,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    progress_percentage INTEGER DEFAULT 0,
    is_archived BOOLEAN DEFAULT FALSE,
    metadata_info TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES user_projects(id),
    assigned_to INTEGER REFERENCES users_auth(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    difficulty_rating INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    completed_at TIMESTAMP WITH TIME ZONE,
    is_urgent BOOLEAN DEFAULT FALSE,
    task_sequence_order INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE users_auth, user_profiles, user_projects, project_tasks TO app_user;
GRANT SELECT ON TABLE project_categories TO app_user;

ALTER TABLE users_auth ADD COLUMN password_rotation_date DATE;
ALTER TABLE users_auth ADD COLUMN recovery_email VARCHAR(255);
ALTER TABLE users_auth ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users_auth ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE users_auth ADD COLUMN user_agent TEXT;
ALTER TABLE users_auth ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE users_auth ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users_auth ADD COLUMN timezone VARCHAR(100);
ALTER TABLE users_auth ADD COLUMN bio_summary TEXT;
ALTER TABLE users_auth ADD COLUMN internal_notes TEXT;

ALTER TABLE user_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE user_profiles ADD COLUMN gender VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN education_level VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN skills_list TEXT;
ALTER TABLE user_profiles ADD COLUMN experience_years INTEGER;
ALTER TABLE user_profiles ADD COLUMN employment_status VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN company_name VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN job_title VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN city VARCHAR(100);

ALTER TABLE user_projects ADD COLUMN tag_list TEXT;
ALTER TABLE user_projects ADD COLUMN attachment_reference VARCHAR(512);
ALTER TABLE user_projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE user_projects ADD COLUMN invoice_number VARCHAR(100);
ALTER TABLE user_projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE user_projects ADD COLUMN tax_rate NUMERIC(5, 2);
ALTER TABLE user_projects ADD COLUMN discount_amount NUMERIC(10, 2);
ALTER TABLE user_projects ADD COLUMN total_cost NUMERIC(15, 2);
ALTER TABLE user_projects ADD COLUMN payment_status VARCHAR(50);
ALTER TABLE user_projects ADD COLUMN project_manager_id INTEGER;

ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN category_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN effort_log TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_comments TEXT;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN cost_rate_hourly NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN task_type VARCHAR(50);

INSERT INTO users_auth (username, password_hash, email) VALUES ('admin_user', 'iAmAHighlySecure!Password!1', 'admin@system.local');
INSERT INTO project_categories (name, slug, description) VALUES ('Development', 'dev', 'Software engineering tasks');
INSERT INTO project_categories (name, slug, description) VALUES ('Design', 'design', 'UI/UX and asset creation');
INSERT INTO project_categories (name, slug, description) VALUES ('Management', 'mgmt', 'Administrative and planning tasks');
INSERT INTO project_categories (name, slug, description) VALUES ('Testing', 'qa', 'Quality assurance and bug fixing');
INSERT INTO project_categories (name, slug, description) VALUES ('Research', 'rsch', 'Data analysis and exploration');
INSERT INTO project_categories (name, slug, description) VALUES ('Marketing', 'mkt', 'Promotion and outreach campaigns');
INSERT INTO project_categories (name, slug, description) VALUES ('Support', 'supp', 'Customer assistance activities');
INSERT INTO project_categories (name, slug, description) VALUES ('Ops', 'ops', 'Infrastructure and operations');
INSERT INTO project_categories (name, slug, description) VALUES ('Finance', 'fin', 'Budgeting and accounting');
INSERT INTO project_categories (name, slug, description) VALUES ('Sales', 'sales', 'Revenue generation and leads');