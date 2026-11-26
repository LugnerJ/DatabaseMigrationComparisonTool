DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS readonly_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    profile_data TEXT,
    bio TEXT,
    region TEXT,
    department TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    budget INTEGER,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status TEXT,
    category TEXT,
    tags TEXT[],
    phase TEXT,
    risk_score INTEGER,
    complexity_index INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_name TEXT NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP,
    status TEXT,
    difficulty_level INTEGER,
    is_milestone BOOLEAN DEFAULT FALSE,
    dependency_task_id INTEGER,
    review_status TEXT,
    feedback_notes TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    joined_date DATE,
    access_level INTEGER,
    notes TEXT,
    is_admin BOOLEAN DEFAULT FALSE,
    contribution_score INTEGER,
    last_contribution_date DATE,
    department_assignment TEXT,
    supervisor_id INTEGER
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_user;
GRANT SELECT ON users TO readonly_user;
GRANT SELECT ON projects TO readonly_user;
GRANT SELECT ON tasks TO readonly_user;
GRANT SELECT ON project_members TO readonly_user;

INSERT INTO users (username, email, bio, region) VALUES ('admin', 'admin@corp.local', 'System Administrator', 'Global');
INSERT INTO projects (title, description, budget, priority_level) VALUES ('Alpha', 'Primary Infrastructure', 100000, 1);
INSERT INTO tasks (task_name, estimated_hours, difficulty_level) VALUES ('Init Setup', 40, 5);

ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN office_location TEXT;
ALTER TABLE users ADD COLUMN emergency_contact TEXT;
ALTER TABLE users ADD COLUMN preferred_language TEXT;
ALTER TABLE users ADD COLUMN secondary_email TEXT;
ALTER TABLE projects ADD COLUMN version_number TEXT;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE projects ADD COLUMN documentation_link TEXT;
ALTER TABLE projects ADD COLUMN license_type TEXT;
ALTER TABLE projects ADD COLUMN deployment_environment TEXT;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE tasks ADD COLUMN verification_code TEXT;
ALTER TABLE tasks ADD COLUMN quality_assurance_engineer TEXT;
ALTER TABLE tasks ADD COLUMN estimated_cost INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN active_assignment BOOLEAN;
ALTER TABLE project_members ADD COLUMN remote_work_eligibility BOOLEAN;
ALTER TABLE project_members ADD COLUMN weekly_capacity_hours INTEGER;
ALTER TABLE project_members ADD COLUMN primary_skillset TEXT;

INSERT INTO users (username, email, bio, region) VALUES ('dev_one', 'dev1@corp.local', 'Backend Dev', 'EMEA');
INSERT INTO users (username, email, bio, region) VALUES ('dev_two', 'dev2@corp.local', 'Frontend Dev', 'APAC');
INSERT INTO users (username, email, bio, region) VALUES ('manager_one', 'mgr1@corp.local', 'Project Lead', 'AMER');

UPDATE users SET account_balance = 500 WHERE username = 'admin';
UPDATE projects SET status = 'IN_PROGRESS' WHERE title = 'Alpha';
UPDATE tasks SET status = 'ASSIGNED' WHERE task_name = 'Init Setup';
UPDATE project_members SET role_name = 'Lead Developer' WHERE member_id = 1;

INSERT INTO projects (title, budget) VALUES ('Beta', 50000);
INSERT INTO projects (title, budget) VALUES ('Gamma', 75000);
INSERT INTO tasks (task_name, estimated_hours) VALUES ('Database Migration', 20);
INSERT INTO tasks (task_name, estimated_hours) VALUES ('Frontend Redesign', 60);

ALTER TABLE users RENAME COLUMN bio TO user_biography;
ALTER TABLE projects RENAME COLUMN title TO project_name;
ALTER TABLE tasks RENAME COLUMN task_name TO task_title;
ALTER TABLE project_members RENAME COLUMN role_name TO project_role;
ALTER TABLE users RENAME COLUMN region TO user_region;

UPDATE users SET user_biography = 'Updated bio for testing purposes' WHERE username = 'admin';
UPDATE projects SET project_name = 'Project Alpha Revised' WHERE project_name = 'Alpha';
UPDATE tasks SET task_title = 'System Initialization' WHERE task_title = 'Init Setup';
UPDATE project_members SET project_role = 'Senior Architect' WHERE project_role = 'Lead Developer';

ALTER TABLE users ALTER COLUMN email TYPE VARCHAR(255);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(100);
ALTER TABLE tasks ALTER COLUMN task_title TYPE VARCHAR(200);
ALTER TABLE project_members ALTER COLUMN project_role TYPE VARCHAR(50);
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(50);