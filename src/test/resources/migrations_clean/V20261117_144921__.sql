DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS analyst_user;

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE project_details (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users_system(user_id),
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    role VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES project_details(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    task_title VARCHAR(1000),
    priority INTEGER,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    due_date DATE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_system(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_system(user_id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_primary BOOLEAN DEFAULT FALSE
);

GRANT SELECT, INSERT, UPDATE ON users_system TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_details TO service_app;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE ON task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO service_app;

GRANT SELECT ON users_system TO analyst_user;
GRANT SELECT ON project_details TO analyst_user;
GRANT SELECT ON user_profiles TO analyst_user;
GRANT SELECT ON project_members TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

INSERT INTO users_system (username, email, access_level) VALUES ('admin_root', 'admin@corp.com', 99);
INSERT INTO project_details (project_name, budget, status) VALUES ('Cloud Migration', 50000.00, 'in-progress');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'System', 'Admin');
INSERT INTO project_tasks (task_title, priority, project_id) VALUES ('Setup VPC', 1, 1);

COMMENT ON TABLE users_system IS 'Stores central directory of system users.';
COMMENT ON TABLE project_details IS 'Contains high-level business definitions for projects.';
COMMENT ON TABLE project_tasks IS 'Granular work items linked to specific project milestones.';
COMMENT ON TABLE task_comments IS 'Communication history for task threads.';
COMMENT ON TABLE project_members IS 'Association table linking users to specific projects.';
COMMENT ON TABLE project_assignments IS 'Detailed breakdown of labor distribution.';

ALTER TABLE users_system ADD COLUMN department_id INTEGER DEFAULT 0;
ALTER TABLE project_details ADD COLUMN owner_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50) DEFAULT 'none';

SELECT count(*) FROM users_system;
SELECT count(*) FROM project_details;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM project_members;
SELECT count(*) FROM project_assignments;
SELECT count(*) FROM users_system WHERE is_active = TRUE;
SELECT count(*) FROM project_details WHERE status = 'in-progress';
SELECT count(*) FROM project_tasks WHERE priority > 0;
SELECT now();