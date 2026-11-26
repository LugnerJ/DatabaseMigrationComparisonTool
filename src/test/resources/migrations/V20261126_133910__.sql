DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS user_accounts;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE user_accounts (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES user_accounts(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    biography TEXT,
    date_of_birth DATE,
    department VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER NOT NULL REFERENCES user_accounts(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES user_accounts(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_accounts(user_id),
    task_name VARCHAR(200) NOT NULL,
    task_details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON user_accounts TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_manager;

GRANT SELECT ON user_accounts TO reporting_analyst;
GRANT SELECT ON users_profiles TO reporting_analyst;
GRANT SELECT ON projects TO reporting_analyst;
GRANT SELECT ON project_members TO reporting_analyst;
GRANT SELECT ON project_tasks TO reporting_analyst;

ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS preferred_language VARCHAR(10);
ALTER TABLE user_accounts ADD COLUMN IF NOT EXISTS security_level INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS risk_factor DECIMAL(3, 2);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS review_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS attachment_path TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS linkedin_url TEXT;
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS skills_list TEXT;

INSERT INTO user_accounts (username, email) VALUES ('admin_user', 'admin@corp.local');
INSERT INTO users_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');

INSERT INTO projects (owner_id, title, budget, status) VALUES (1, 'Cloud Migration', 50000.00, 'in-progress');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Database Setup', 20);
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'API Deployment', 40);

UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 1;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;

INSERT INTO user_accounts (username, email) VALUES ('dev_one', 'dev1@corp.local');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');

INSERT INTO user_accounts (username, email) VALUES ('lead_dev', 'lead@corp.local');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Lead');

UPDATE user_accounts SET security_level = 5 WHERE username = 'admin_user';
UPDATE user_accounts SET preferred_language = 'en' WHERE username = 'admin_user';

INSERT INTO user_accounts (username, email) VALUES ('intern_a', 'interna@corp.local');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (1, 'Documentation', 10);

UPDATE project_tasks SET review_status = 'pending' WHERE task_name = 'Database Setup';
UPDATE projects SET internal_code = 'PROJ-001' WHERE title = 'Cloud Migration';

INSERT INTO user_accounts (username, email) VALUES ('analyst_b', 'analystb@corp.local');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'Analyst');

UPDATE project_tasks SET complexity_score = 3 WHERE task_name = 'API Deployment';
UPDATE users_profiles SET office_location = 'New York' WHERE user_id = 1;

INSERT INTO user_accounts (username, email) VALUES ('manager_c', 'managerc@corp.local');
INSERT INTO projects (owner_id, title, budget) VALUES (5, 'Infrastructure Overhaul', 100000.00);

UPDATE projects SET risk_factor = 0.45 WHERE title = 'Infrastructure Overhaul';
UPDATE project_tasks SET attachment_path = '/docs/setup_guide.pdf' WHERE task_id = 1;
UPDATE user_accounts SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';

INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES (2, 'Network Audit', 50);
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 5, 'Manager');

UPDATE projects SET status = 'active' WHERE title = 'Infrastructure Overhaul';
UPDATE project_tasks SET review_status = 'approved' WHERE task_name = 'Database Setup';

DELETE FROM project_tasks WHERE task_id = 3;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;