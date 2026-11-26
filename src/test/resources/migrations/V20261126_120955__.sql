DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS app_user;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    phone_number VARCHAR(20),
    address_street VARCHAR(255),
    address_city VARCHAR(100),
    address_zip VARCHAR(20),
    birth_date DATE,
    department_code VARCHAR(10),
    office_location VARCHAR(100),
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20),
    is_verified BOOLEAN DEFAULT FALSE,
    updated_at TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_score INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES system_users(user_id),
    client_name VARCHAR(255),
    is_confidential BOOLEAN DEFAULT FALSE,
    category_id INTEGER,
    tags VARCHAR(500)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    task_title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER,
    priority_level VARCHAR(20),
    milestone_name VARCHAR(100),
    dependency_task_id INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE analyst_role;

CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON system_users TO manager_role;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;

GRANT SELECT ON system_users TO analyst_role;
GRANT SELECT ON user_profiles TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

GRANT manager_role TO app_user;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@example.com');

INSERT INTO projects (project_name, budget, status) VALUES ('Alpha', 100000.00, 'active');

INSERT INTO user_profiles (user_id, first_name, last_name) 
SELECT user_id, 'System', 'Admin' FROM system_users WHERE username = 'admin_user';

INSERT INTO project_tasks (project_id, task_title) 
SELECT project_id, 'Initial Setup' FROM projects WHERE project_name = 'Alpha';

ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN alternate_email VARCHAR(255);
ALTER TABLE system_users ADD COLUMN country_code VARCHAR(5);
ALTER TABLE system_users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE system_users ADD COLUMN language_pref VARCHAR(10);
ALTER TABLE system_users ADD COLUMN theme_setting VARCHAR(20);
ALTER TABLE system_users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE system_users ADD COLUMN notification_pref BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN mfa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN api_key VARCHAR(255);
ALTER TABLE system_users ADD COLUMN recovery_code VARCHAR(255);
ALTER TABLE system_users ADD COLUMN account_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN internal_notes TEXT;
ALTER TABLE system_users ADD COLUMN supervisor_id INTEGER;
ALTER TABLE system_users ADD COLUMN salary_grade INTEGER;
ALTER TABLE system_users ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE system_users ADD COLUMN work_email VARCHAR(255);
ALTER TABLE system_users ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE system_users ADD COLUMN skills_list TEXT;
ALTER TABLE system_users ADD COLUMN certifications TEXT;

ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_list TEXT;
ALTER TABLE projects ADD COLUMN methodology VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN review_date DATE;
ALTER TABLE projects ADD COLUMN completion_date DATE;
ALTER TABLE projects ADD COLUMN parent_project_id INTEGER;
ALTER TABLE projects ADD COLUMN created_by INTEGER;
ALTER TABLE projects ADD COLUMN updated_by INTEGER;
ALTER TABLE projects ADD COLUMN public_notes TEXT;
ALTER TABLE projects ADD COLUMN private_notes TEXT;
ALTER TABLE projects ADD COLUMN client_contact_id INTEGER;
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN quality_rating INTEGER;
ALTER TABLE projects ADD COLUMN resource_requirements TEXT;

ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_points INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN testing_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN qa_owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN comments_thread TEXT;
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN effort_variance INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_weight INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_recurring BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN recurring_interval VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN original_due_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN rework_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN peer_review_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE project_tasks ADD COLUMN definition_of_done TEXT;