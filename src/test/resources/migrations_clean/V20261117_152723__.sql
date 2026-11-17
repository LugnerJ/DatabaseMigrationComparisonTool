DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'active',
    failed_login_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE,
    department VARCHAR(100),
    job_title VARCHAR(100),
    office_location VARCHAR(100),
    phone_number VARCHAR(20),
    preferred_language VARCHAR(10) DEFAULT 'en'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    owner_id INTEGER REFERENCES users(user_id),
    created_by INTEGER REFERENCES users(user_id),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50) NOT NULL,
    joined_date DATE DEFAULT CURRENT_DATE,
    permission_level INTEGER DEFAULT 1
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_milestone BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    notes TEXT
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT, UPDATE ON users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO developer_user;
INSERT INTO users (username, email, full_name, department) VALUES ('admin', 'admin@corp.com', 'System Admin', 'IT');
INSERT INTO projects (project_name, description, start_date, owner_id, created_by) VALUES ('Project Alpha', 'Infrastructure upgrade', '2023-01-01', 1, 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (1, 'Initial Setup', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting development phase.');
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN configuration_data TEXT;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE tasks ADD COLUMN completion_percentage INTEGER;
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blockers TEXT;
ALTER TABLE users ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN audit_trail TEXT;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN resolution_summary TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE users ADD COLUMN notification_preferences TEXT;
ALTER TABLE projects ADD COLUMN geo_region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN management_overhead NUMERIC(10, 2);
ALTER TABLE tasks ADD COLUMN related_task_id INTEGER;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN release_version VARCHAR(20);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN license_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE users ADD COLUMN auth_token VARCHAR(255);
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE tasks ADD COLUMN effort_estimate_days INTEGER;
ALTER TABLE users ADD COLUMN organization_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE tasks ADD COLUMN bug_report_id VARCHAR(50);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN peer_reviewed_by INTEGER;
ALTER TABLE users ADD COLUMN signature_text TEXT;
ALTER TABLE projects ADD COLUMN data_classification VARCHAR(50);
ALTER TABLE tasks ADD COLUMN platform VARCHAR(50);
ALTER TABLE users ADD COLUMN skills_list TEXT;
ALTER TABLE projects ADD COLUMN validation_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN regression_tested BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN last_active_ip VARCHAR(45);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE tasks ADD COLUMN deployment_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN current_project_id INTEGER;
ALTER TABLE projects ADD COLUMN tech_stack_notes TEXT;
ALTER TABLE tasks ADD COLUMN automated_tests_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_view_mode VARCHAR(20);
ALTER TABLE projects ADD COLUMN maintenance_schedule TEXT;
ALTER TABLE tasks ADD COLUMN architectural_impact_notes TEXT;
ALTER TABLE users ADD COLUMN access_level_code INTEGER;
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE users ADD COLUMN status_message TEXT;
ALTER TABLE projects ADD COLUMN business_unit VARCHAR(100);
ALTER TABLE tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE users ADD COLUMN salary_band VARCHAR(20);
ALTER TABLE projects ADD COLUMN contact_person VARCHAR(100);
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE users ADD COLUMN training_status VARCHAR(50)