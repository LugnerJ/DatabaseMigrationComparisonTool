DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE ROLE alice_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE bob_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(50),
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned',
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_in_project VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    task_title VARCHAR(255) NOT NULL,
    description TEXT,
    estimated_hours INTEGER,
    status VARCHAR(20) DEFAULT 'todo',
    deadline TIMESTAMP WITH TIME ZONE,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users_profiles (username, email, department, bio) VALUES ('alice', 'alice@company.com', 'Engineering', 'Lead Developer');
INSERT INTO users_profiles (username, email, department, bio) VALUES ('bob', 'bob@company.com', 'Operations', 'System Admin');

INSERT INTO projects (project_name, budget, start_date, priority_level) VALUES ('Alpha migration', 50000.00, '2023-01-01', 1);
INSERT INTO projects (project_name, budget, start_date, priority_level) VALUES ('Beta integration', 75000.00, '2023-06-01', 2);

INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role_in_project) VALUES (1, 2, 'Developer');

INSERT INTO project_tasks (project_id, assigned_to, task_title, estimated_hours) VALUES (1, 1, 'Setup Database', 10);
INSERT INTO project_tasks (project_id, assigned_to, task_title, estimated_hours) VALUES (1, 2, 'Configure Servers', 20);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;

ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN IF NOT EXISTS office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS sponsor_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS target_market VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS tags TEXT;

COMMENT ON TABLE projects IS 'Main entity for project tracking';
COMMENT ON COLUMN projects.budget IS 'Total allocated budget for the project in USD';
COMMENT ON TABLE project_tasks IS 'Individual tasks per project';
COMMENT ON COLUMN project_tasks.status IS 'Current lifecycle state of the task';

CREATE INDEX idx_project_name ON projects (project_name);
CREATE INDEX idx_user_email ON users_profiles (email);
CREATE INDEX idx_task_deadline ON project_tasks (deadline);
CREATE INDEX idx_project_members_user ON project_members (user_id);

GRANT USAGE ON SCHEMA public TO manager_role;
GRANT USAGE ON SCHEMA public TO developer_role;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL SEQUENCES IN SCHEMA public TO developer_role;