DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    phone_number VARCHAR(20),
    department VARCHAR(100),
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id),
    priority_level INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active_status BOOLEAN DEFAULT TRUE
);
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE project_members_member_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE task_comments_comment_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE project_assignments_assignment_id_seq TO application_user;
INSERT INTO users (username, email, first_name, last_name) VALUES ('admin', 'admin@example.com', 'System', 'Admin');
INSERT INTO projects (project_name, description, owner_id) VALUES ('Alpha Project', 'Initial testing project', 1);
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Setup DB', 'In Progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration completed successfully.');
INSERT INTO users (username, email) VALUES ('dev1', 'dev1@example.com');
INSERT INTO users (username, email) VALUES ('dev2', 'dev2@example.com');
INSERT INTO users (username, email) VALUES ('manager1', 'manager1@example.com');
INSERT INTO projects (project_name, owner_id) VALUES ('Beta Project', 1);
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Design API', 'Open');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Setup CI', 'Open');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'User Auth', 'Open');
INSERT INTO project_tasks (project_id, title, status) VALUES (2, 'Data Modeling', 'In Progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Checking requirements.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'CI pipeline ready.');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 3);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 4);
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 4, 'Manager');
INSERT INTO users (username, email) VALUES ('guest', 'guest@example.com');
INSERT INTO users (username, email) VALUES ('tester', 'tester@example.com');
INSERT INTO users (username, email) VALUES ('support', 'support@example.com');
INSERT INTO users (username, email) VALUES ('auditor', 'auditor@example.com');
INSERT INTO users (username, email) VALUES ('hr', 'hr@example.com');
INSERT INTO users (username, email) VALUES ('marketing', 'marketing@example.com');
INSERT INTO users (username, email) VALUES ('sales', 'sales@example.com');
INSERT INTO users (username, email) VALUES ('finance', 'finance@example.com');
INSERT INTO projects (project_name, owner_id) VALUES ('Gamma Project', 1);
INSERT INTO project_tasks (project_id, title, status) VALUES (3, 'Review Docs', 'Pending');
INSERT INTO project_tasks (project_id, title, status) VALUES (3, 'Compliance Check', 'Open');
INSERT INTO project_tasks (project_id, title, status) VALUES (3, 'Security Audit', 'Open');
INSERT INTO project_tasks (project_id, title, status) VALUES (3, 'Performance Tune', 'Open');
INSERT INTO project_tasks (project_id, title, status) VALUES (3, 'Refactor Cache', 'Open');
INSERT INTO project_tasks (project_id, title, status) VALUES (3, 'Optimize Queries', 'Open');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 4, 'Compliance check pending review.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 4, 'Security audit scheduled.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 2, 'Performance tuning started.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 3, 'Cache refactoring complete.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (8, 2, 'Query optimization ongoing.');