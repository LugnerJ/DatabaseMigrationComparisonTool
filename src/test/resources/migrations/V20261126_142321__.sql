DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_readonly;

CREATE TABLE users_app (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    owner_id INTEGER REFERENCES users_app(user_id),
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_categories (
    category_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    category_name VARCHAR(100) NOT NULL,
    metadata_info TEXT
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    permissions_level INTEGER
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users_app(user_id),
    title VARCHAR(250) NOT NULL,
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    tags VARCHAR(500),
    progress_percentage INTEGER DEFAULT 0,
    created_by INTEGER REFERENCES users_app(user_id),
    updated_at TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_readonly WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users_app TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_categories TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;

GRANT SELECT ON users_app TO app_readonly;
GRANT SELECT ON projects TO app_readonly;
GRANT SELECT ON project_categories TO app_readonly;
GRANT SELECT ON project_members TO app_readonly;
GRANT SELECT ON project_tasks TO app_readonly;

INSERT INTO users_app (user_id, username, email) VALUES (1, 'admin_user', 'admin@system.local');
INSERT INTO projects (project_id, owner_id, name, description, budget, status) VALUES (1, 1, 'Core Migration', 'Database schema setup', 10000.00, 'ACTIVE');
INSERT INTO project_categories (category_id, project_id, category_name) VALUES (1, 1, 'Infrastructure');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (1, 1, 1, 'Owner');
INSERT INTO project_tasks (task_id, project_id, assignee_id, title, created_by) VALUES (1, 1, 1, 'Initial Setup Task', 1);

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN external_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE users_app ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE project_members ADD COLUMN notifications_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN vacation_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN last_access_date TIMESTAMP;
ALTER TABLE project_categories ADD COLUMN color_code VARCHAR(10);
ALTER TABLE project_categories ADD COLUMN slug VARCHAR(100);
ALTER TABLE project_categories ADD COLUMN sort_order INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN audit_log_summary TEXT;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users_app ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE users_app ADD COLUMN password_expiry_date TIMESTAMP;
ALTER TABLE users_app ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_members ADD COLUMN timezone VARCHAR(50);
ALTER TABLE project_members ADD COLUMN display_name VARCHAR(200);
ALTER TABLE project_categories ADD COLUMN is_system_defined BOOLEAN DEFAULT FALSE;
ALTER TABLE project_categories ADD COLUMN parent_category_id INTEGER;
ALTER TABLE project_categories ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN start_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN end_timestamp TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE projects ADD COLUMN geo_region VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_id INTEGER;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE users_app ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users_app ADD COLUMN city VARCHAR(100);
ALTER TABLE users_app ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE project_members ADD COLUMN skills_array TEXT;
ALTER TABLE project_members ADD COLUMN team_id INTEGER;
ALTER TABLE project_categories ADD COLUMN icon_path VARCHAR(255);
ALTER TABLE project_categories ADD COLUMN description_short VARCHAR(255);
ALTER TABLE project_categories ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN quality_control_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN estimated_revenue NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN profit_margin NUMERIC(5,2);
ALTER TABLE projects ADD COLUMN risk_level INTEGER;
ALTER TABLE users_app ADD COLUMN department_name VARCHAR(100);
ALTER TABLE users_app ADD COLUMN manager_id INTEGER;
ALTER TABLE users_app ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN work_email VARCHAR(255);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN salary_grade INTEGER;
ALTER TABLE project_categories ADD COLUMN created_by INTEGER;
ALTER TABLE project_categories ADD COLUMN updated_by INTEGER;
ALTER TABLE project_categories ADD COLUMN lock_version INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE project_tasks ADD COLUMN archive_reason TEXT;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER;
ALTER TABLE projects ADD COLUMN delivery_date DATE;
ALTER TABLE projects ADD COLUMN is_template BOOLEAN DEFAULT FALSE;
ALTER TABLE users_app ADD COLUMN user_timezone VARCHAR(50);
ALTER TABLE users_app ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users_app ADD COLUMN notifications_email_optin BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE project_members ADD COLUMN onboarding_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
ALTER TABLE project_categories ADD COLUMN hierarchy_path TEXT;
ALTER TABLE project_categories ADD COLUMN usage_count INTEGER;
ALTER TABLE project_categories ADD COLUMN last_used_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN attachments_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN comments_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_comment_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN archive_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN original_budget NUMERIC(15,2);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50)