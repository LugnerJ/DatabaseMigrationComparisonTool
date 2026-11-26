DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS reporting_analyst;

CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    date_of_birth DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE, DELETE ON system_users TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_svc;

GRANT SELECT ON system_users TO reporting_analyst;
GRANT SELECT ON user_profiles TO reporting_analyst;
GRANT SELECT ON projects TO reporting_analyst;
GRANT SELECT ON project_members TO reporting_analyst;
GRANT SELECT ON project_tasks TO reporting_analyst;
GRANT SELECT ON task_comments TO reporting_analyst;
GRANT SELECT ON project_assignments TO reporting_analyst;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Administrator');
INSERT INTO projects (project_name, budget, start_date) VALUES ('Alpha Migration', 50000.00, '2023-01-01');
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Schema Definition', 5);

INSERT INTO system_users (username, email) VALUES ('j_doe', 'jdoe@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'John', 'Doe');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 2, 'Documentation', 2);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Initial commit of the schema definitions');

INSERT INTO system_users (username, email) VALUES ('s_smith', 'ssmith@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Sarah', 'Smith');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Lead');
INSERT INTO project_tasks (project_id, assigned_to, task_name, priority) VALUES (1, 3, 'Code Review', 10);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 3, 'Approving the design document');

INSERT INTO system_users (username, email) VALUES ('b_wayne', 'bwayne@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (4, 'Bruce', 'Wayne');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 4, 'Stakeholder');

INSERT INTO system_users (username, email) VALUES ('c_kent', 'ckent@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (5, 'Clark', 'Kent');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 5, 'QA');

INSERT INTO system_users (username, email) VALUES ('d_prince', 'dprince@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (6, 'Diana', 'Prince');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 6, 'Architect');

INSERT INTO system_users (username, email) VALUES ('a_curry', 'acurry@example.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (7, 'Arthur', 'Curry');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 7, 'Support');

INSERT INTO project_assignments (task_id, project_id) VALUES (1, 1);
INSERT INTO project_assignments (task_id, project_id) VALUES (2, 1);
INSERT INTO project_assignments (task_id, project_id) VALUES (3, 1);

UPDATE projects SET status = 'active' WHERE project_id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;

ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER DEFAULT 0;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);