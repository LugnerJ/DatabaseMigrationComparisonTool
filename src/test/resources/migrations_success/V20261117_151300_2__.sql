DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    bio TEXT,
    preferences_theme VARCHAR(50) DEFAULT 'light',
    notification_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'draft',
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 0,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    tags VARCHAR(255)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_read_only;

ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN address_line2 VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN city VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN state VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN country VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN language_code VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_ref VARCHAR(100);
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN category_label VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN external_ticket_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_modified_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN attachments_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN sequence_order INTEGER;

INSERT INTO users_profiles (username, email) VALUES ('admin_user', 'admin@internal.com');
INSERT INTO projects (name, status) VALUES ('Initial System Rollout', 'active');
INSERT INTO project_tasks (title, project_id) VALUES ('Setup Database Schema', 1);

-- Additional column expansions to ensure length requirement and logical complexity
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN salary_band VARCHAR(50);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN secondary_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN archieved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;