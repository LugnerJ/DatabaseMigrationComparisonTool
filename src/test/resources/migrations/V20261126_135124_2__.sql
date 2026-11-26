DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS admin_user;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);

CREATE ROLE admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;

INSERT INTO departments (name, code, budget) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget) VALUES ('Marketing', 'MKT', 250000.00);
INSERT INTO departments (name, code, budget) VALUES ('HR', 'HRM', 150000.00);

INSERT INTO users (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_mark', 'bob@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('charlie_hr', 'charlie@company.com', 3);

INSERT INTO projects (name, manager_id, status) VALUES ('Cloud Migration', 1, 'active');
INSERT INTO projects (name, manager_id, status) VALUES ('Q3 Campaign', 2, 'active');

INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Setup VPC', 'Configure network rules', 1);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (2, 'Design Assets', 'Create ad banners', 2);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'VPC setup is pending approvals');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Design phase initiated');

INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 2, 'Campaign Lead');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN head_of_department VARCHAR(100);
ALTER TABLE team_members ADD COLUMN availability_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN profile_bio TEXT;
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(255);
ALTER TABLE team_members ADD COLUMN skill_set TEXT[];
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE team_members ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(20);
ALTER TABLE team_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN authentication_method VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT TRUE;
ALTER TABLE team_members ADD COLUMN date_of_birth DATE;
ALTER TABLE project_assignments ADD COLUMN status_tracking VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE departments ADD COLUMN fiscal_year_start INTEGER;
ALTER TABLE team_members ADD COLUMN manager_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN billing_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(5, 2);
ALTER TABLE users ADD COLUMN timezone VARCHAR(100);
ALTER TABLE tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN access_group_id INTEGER;
ALTER TABLE team_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN approval_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN thread_id UUID;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN validation_logic TEXT;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE team_members ADD COLUMN emergency_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_id INTEGER;
ALTER TABLE task_comments ADD COLUMN version_id INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE departments ADD COLUMN site_id INTEGER;
ALTER TABLE team_members ADD COLUMN office_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE task_comments ADD COLUMN platform_source VARCHAR(50);
ALTER TABLE users ADD COLUMN tenure_start_date DATE;
ALTER TABLE tasks ADD COLUMN sprint_cycle VARCHAR(50);
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE departments ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE team_members ADD COLUMN workspace_location VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN reference_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN roadmap_url VARCHAR(500);
ALTER TABLE departments ADD COLUMN cost_code VARCHAR(20);
ALTER TABLE team_members ADD COLUMN emergency_contact_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN daily_limit_hours NUMERIC(4, 1);
ALTER TABLE task_comments ADD COLUMN character_count INTEGER;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN auto_close_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT[];
ALTER TABLE departments ADD COLUMN location_geo_code VARCHAR(50);
ALTER TABLE team_members ADD COLUMN clearance_expiry DATE;
ALTER TABLE project_assignments ADD COLUMN time_zone_offset VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN content_type VARCHAR(20);
ALTER TABLE users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN migration_status VARCHAR(50);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE departments ADD COLUMN global_region_id INTEGER;
ALTER TABLE team_members ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN task_authorization BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN display_order INTEGER;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE departments ADD COLUMN reporting_line_id INTEGER;
ALTER TABLE team_members ADD COLUMN work_type VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN milestone_access BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN moderation_flag BOOLEAN DEFAULT FALSE