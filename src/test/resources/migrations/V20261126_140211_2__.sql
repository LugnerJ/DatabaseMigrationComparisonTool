DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS read_only_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    bio TEXT,
    avatar_url VARCHAR(500),
    preferences_theme VARCHAR(50) DEFAULT 'light'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100) DEFAULT 'contributor',
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    status VARCHAR(50) DEFAULT 'todo',
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    department_id INTEGER,
    assigned_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    notes TEXT
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO service_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

INSERT INTO users (username, email) VALUES ('admin', 'admin@system.local');
INSERT INTO users (username, email) VALUES ('dev1', 'dev1@system.local');
INSERT INTO projects (name, description, manager_id) VALUES ('Alpha', 'Initial Project', 1);
INSERT INTO tasks (project_id, title, description, assigned_to) VALUES (1, 'Setup DB', 'Initialize structure', 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting migration work.');
INSERT INTO profiles (user_id, bio) VALUES (1, 'System Administrator');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_assignments (project_id, department_id, notes) VALUES (1, 10, 'Standard assignment');
INSERT INTO users (username, email) VALUES ('user_3', 'u3@example.com');
INSERT INTO users (username, email) VALUES ('user_4', 'u4@example.com');
INSERT INTO users (username, email) VALUES ('user_5', 'u5@example.com');
INSERT INTO users (username, email) VALUES ('user_6', 'u6@example.com');
INSERT INTO users (username, email) VALUES ('user_7', 'u7@example.com');
INSERT INTO projects (name, description, manager_id) VALUES ('Beta', 'Beta phase', 1);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (2, 'Design API', 2);
INSERT INTO tasks (project_id, title, assigned_to) VALUES (2, 'Setup Auth', 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Design is ready.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 2, 'Auth pending.');
INSERT INTO profiles (user_id, bio) VALUES (2, 'Senior Developer');
INSERT INTO project_members (project_id, user_id) VALUES (2, 2);
INSERT INTO project_assignments (project_id, department_id) VALUES (2, 20);
INSERT INTO users (username, email) VALUES ('arch1', 'arch1@system.local');
INSERT INTO projects (name, description) VALUES ('Gamma', 'Architecture refactor');
INSERT INTO tasks (project_id, title) VALUES (3, 'Refactor schema');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Refactoring started.');
INSERT INTO profiles (user_id, bio) VALUES (3, 'Lead Architect');
INSERT INTO project_members (project_id, user_id) VALUES (3, 3);
INSERT INTO project_assignments (project_id, department_id) VALUES (3, 30);
INSERT INTO users (username, email) VALUES ('qa1', 'qa1@system.local');
INSERT INTO projects (name, description) VALUES ('Delta', 'QA testing');
INSERT INTO tasks (project_id, title) VALUES (4, 'Run tests');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 4, 'Tests running.');
INSERT INTO profiles (user_id, bio) VALUES (4, 'QA Engineer');
INSERT INTO project_members (project_id, user_id) VALUES (4, 4);
INSERT INTO project_assignments (project_id, department_id) VALUES (4, 40);
INSERT INTO users (username, email) VALUES ('ops1', 'ops1@system.local');
INSERT INTO projects (name, description) VALUES ('Epsilon', 'DevOps');
INSERT INTO tasks (project_id, title) VALUES (5, 'Deployment');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 5, 'Deployment scheduled.');
INSERT INTO profiles (user_id, bio) VALUES (5, 'Ops Lead');
INSERT INTO project_members (project_id, user_id) VALUES (5, 5);
INSERT INTO project_assignments (project_id, department_id) VALUES (5, 50);
INSERT INTO users (username, email) VALUES ('hr1', 'hr1@system.local');
INSERT INTO projects (name, description) VALUES ('Zeta', 'HR Portal');
INSERT INTO tasks (project_id, title) VALUES (6, 'Employee sync');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 6, 'HR portal integration.');
INSERT INTO profiles (user_id, bio) VALUES (6, 'HR Specialist');
INSERT INTO project_members (project_id, user_id) VALUES (6, 6);
INSERT INTO project_assignments (project_id, department_id) VALUES (6, 60);
INSERT INTO users (username, email) VALUES ('sales1', 'sales1@system.local');
INSERT INTO projects (name, description) VALUES ('Eta', 'Sales Dashboard');
INSERT INTO tasks (project_id, title) VALUES (7, 'Client report');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 7, 'Sales report generated.');
INSERT INTO profiles (user_id, bio) VALUES (7, 'Sales Manager');
INSERT INTO project_members (project_id, user_id) VALUES (7, 7);
INSERT INTO project_assignments (project_id, department_id) VALUES (7, 70);
INSERT INTO users (username, email) VALUES ('intern1', 'i1@system.local');
INSERT INTO projects (name, description) VALUES ('Theta', 'Documentation');
INSERT INTO tasks (project_id, title) VALUES (8, 'Write docs');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (8, 8, 'Writing docs.');
INSERT INTO profiles (user_id, bio) VALUES (8, 'Intern');
INSERT INTO project_members (project_id, user_id) VALUES (8, 8);
INSERT INTO project_assignments (project_id, department_id) VALUES (8, 80);
INSERT INTO users (username, email) VALUES ('support1', 's1@system.local');
INSERT INTO projects (name, description) VALUES ('Iota', 'Customer Support');
INSERT INTO tasks (project_id, title) VALUES (9, 'Ticket review');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (9, 9, 'Ticket review ongoing.');
INSERT INTO profiles (user_id, bio) VALUES (9, 'Support Agent');
INSERT INTO project_members (project_id, user_id) VALUES (9, 9);
INSERT INTO project_assignments (project_id, department_id) VALUES (9, 90);
INSERT INTO users (username, email) VALUES ('sec1', 'sec1@system.local');
INSERT INTO projects (name, description) VALUES ('Kappa', 'Security Audit');
INSERT INTO tasks (project_id, title) VALUES (10, 'Penetration test');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (10, 10, 'Security audit in progress.');
INSERT INTO profiles (user_id, bio) VALUES (10, 'Security Officer');
INSERT INTO project_members (project_id, user_id) VALUES (10, 10);
INSERT INTO project_assignments (project_id, department_id) VALUES (10, 100)