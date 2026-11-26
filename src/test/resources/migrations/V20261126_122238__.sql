DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_notes;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporter_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INT DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    preferences_theme VARCHAR(20) DEFAULT 'light'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INT REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planning',
    priority INT DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'todo',
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INT,
    actual_hours INT,
    priority VARCHAR(20)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_notes (
    note_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    author_id INT REFERENCES users(user_id),
    content TEXT,
    visibility VARCHAR(20) DEFAULT 'private',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporter_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_notes TO service_app;

GRANT SELECT ON users TO reporter_user;
GRANT SELECT ON projects TO reporter_user;
GRANT SELECT ON project_tasks TO reporter_user;
GRANT SELECT ON project_notes TO reporter_user;

INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO users (username, email) VALUES ('manager', 'manager@system.local');
INSERT INTO projects (owner_id, title, budget) VALUES (1, 'Alpha Initiative', 50000.00);
INSERT INTO projects (owner_id, title, budget) VALUES (2, 'Beta Expansion', 120000.00);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Setup DB', 'high');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Design UI', 'medium');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Marketing Research', 'low');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Vendor Negotiation', 'high');
INSERT INTO project_notes (project_id, author_id, content) VALUES (1, 1, 'Initial phase completed.');
INSERT INTO project_notes (project_id, author_id, content) VALUES (2, 2, 'Pending budget approval.');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'John', 'Doe');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Jane', 'Smith');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Owner');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Reviewer');

ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'initialized';
ALTER TABLE users ALTER COLUMN created_at SET DEFAULT NOW();
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE project_notes ALTER COLUMN visibility SET DEFAULT 'internal';
ALTER TABLE user_profiles ALTER COLUMN preferences_theme SET DEFAULT 'dark';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 5;
ALTER TABLE users ALTER COLUMN is_active SET DEFAULT FALSE;
ALTER TABLE project_tasks ALTER COLUMN priority SET DEFAULT 'medium';
ALTER TABLE projects ALTER COLUMN is_public SET DEFAULT TRUE;
ALTER TABLE user_profiles ALTER COLUMN avatar_url SET DEFAULT 'default.png';
ALTER TABLE project_members ALTER COLUMN joined_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_notes ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(150);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(500);
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(255);
ALTER TABLE user_profiles ALTER COLUMN first_name TYPE VARCHAR(150);
ALTER TABLE user_profiles ALTER COLUMN last_name TYPE VARCHAR(150);
ALTER TABLE project_members ALTER COLUMN role TYPE VARCHAR(100);
ALTER TABLE project_notes ALTER COLUMN visibility TYPE VARCHAR(50);
ALTER TABLE users ALTER COLUMN email TYPE VARCHAR(300);
ALTER TABLE project_tasks ALTER COLUMN status TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN status TYPE VARCHAR(100);
ALTER TABLE project_notes ALTER COLUMN content TYPE TEXT;
ALTER TABLE user_profiles ALTER COLUMN bio TYPE TEXT;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN actual_hours SET DEFAULT 0;
ALTER TABLE users ALTER COLUMN failed_attempts SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN due_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN end_date SET DEFAULT CURRENT_DATE;
ALTER TABLE users ALTER COLUMN last_login SET DEFAULT NULL;
ALTER TABLE users ALTER COLUMN locked_until SET DEFAULT NULL;
ALTER TABLE user_profiles ALTER COLUMN preferences_theme TYPE VARCHAR(50);
ALTER TABLE project_members ALTER COLUMN role SET DEFAULT 'contributor';
ALTER TABLE project_notes ALTER COLUMN author_id SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN user_id SET NOT NULL;
ALTER TABLE project_notes ALTER COLUMN project_id SET NOT NULL;
ALTER TABLE project_notes ALTER COLUMN author_id SET NOT NULL;
ALTER TABLE projects ALTER COLUMN owner_id SET NOT NULL;
ALTER TABLE user_profiles ALTER COLUMN user_id SET NOT NULL;