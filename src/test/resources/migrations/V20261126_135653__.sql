DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reader;

CREATE TABLE application_users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    bio TEXT,
    last_login TIMESTAMP,
    theme_preference VARCHAR(20) DEFAULT 'dark'
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES application_users(user_id),
    project_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES application_users(user_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(20)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE application_users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE user_profiles TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_members TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin;

GRANT SELECT ON TABLE application_users TO app_reader;
GRANT SELECT ON TABLE user_profiles TO app_reader;
GRANT SELECT ON TABLE projects TO app_reader;
GRANT SELECT ON TABLE project_members TO app_reader;
GRANT SELECT ON TABLE project_tasks TO app_reader;

INSERT INTO application_users (user_id, username, email) VALUES (1, 'admin_user', 'admin@example.com');
INSERT INTO application_users (user_id, username, email) VALUES (2, 'john_doe', 'john@example.com');
INSERT INTO application_users (user_id, username, email) VALUES (3, 'jane_doe', 'jane@example.com');

INSERT INTO user_profiles (profile_id, user_id, bio) VALUES (1, 1, 'System Administrator');
INSERT INTO user_profiles (profile_id, user_id, bio) VALUES (2, 2, 'Senior Developer');
INSERT INTO user_profiles (profile_id, user_id, bio) VALUES (3, 3, 'Project Manager');

INSERT INTO projects (project_id, owner_id, project_name, budget) VALUES (1, 1, 'Migration Project', 50000.00);
INSERT INTO projects (project_id, owner_id, project_name, budget) VALUES (2, 3, 'Data Analysis', 25000.00);

INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (1, 1, 2, 'Lead');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (2, 2, 2, 'Contributor');

INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_name, status) VALUES (1, 1, 2, 'Initial Schema Design', 'COMPLETED');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_name, status) VALUES (2, 1, 2, 'Testing Procedures', 'IN_PROGRESS');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_name, status) VALUES (3, 2, 3, 'Report Generation', 'PENDING');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_name, status) VALUES (4, 2, 2, 'Cleaning Data', 'PENDING');

ALTER TABLE projects ADD COLUMN status_flag VARCHAR(20) DEFAULT 'ACTIVE';
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE application_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE application_users ADD COLUMN department VARCHAR(50);
ALTER TABLE application_users ADD COLUMN office_location VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN comments TEXT;
ALTER TABLE user_profiles ADD COLUMN avatar_url TEXT;
ALTER TABLE user_profiles ADD COLUMN language_code VARCHAR(5);
ALTER TABLE user_profiles ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN is_primary_contact BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES application_users(user_id);
ALTER TABLE project_tasks ADD COLUMN milestone VARCHAR(50);
ALTER TABLE application_users ADD COLUMN job_title VARCHAR(50);
ALTER TABLE application_users ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE application_users ADD COLUMN salary_bracket INTEGER;
ALTER TABLE user_profiles ADD COLUMN security_question TEXT;
ALTER TABLE user_profiles ADD COLUMN security_answer TEXT;
ALTER TABLE user_profiles ADD COLUMN recovery_email VARCHAR(100);
ALTER TABLE project_members ADD COLUMN department_assignment VARCHAR(50);
ALTER TABLE project_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN effort_estimate_units VARCHAR(10);