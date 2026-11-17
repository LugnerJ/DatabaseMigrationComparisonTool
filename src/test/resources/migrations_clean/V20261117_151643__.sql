DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS app_user;
DROP ROLE IF EXISTS app_admin;

CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50) DEFAULT 'pending',
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    details TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_admin;

INSERT INTO users (user_id, username, email) VALUES (1, 'admin_user', 'admin@example.com');
INSERT INTO users (user_id, username, email) VALUES (2, 'dev_one', 'dev1@example.com');
INSERT INTO users (user_id, username, email) VALUES (3, 'tester_one', 'test1@example.com');
INSERT INTO users (user_id, username, email) VALUES (4, 'analyst_one', 'ana1@example.com');
INSERT INTO projects (project_id, name, description, budget) VALUES (1, 'Main System Migration', 'Database migration project', 50000.00);
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'Admin', 'Root', 'Superuser account');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (2, 'Developer', 'One', 'Primary developer for migration');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (3, 'Test', 'User', 'QA tester');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (4, 'Data', 'Analyst', 'Reporting and metrics');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO tasks (task_id, project_id, title, status, priority, assigned_to) VALUES (1, 1, 'Initial Schema setup', 'completed', 1, 2);
INSERT INTO tasks (task_id, project_id, title, status, priority, assigned_to) VALUES (2, 1, 'Refactor Queries', 'in-progress', 2, 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Great job on the schema!');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Thanks, moving to next task.');
INSERT INTO project_assignments (project_id, user_id, details) VALUES (1, 1, 'Overseeing phase 1');
INSERT INTO project_assignments (project_id, user_id, details) VALUES (1, 2, 'Executing phase 1');
INSERT INTO projects (project_id, name, description, budget) VALUES (2, 'Beta Phase', 'Testing cycle', 10000.00);
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 3, 'QA');
INSERT INTO tasks (task_id, project_id, title, status) VALUES (3, 2, 'Manual QA', 'pending');
INSERT INTO project_assignments (project_id, user_id, details) VALUES (2, 3, 'Regression testing');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 4, 'Analyst');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 4, 'Please check logs after update');
INSERT INTO tasks (task_id, project_id, title, status, priority) VALUES (4, 1, 'Review logs', 'pending', 3);
INSERT INTO project_assignments (project_id, user_id, details) VALUES (1, 4, 'Performance report generation');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 4, 'Support');
INSERT INTO project_assignments (project_id, user_id, details) VALUES (2, 4, 'Support metrics');
INSERT INTO tasks (task_id, project_id, title, status) VALUES (5, 2, 'Performance Test', 'pending');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Ready for testing')