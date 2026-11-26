DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_read_only;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_read_only WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    avatar_url VARCHAR(500),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date DATE,
    assigned_to INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    effort_hours INTEGER
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('viewer_user', 'viewer@example.com');

INSERT INTO projects (name, description, budget) VALUES ('Alpha Project', 'Initial development phase', 50000.00);
INSERT INTO projects (name, description, budget) VALUES ('Beta Project', 'Market research phase', 25000.00);

INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Design Database', 'Create normalized schema', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Setup CI/CD', 'Automate deployment pipelines', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Gather Requirements', 'Interview stakeholders', 1);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Observer');

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial design started.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 1, 'Waiting for infra approval.');

INSERT INTO project_assignments (task_id, user_id, effort_hours) VALUES (1, 1, 10);
INSERT INTO project_assignments (task_id, user_id, effort_hours) VALUES (2, 1, 5);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);

INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@example.com');
INSERT INTO users (username, email) VALUES ('dev_two', 'dev2@example.com');
INSERT INTO users (username, email) VALUES ('dev_three', 'dev3@example.com');
INSERT INTO users (username, email) VALUES ('qa_tester', 'qa@example.com');
INSERT INTO users (username, email) VALUES ('pm_lead', 'pm@example.com');

INSERT INTO projects (name, description, budget) VALUES ('Gamma Project', 'Refactoring legacy code', 10000.00);
INSERT INTO projects (name, description, budget) VALUES ('Delta Project', 'Cloud migration', 75000.00);

INSERT INTO project_tasks (project_id, title, description, priority) VALUES (3, 'Clean codebase', 'Remove unused imports', 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (4, 'Setup VPC', 'Configure network rules', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (4, 'Migrate DB', 'Export and Import data', 3);

INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 3, 'Refactoring is going well.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (4, 4, 'VPC configured successfully.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (5, 5, 'Starting DB migration soon.');

INSERT INTO project_members (project_id, user_id, role) VALUES (3, 3, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (4, 4, 'Engineer');
INSERT INTO project_members (project_id, user_id, role) VALUES (4, 5, 'PM');

INSERT INTO project_assignments (task_id, user_id, effort_hours) VALUES (3, 3, 20);
INSERT INTO project_assignments (task_id, user_id, effort_hours) VALUES (4, 4, 15);
INSERT INTO project_assignments (task_id, user_id, effort_hours) VALUES (5, 5, 30)