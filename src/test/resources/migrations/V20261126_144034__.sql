DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS organizations;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS data_analyst;
CREATE TABLE organizations (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    industry TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    website_url TEXT,
    headquarters_city TEXT,
    employee_count INTEGER,
    tax_id TEXT UNIQUE
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    organization_id INTEGER REFERENCES organizations(id),
    bio TEXT,
    phone_number TEXT,
    birth_date DATE,
    last_login TIMESTAMP WITH TIME ZONE,
    is_verified BOOLEAN DEFAULT FALSE,
    registration_ip TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INTEGER REFERENCES organizations(id),
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER,
    status TEXT,
    manager_id INTEGER REFERENCES users_profiles(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    weekly_hours_allocated INTEGER,
    UNIQUE(project_id, user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    priority_weight INTEGER DEFAULT 1,
    estimated_points INTEGER,
    created_by INTEGER REFERENCES users_profiles(user_id),
    updated_at TIMESTAMP WITH TIME ZONE
);
CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON organizations TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_admin;
GRANT SELECT ON organizations TO data_analyst;
GRANT SELECT ON users_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
ALTER TABLE organizations ADD COLUMN internal_code TEXT;
ALTER TABLE organizations ADD COLUMN region TEXT;
ALTER TABLE organizations ADD COLUMN last_audit_date DATE;
ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE users_profiles ADD COLUMN department TEXT;
ALTER TABLE users_profiles ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE projects ADD COLUMN category_tag TEXT;
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN color_code TEXT;
INSERT INTO organizations (name, industry, tax_id) VALUES ('Global Tech', 'Software', 'TX-998877');
INSERT INTO users_profiles (username, email, internal_rank) VALUES ('admin_user', 'admin@globaltech.com', 1);
INSERT INTO projects (title, budget, status) VALUES ('Cloud Migration', 500000.00, 'in-progress');
INSERT INTO project_tasks (title, project_id) VALUES ('Define Infrastructure', 1);
INSERT INTO organizations (name, industry, tax_id) VALUES ('Data Stream Inc', 'Consulting', 'TX-112233');
INSERT INTO users_profiles (username, email, internal_rank) VALUES ('analyst_01', 'analyst@datastream.com', 5);
INSERT INTO projects (title, budget, status) VALUES ('Analytics Dashboard', 120000.00, 'planning');
INSERT INTO project_tasks (title, project_id) VALUES ('Setup ETL', 2);
INSERT INTO organizations (name, industry, tax_id) VALUES ('Eco Systems', 'Sustainability', 'TX-554433');
INSERT INTO users_profiles (username, email, internal_rank) VALUES ('user_eco', 'eco@system.com', 10);
INSERT INTO projects (title, budget, status) VALUES ('Solar Grid', 850000.00, 'active');
INSERT INTO project_tasks (title, project_id) VALUES ('Hardware Testing', 3);
INSERT INTO organizations (name, industry, tax_id) VALUES ('Future Finance', 'Banking', 'TX-009911');
INSERT INTO users_profiles (username, email, internal_rank) VALUES ('banker_fin', 'finance@future.com', 2);
INSERT INTO projects (title, budget, status) VALUES ('Ledger Audit', 300000.00, 'pending');
INSERT INTO project_tasks (title, project_id) VALUES ('Balance Check', 4);
INSERT INTO organizations (name, industry, tax_id) VALUES ('Modern Retail', 'Commerce', 'TX-445566');
INSERT INTO users_profiles (username, email, internal_rank) VALUES ('retail_mgr', 'retail@modern.com', 3);
INSERT INTO projects (title, budget, status) VALUES ('Web Shop', 250000.00, 'active');
INSERT INTO project_tasks (title, project_id) VALUES ('Checkout Logic', 5);