DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_alpha;
DROP ROLE IF EXISTS app_user_beta;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER app_user_alpha WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_beta WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO app_user_alpha;
GRANT developer_role TO app_user_beta;

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    bio TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget NUMERIC(15, 2),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(profile_id),
    role_assigned VARCHAR(100),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES user_profiles(profile_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA public TO developer_role;

INSERT INTO user_profiles (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System administrator');
INSERT INTO user_profiles (username, email, bio) VALUES ('dev_one', 'dev1@example.com', 'Frontend developer');
INSERT INTO user_profiles (username, email, bio) VALUES ('dev_two', 'dev2@example.com', 'Backend developer');

INSERT INTO projects (title, description, start_date, status, budget, priority_level) VALUES ('Alpha Project', 'Core platform upgrade', '2023-01-01', 'active', 50000.00, 1);
INSERT INTO projects (title, description, start_date, status, budget, priority_level) VALUES ('Beta Project', 'Mobile app refactoring', '2023-02-15', 'planned', 25000.00, 2);

INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 1, 'Lead Manager');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 3, 'Senior Developer');

INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'Database Schema Design', 2, '2023-03-01', 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (1, 'API Integration', 2, '2023-03-15', 80);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours) VALUES (2, 'UI/UX Mockups', 3, '2023-04-01', 60);

ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER;
ALTER TABLE user_profiles ALTER COLUMN bio SET DEFAULT 'No bio provided';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN employment_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN verification_status BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN team_size INTEGER;
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN risk_assessment_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE project_tasks ADD COLUMN impact_level VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN hire_date DATE;
ALTER TABLE projects ADD COLUMN launch_date DATE;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE user_profiles ADD COLUMN certification_level VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN audit_required BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(20);
ALTER TABLE projects ADD COLUMN deployment_environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN automation_id VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN resolution_time_estimate INTERVAL;
ALTER TABLE user_profiles ADD COLUMN github_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_score INTEGER;