DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS reader_role_user;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(50) DEFAULT 'verified'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    bio TEXT,
    location VARCHAR(255),
    birth_date DATE,
    preferences_theme VARCHAR(50) DEFAULT 'light',
    FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER,
    FOREIGN KEY (manager_id) REFERENCES app_users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES app_users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    assigned_to INTEGER,
    title VARCHAR(500) NOT NULL,
    details TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50) DEFAULT 'todo',
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES app_users(user_id)
);

CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reader_role_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_user_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reader_role_user;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_user_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO reader_role_user;

INSERT INTO app_users (username, email) VALUES ('admin_root', 'admin@internal.com');
INSERT INTO app_users (username, email) VALUES ('dev_user', 'dev@internal.com');

INSERT INTO projects (project_name, description, budget) VALUES ('Migration Alpha', 'Core database migration phase', 50000.00);
INSERT INTO projects (project_name, description, budget) VALUES ('System Integration', 'Connecting legacy systems', 125000.75);

INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Schema Design', 5, 'completed');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (1, 'Index Optimization', 4, 'in-progress');
INSERT INTO project_tasks (project_id, title, priority, status) VALUES (2, 'API Endpoint creation', 3, 'todo');

ALTER TABLE app_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE app_users ADD COLUMN phone_number VARCHAR(20);

INSERT INTO app_users (username, email, phone_number) VALUES ('tester_one', 'test1@company.com', '+49123456789');
INSERT INTO user_profiles (user_id, bio, location) VALUES (3, 'Lead QA Engineer based in Berlin', 'Berlin, Germany');

UPDATE projects SET status = 'active' WHERE project_name = 'Migration Alpha';
UPDATE project_tasks SET status = 'completed', estimated_hours = 12 WHERE title = 'Schema Design';
UPDATE app_users SET is_active = FALSE WHERE username = 'dev_user';

-- Final verification entries
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'QA Analyst');

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE app_users ADD COLUMN internal_notes TEXT;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

COMMIT;