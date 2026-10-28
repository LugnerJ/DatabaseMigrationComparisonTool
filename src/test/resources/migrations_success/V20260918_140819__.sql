DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS migration_app_user;

CREATE TABLE users_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    preferences TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users_profiles(id),
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users_profiles(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users_profiles(id),
    title VARCHAR(255) NOT NULL,
    task_body TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO migration_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO migration_app_user;

ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN version_number INTEGER DEFAULT 1;

INSERT INTO users_profiles (username, email, first_name, last_name, bio) VALUES ('admin_user', 'admin@example.com', 'System', 'Admin', 'Primary system administrator');
INSERT INTO projects (owner_id, name, description, budget) VALUES (1, 'Alpha Project', 'Initial development project', 10000.00);
INSERT INTO project_tasks (project_id, title, task_body, priority) VALUES (1, 'Task 1', 'Initialize database schema', 1);
INSERT INTO project_tasks (project_id, title, task_body, priority) VALUES (1, 'Task 2', 'Setup API routing', 2);
INSERT INTO project_tasks (project_id, title, task_body, priority) VALUES (1, 'Task 3', 'Configure CI/CD pipelines', 3);
INSERT INTO project_tasks (project_id, title, task_body, priority) VALUES (1, 'Task 4', 'Write documentation', 1);

INSERT INTO users_profiles (username, email, first_name, last_name, bio) VALUES ('dev_user_1', 'dev1@example.com', 'John', 'Doe', 'Frontend Developer');
INSERT INTO users_profiles (username, email, first_name, last_name, bio) VALUES ('dev_user_2', 'dev2@example.com', 'Jane', 'Smith', 'Backend Developer');
INSERT INTO users_profiles (username, email, first_name, last_name, bio) VALUES ('dev_user_3', 'dev3@example.com', 'Bob', 'Jones', 'DevOps Engineer');

UPDATE project_tasks SET is_completed = TRUE WHERE id = 1;
UPDATE projects SET status = 'IN_PROGRESS' WHERE id = 1;

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'Engineer');

INSERT INTO project_tasks (project_id, title, task_body, priority) VALUES (1, 'Audit Security', 'Run full security audit', 3);
INSERT INTO project_tasks (project_id, title, task_body, priority) VALUES (1, 'Load Testing', 'Execute load tests', 2);
INSERT INTO project_tasks (project_id, title, task_body, priority) VALUES (1, 'Deploy Stage', 'Deploy to staging server', 1);
INSERT INTO project_tasks (project_id, title, task_body, priority) VALUES (1, 'Migrate Data', 'Perform data migration', 3);
INSERT INTO project_tasks (project_id, title, task_body, priority) VALUES (1, 'Refactor UI', 'Refactor landing page components', 2);
INSERT INTO project_tasks (project_id, title, task_body, priority) VALUES (1, 'Update Libs', 'Update outdated NPM packages', 1);

INSERT INTO users_profiles (username, email, first_name, last_name, bio) VALUES ('manager_1', 'manager1@example.com', 'Alice', 'White', 'Project Manager');
INSERT INTO projects (owner_id, name, description, budget) VALUES (5, 'Beta Project', 'Research and Development', 50000.00);

UPDATE projects SET status = 'PLANNING' WHERE name = 'Beta Project';
UPDATE project_tasks SET actual_hours = 5 WHERE id = 1;
UPDATE project_tasks SET estimated_hours = 10 WHERE id = 2;
UPDATE project_tasks SET actual_hours = 8 WHERE id = 2;

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 5, 'Manager');

-- Final maintenance query block
UPDATE users_profiles SET last_login = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE id = 1;