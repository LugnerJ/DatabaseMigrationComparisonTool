DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    account_status VARCHAR(20) DEFAULT 'active',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    bio_text TEXT,
    phone_number VARCHAR(30)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget_limit NUMERIC(15, 2),
    start_date DATE NOT NULL,
    end_date DATE,
    department_code VARCHAR(10),
    is_archived BOOLEAN DEFAULT FALSE,
    project_lead_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_priority INTEGER DEFAULT 1,
    assigned_to_id INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    completion_percentage INTEGER DEFAULT 0,
    task_description TEXT,
    created_by_user_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    access_level VARCHAR(50) DEFAULT 'read-only',
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_description VARCHAR(100)
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_memberships TO application_manager;

GRANT SELECT ON users_profiles TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
GRANT SELECT ON project_memberships TO report_viewer;

INSERT INTO users_profiles (username, email, account_status) VALUES ('admin_user', 'admin@example.com', 'active');
INSERT INTO projects (project_name, start_date, budget_limit) VALUES ('Alpha Infrastructure', '2023-01-01', 500000.00);
INSERT INTO projects (project_name, start_date, budget_limit) VALUES ('Beta Software', '2023-06-01', 250000.00);
INSERT INTO projects (project_name, start_date, budget_limit) VALUES ('Gamma Research', '2023-09-01', 100000.00);

ALTER TABLE users_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE users_profiles ADD COLUMN timezone_offset INTEGER DEFAULT 0;

ALTER TABLE projects ADD COLUMN project_tags TEXT[];
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN risk_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN tag_category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_dependency INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;

ALTER TABLE project_memberships ADD COLUMN remote_access_granted BOOLEAN DEFAULT FALSE;
ALTER TABLE project_memberships ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_memberships ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_memberships ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_memberships ADD COLUMN last_audit_date DATE;

INSERT INTO project_memberships (project_id, user_id, access_level) VALUES (1, 1, 'admin');
INSERT INTO project_tasks (task_title, project_id, assigned_to_id, task_priority) VALUES ('Initial Setup', 1, 1, 5);
INSERT INTO project_tasks (task_title, project_id, assigned_to_id, task_priority) VALUES ('Architecture Review', 1, 1, 4);

ALTER TABLE projects ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_memberships ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_memberships ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE project_memberships ADD COLUMN last_login_from_ip VARCHAR(45);
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(150);
ALTER TABLE users_profiles ADD COLUMN failed_login_attempts INTEGER DEFAULT 0;
ALTER TABLE project_memberships ADD COLUMN suspension_reason TEXT;

CREATE INDEX idx_user_email ON users_profiles(email);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_task_due_date ON project_tasks(due_date);
CREATE INDEX idx_membership_project ON project_memberships(project_id);
CREATE INDEX idx_membership_user ON project_memberships(user_id);

GRANT ALL PRIVILEGES ON TABLE users_profiles TO application_manager;
GRANT ALL PRIVILEGES ON TABLE projects TO application_manager;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO application_manager;
GRANT ALL PRIVILEGES ON TABLE project_memberships TO application_manager;

ALTER TABLE users_profiles RENAME COLUMN username TO login_name;
ALTER TABLE projects RENAME COLUMN project_name TO full_project_title;
ALTER TABLE project_tasks RENAME COLUMN task_title TO summary;
ALTER TABLE project_memberships RENAME COLUMN access_level TO permission_group;
ALTER TABLE users_profiles RENAME COLUMN bio_text TO profile_biography;

ALTER TABLE users_profiles ALTER COLUMN login_name TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN full_project_title TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN summary TYPE VARCHAR(500);
ALTER TABLE project_memberships ALTER COLUMN permission_group TYPE VARCHAR(100);
ALTER TABLE users_profiles ALTER COLUMN profile_biography TYPE TEXT