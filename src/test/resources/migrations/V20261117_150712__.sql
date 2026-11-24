DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS organization_members;
DROP TABLE IF EXISTS organizations;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    bio TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE organizations (
    org_id SERIAL PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    industry VARCHAR(100),
    headquarters VARCHAR(255),
    founded_date DATE,
    website_url VARCHAR(255)
);

CREATE TABLE organization_members (
    member_id SERIAL PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    user_id INT REFERENCES user_profiles(user_id),
    role_title VARCHAR(100),
    joined_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE users_metadata (
    meta_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES user_profiles(user_id),
    preference_key VARCHAR(100),
    preference_value VARCHAR(255),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    org_id INT REFERENCES organizations(org_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    project_manager_id INT REFERENCES user_profiles(user_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_name VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    milestone_id INT REFERENCES project_milestones(milestone_id),
    task_title VARCHAR(255),
    priority_level INT,
    estimated_hours FLOAT,
    actual_hours FLOAT,
    assigned_user_id INT REFERENCES user_profiles(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES user_profiles(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    allocation_percentage FLOAT,
    assignment_role VARCHAR(100)
);

CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON user_profiles TO analyst_user;
GRANT SELECT ON organizations TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

GRANT ALL PRIVILEGES ON TABLE user_profiles TO manager_user;
GRANT ALL PRIVILEGES ON TABLE organizations TO manager_user;
GRANT ALL PRIVILEGES ON TABLE projects TO manager_user;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO manager_user;
GRANT ALL PRIVILEGES ON TABLE project_milestones TO manager_user;
GRANT ALL PRIVILEGES ON TABLE task_comments TO manager_user;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO manager_user;

INSERT INTO organizations (org_name, industry, headquarters) VALUES ('Global Tech Solutions', 'Software', 'San Francisco');
INSERT INTO user_profiles (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO projects (org_id, project_name, budget) VALUES ((SELECT org_id FROM organizations WHERE org_name = 'Global Tech Solutions'), 'Migration Project', 50000.00);

ALTER TABLE user_profiles ADD COLUMN internal_rank INT DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN status VARCHAR(50) DEFAULT 'pending';
ALTER TABLE project_tasks ADD COLUMN deadline TIMESTAMP;
ALTER TABLE organizations ADD COLUMN registration_number VARCHAR(100);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3) DEFAULT 'USD';
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;

INSERT INTO user_profiles (username, email) VALUES ('dev_1', 'dev1@example.com'), ('dev_2', 'dev2@example.com'), ('dev_3', 'dev3@example.com'), ('dev_4', 'dev4@example.com'), ('dev_5', 'dev5@example.com'), ('dev_6', 'dev6@example.com'), ('dev_7', 'dev7@example.com'), ('dev_8', 'dev8@example.com'), ('dev_9', 'dev9@example.com'), ('dev_10', 'dev10@example.com'), ('dev_11', 'dev11@example.com'), ('dev_12', 'dev12@example.com'), ('dev_13', 'dev13@example.com'), ('dev_14', 'dev14@example.com'), ('dev_15', 'dev15@example.com'), ('dev_16', 'dev16@example.com'), ('dev_17', 'dev17@example.com'), ('dev_18', 'dev18@example.com'), ('dev_19', 'dev19@example.com'), ('dev_20', 'dev20@example.com');

UPDATE projects SET description = 'Large scale database migration initiative' WHERE project_name = 'Migration Project';
UPDATE user_profiles SET bio = 'Senior Systems Engineer' WHERE username = 'admin_user';
INSERT INTO users_metadata (user_id, preference_key, preference_value) SELECT user_id, 'theme', 'dark' FROM user_profiles;
INSERT INTO project_milestones (project_id, milestone_name, due_date) SELECT project_id, 'Phase 1', '2024-12-31' FROM projects;
INSERT INTO project_tasks (project_id, task_title, priority_level) SELECT project_id, 'Initialize Schema', 1 FROM projects;
INSERT INTO project_assignments (project_id, user_id, assignment_role) SELECT project_id, user_id, 'Developer' FROM projects, user_profiles LIMIT 5;
UPDATE organizations SET website_url = 'https://globaltech.example.com' WHERE org_name = 'Global Tech Solutions';
UPDATE user_profiles SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
INSERT INTO organization_members (org_id, user_id, role_title) SELECT org_id, user_id, 'Admin' FROM organizations, user_profiles WHERE username = 'admin_user';
UPDATE project_tasks SET actual_hours = 0.0 WHERE task_title = 'Initialize Schema';
ALTER TABLE users_metadata ADD COLUMN is_default BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN progress_pct INT DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility VARCHAR(20) DEFAULT 'public';
ALTER TABLE organization_members ADD COLUMN department VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE project_assignments ADD COLUMN daily_capacity FLOAT DEFAULT 8.0;
ALTER TABLE projects ADD COLUMN priority_score INT DEFAULT 5;
ALTER TABLE organizations ADD COLUMN status VARCHAR(20) DEFAULT 'active';
ALTER TABLE task_comments ADD COLUMN importance_rating INT DEFAULT 3;
ALTER TABLE project_tasks ADD COLUMN subtask_count INT DEFAULT 0;
INSERT INTO users_metadata (user_id, preference_key, preference_value) SELECT user_id, 'notifications', 'enabled' FROM user_profiles;
UPDATE project_milestones SET progress_pct = 10 WHERE milestone_name = 'Phase 1';
UPDATE project_tasks SET status = 'in_progress' WHERE task_title = 'Initialize Schema';
UPDATE projects SET currency_code = 'EUR' WHERE project_name = 'Migration Project';
UPDATE organizations SET industry = 'FinTech' WHERE org_name = 'Global Tech Solutions';
UPDATE user_profiles SET internal_rank = 10 WHERE username = 'admin_user';
UPDATE project_assignments SET allocation_percentage = 100.0 WHERE assignment_role = 'Developer';
UPDATE task_comments SET visibility = 'private' WHERE comment_text IS NULL;
UPDATE organization_members SET department = 'IT' WHERE role_title = 'Admin';
UPDATE user_profiles SET preferred_language = 'de' WHERE username = 'dev_1';