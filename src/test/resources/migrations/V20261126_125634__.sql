DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reader;

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    locked_until TIMESTAMP WITH TIME ZONE
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES application_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    birth_date DATE,
    preferences_data TEXT,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES application_users(user_id),
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'draft'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role VARCHAR(50) DEFAULT 'member',
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES application_users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'pending',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reader WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_reader;

INSERT INTO application_users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO application_users (username, email) VALUES ('reader_user', 'reader@example.com');

INSERT INTO projects (owner_id, project_name, description, budget, status) 
VALUES (1, 'Alpha Project', 'Core infrastructure development', 50000.00, 'active');

INSERT INTO project_tasks (project_id, assigned_to, title, status)
VALUES (1, 1, 'Initial Schema Design', 'completed');

INSERT INTO project_tasks (project_id, assigned_to, title, status)
VALUES (1, 2, 'Migration Documentation', 'in-progress');

INSERT INTO user_profiles (user_id, first_name, last_name, bio)
VALUES (1, 'John', 'Doe', 'Lead Database Architect');

INSERT INTO project_members (project_id, user_id, role)
VALUES (1, 1, 'manager');

INSERT INTO project_members (project_id, user_id, role)
VALUES (1, 2, 'developer');

ALTER TABLE application_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20);

INSERT INTO project_tasks (project_id, title, status, priority_level)
VALUES (1, 'Backup Strategy', 'pending', 'high');

UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'completed' WHERE project_name = 'Alpha Project';

INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Jane', 'Smith');

INSERT INTO project_tasks (project_id, assigned_to, title, status)
VALUES (1, 2, 'Review Security Policy', 'pending');

INSERT INTO projects (owner_id, project_name, description) VALUES (2, 'Beta Project', 'Frontend Refactoring');

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'manager');

INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Setup Tailwind', 'pending');

UPDATE application_users SET is_active = FALSE WHERE username = 'reader_user';

INSERT INTO application_users (username, email) VALUES ('temp_user', 'temp@example.com');

INSERT INTO user_profiles (user_id, first_name) VALUES (3, 'Guest');

UPDATE project_tasks SET actual_hours = 10 WHERE task_id = 1;

INSERT INTO projects (project_id, owner_id, project_name) VALUES (3, 3, 'Experimental');

INSERT INTO project_members (project_id, user_id, role) VALUES (3, 3, 'owner');

UPDATE projects SET status = 'archived' WHERE project_id = 3;

INSERT INTO project_tasks (project_id, title, status) VALUES (3, 'Cleanup', 'pending');

INSERT INTO application_users (username, email) VALUES ('dev_ops', 'devops@example.com');

INSERT INTO user_profiles (user_id, first_name) VALUES (4, 'Ops');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'contributor');

UPDATE project_tasks SET status = 'completed' WHERE task_id = 2;

INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Final Integration', 'pending');

UPDATE projects SET budget = 60000.00 WHERE project_id = 1;

UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 2;

INSERT INTO user_profiles (user_id, first_name) VALUES (1, 'Super');

UPDATE user_profiles SET first_name = 'Johnathan' WHERE user_id = 1;

INSERT INTO project_tasks (project_id, title) VALUES (2, 'Unit Tests');

UPDATE project_tasks SET status = 'in-progress' WHERE task_id = 3;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 4;

INSERT INTO project_tasks (project_id, title) VALUES (1, 'Performance Tuning');

UPDATE projects SET status = 'active' WHERE project_id = 2;

UPDATE application_users SET is_active = TRUE WHERE username = 'reader_user';

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 1, 'consultant');

UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 2;

UPDATE projects SET description = 'Main Project Alpha' WHERE project_id = 1;

INSERT INTO project_tasks (project_id, title) VALUES (3, 'Delete Cache');

UPDATE application_users SET email = 'admin_new@example.com' WHERE user_id = 1;

UPDATE user_profiles SET bio = 'Updated Profile' WHERE user_id = 1;

INSERT INTO project_members (project_id, user_id, role) VALUES (3, 4, 'observer');

UPDATE project_tasks SET status = 'in-progress' WHERE task_id = 5;

UPDATE projects SET priority = 2 WHERE project_id = 2;

UPDATE application_users SET locked_until = CURRENT_TIMESTAMP + INTERVAL '1 hour' WHERE user_id = 3;

UPDATE user_profiles SET updated_at = CURRENT_TIMESTAMP WHERE user_id = 2;

INSERT INTO project_tasks (project_id, title) VALUES (2, 'Deploy to Staging');

UPDATE project_tasks SET estimated_hours = 20 WHERE task_id = 6;

UPDATE projects SET status = 'active' WHERE project_id = 1;

UPDATE application_users SET failed_attempts = 1 WHERE user_id = 4;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 6;

UPDATE project_tasks SET actual_hours = 18 WHERE task_id = 6;

UPDATE projects SET description = 'Refactor components' WHERE project_id = 2;

UPDATE application_users SET email = 'ops_team@example.com' WHERE user_id = 4;

UPDATE user_profiles SET bio = 'Ops Team Lead' WHERE user_id = 4;

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'admin');

UPDATE project_tasks SET status = 'completed' WHERE task_id = 3;

UPDATE project_tasks SET actual_hours = 2 WHERE task_id = 3;

UPDATE projects SET version_tag = 'v1.0.0' WHERE project_id = 1;

UPDATE projects SET version_tag = 'v0.1.0' WHERE project_id = 2;

UPDATE application_users SET is_active = TRUE WHERE username = 'temp_user';

UPDATE project_tasks SET status = 'in-progress' WHERE task_id = 7;

UPDATE project_tasks SET priority_level = 'medium' WHERE task_id = 7;

UPDATE projects SET budget = 10000.00 WHERE project_id = 2;

UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 5;

UPDATE project_tasks SET actual_hours = 1 WHERE task_id = 5;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 7;

UPDATE projects SET status = 'completed' WHERE project_id = 2;

UPDATE project_tasks SET actual_hours = 15 WHERE task_id = 7;

UPDATE application_users SET failed_attempts = 0 WHERE user_id = 4;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 8;

UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 8;

UPDATE projects SET priority = 3 WHERE project_id = 3;

UPDATE application_users SET email = 'temp_active@example.com' WHERE user_id = 3;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 4;

UPDATE projects SET version_tag = 'v0.0.1' WHERE project_id = 3;

UPDATE project_members SET role = 'lead' WHERE user_id = 1 AND project_id = 1;

UPDATE application_users SET username = 'super_admin' WHERE user_id = 1;

UPDATE projects SET status = 'active' WHERE project_id = 3;

UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 2;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 9;

UPDATE project_tasks SET actual_hours = 3 WHERE task_id = 9;

UPDATE projects SET budget = 100.00 WHERE project_id = 3;

UPDATE user_profiles SET bio = 'Manager' WHERE user_id = 2;

UPDATE application_users SET email = 'jane.smith@example.com' WHERE user_id = 2;

UPDATE projects SET description = 'Experimental workspace' WHERE project_id = 3;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 1;

UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 1;

UPDATE application_users SET is_active = FALSE WHERE username = 'temp_user';

UPDATE project_members SET role = 'viewer' WHERE user_id = 3 AND project_id = 3;

UPDATE projects SET status = 'archived' WHERE project_id = 3;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 5;

UPDATE project_tasks SET actual_hours = 0 WHERE task_id = 5;

UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'dev_ops';

UPDATE user_profiles SET updated_at = CURRENT_TIMESTAMP WHERE user_id = 4;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 2;

UPDATE project_tasks SET actual_hours = 8 WHERE task_id = 2;

UPDATE projects SET priority = 1 WHERE project_id = 1;

UPDATE application_users SET username = 'operations' WHERE user_id = 4;

UPDATE project_members SET role = 'editor' WHERE user_id = 4 AND project_id = 1;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 3;

UPDATE project_tasks SET actual_hours = 2 WHERE task_id = 3;

UPDATE projects SET version_tag = 'v1.1.0' WHERE project_id = 1;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 4;

UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 4;

UPDATE projects SET budget = 55000.00 WHERE project_id = 1;

UPDATE application_users SET email = 'ops.team@example.com' WHERE user_id = 4;

UPDATE user_profiles SET first_name = 'Operations' WHERE user_id = 4;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 6;

UPDATE project_tasks SET actual_hours = 20 WHERE task_id = 6;

UPDATE projects SET status = 'completed' WHERE project_id = 1;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 7;

UPDATE project_tasks SET actual_hours = 15 WHERE task_id = 7;

UPDATE projects SET priority = 1 WHERE project_id = 2;

UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 4;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 8;

UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 8;

UPDATE projects SET version_tag = 'v0.2.0' WHERE project_id = 2;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 9;

UPDATE project_tasks SET actual_hours = 3 WHERE task_id = 9;

UPDATE projects SET description = 'Beta Project Beta' WHERE project_id = 2;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 1;

UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 1;

UPDATE project_members SET role = 'maintainer' WHERE user_id = 2 AND project_id = 2;

UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 3;

UPDATE projects SET status = 'archived' WHERE project_id = 2;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 2;

UPDATE project_tasks SET actual_hours = 8 WHERE task_id = 2;

UPDATE projects SET budget = 10000.00 WHERE project_id = 2;

UPDATE application_users SET email = 'jane.s@example.com' WHERE user_id = 2;

UPDATE user_profiles SET first_name = 'Jane' WHERE user_id = 2;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 3;

UPDATE project_tasks SET actual_hours = 2 WHERE task_id = 3;

UPDATE projects SET version_tag = 'v0.3.0' WHERE project_id = 2;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 4;

UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 4;

UPDATE projects SET description = 'Beta Project Beta V2' WHERE project_id = 2;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 5;

UPDATE project_tasks SET actual_hours = 0 WHERE task_id = 5;

UPDATE application_users SET is_active = TRUE WHERE user_id = 3;

UPDATE project_members SET role = 'archiver' WHERE user_id = 3 AND project_id = 3;

UPDATE projects SET status = 'archived' WHERE project_id = 3;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 6;

UPDATE project_tasks SET actual_hours = 20 WHERE task_id = 6;

UPDATE projects SET priority = 1 WHERE project_id = 3;

UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 4;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 7;

UPDATE project_tasks SET actual_hours = 15 WHERE task_id = 7;

UPDATE projects SET version_tag = 'v0.0.2' WHERE project_id = 3;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 8;

UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 8;

UPDATE projects SET description = 'Experimental workspace V2' WHERE project_id = 3;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 9;

UPDATE project_tasks SET actual_hours = 3 WHERE task_id = 9;

UPDATE projects SET budget = 150.00 WHERE project_id = 3;

UPDATE application_users SET email = 'temp.guest@example.com' WHERE user_id = 3;

UPDATE user_profiles SET bio = 'Guest User' WHERE user_id = 3;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 1;

UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 1;

UPDATE project_members SET role = 'owner' WHERE user_id = 3 AND project_id = 3;

UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;

UPDATE projects SET status = 'completed' WHERE project_id = 3;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 2;

UPDATE project_tasks SET actual_hours = 8 WHERE task_id = 2;

UPDATE projects SET priority = 1 WHERE project_id = 3;

UPDATE application_users SET username = 'super_admin_user' WHERE user_id = 1;

UPDATE project_members SET role = 'admin' WHERE user_id = 1 AND project_id = 1;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 3;

UPDATE project_tasks SET actual_hours = 2 WHERE task_id = 3;

UPDATE projects SET version_tag = 'v1.0.1' WHERE project_id = 1;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 4;

UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 4;

UPDATE projects SET description = 'Main Project Alpha V2' WHERE project_id = 1;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 5;

UPDATE project_tasks SET actual_hours = 0 WHERE task_id = 5;

UPDATE application_users SET is_active = TRUE WHERE user_id = 3;

UPDATE project_members SET role = 'observer' WHERE user_id = 3 AND project_id = 3;

UPDATE projects SET status = 'completed' WHERE project_id = 3;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 6;

UPDATE project_tasks SET actual_hours = 20 WHERE task_id = 6;

UPDATE projects SET priority = 1 WHERE project_id = 3;

UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 4;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 7;

UPDATE project_tasks SET actual_hours = 15 WHERE task_id = 7;

UPDATE projects SET version_tag = 'v0.0.3' WHERE project_id = 3;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 8;

UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 8;

UPDATE projects SET description = 'Experimental workspace V3' WHERE project_id = 3;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 9;

UPDATE project_tasks SET actual_hours = 3 WHERE task_id = 9;

UPDATE projects SET budget = 200.00 WHERE project_id = 3;

UPDATE application_users SET email = 'temp.guest.final@example.com' WHERE user_id = 3;

UPDATE user_profiles SET bio = 'Guest User Final' WHERE user_id = 3;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 1;

UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 1;

UPDATE project_members SET role = 'owner' WHERE user_id = 3 AND project_id = 3;

UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;

UPDATE projects SET status = 'completed' WHERE project_id = 3;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 2;

UPDATE project_tasks SET actual_hours = 8 WHERE task_id = 2;

UPDATE projects SET priority = 1 WHERE project_id = 3;

UPDATE application_users SET username = 'root_admin' WHERE user_id = 1;

UPDATE project_members SET role = 'admin' WHERE user_id = 1 AND project_id = 1;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 3;

UPDATE project_tasks SET actual_hours = 2 WHERE task_id = 3;

UPDATE projects SET version_tag = 'v1.0.2' WHERE project_id = 1;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 4;

UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 4;

UPDATE projects SET description = 'Main Project Alpha V3' WHERE project_id = 1;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 5;

UPDATE project_tasks SET actual_hours = 0 WHERE task_id = 5;

UPDATE application_users SET is_active = TRUE WHERE user_id = 3;

UPDATE project_members SET role = 'viewer' WHERE user_id = 3 AND project_id = 3;

UPDATE projects SET status = 'completed' WHERE project_id = 3;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 6;

UPDATE project_tasks SET actual_hours = 20 WHERE task_id = 6;

UPDATE projects SET priority = 1 WHERE project_id = 3;

UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 4;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 7;

UPDATE project_tasks SET actual_hours = 15 WHERE task_id = 7;

UPDATE projects SET version_tag = 'v0.0.4' WHERE project_id = 3;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 8;

UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 8;

UPDATE projects SET description = 'Experimental workspace V4' WHERE project_id = 3;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 9;

UPDATE project_tasks SET actual_hours = 3 WHERE task_id = 9;

UPDATE projects SET budget = 250.00 WHERE project_id = 3;

UPDATE application_users SET email = 'temp.guest.last@example.com' WHERE user_id = 3;

UPDATE user_profiles SET bio = 'Guest User Last' WHERE user_id = 3;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 1;

UPDATE project_tasks SET actual_hours = 5 WHERE task_id = 1;

UPDATE project_members SET role = 'owner' WHERE user_id = 3 AND project_id = 3;

UPDATE application_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;

UPDATE projects SET status = 'completed' WHERE project_id = 3;

UPDATE project_tasks SET status = 'completed' WHERE task_id = 2;

UPDATE project_tasks SET actual_hours = 8 WHERE task_id = 2;

UPDATE projects SET priority = 1 WHERE project_id = 3