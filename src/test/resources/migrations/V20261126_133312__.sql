DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    department_code VARCHAR(10)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    priority_level INTEGER,
    estimated_hours INTEGER,
    status VARCHAR(20)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_modified_by VARCHAR(50);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN workload_weight INTEGER DEFAULT 10;

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO application_user;

GRANT SELECT ON TABLE users TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE project_members TO reporting_user;
GRANT SELECT ON TABLE project_tasks TO reporting_user;
GRANT SELECT ON TABLE task_comments TO reporting_user;
GRANT SELECT ON TABLE project_assignments TO reporting_user;

INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO projects (project_name, project_description, budget) VALUES ('Migration Alpha', 'Database Schema Evolution', 50000.00);
INSERT INTO projects (project_name, project_description, budget) VALUES ('Reporting Beta', 'Analytics Dashboard', 25000.00);
INSERT INTO project_tasks (project_id, task_name, priority_level, status) VALUES (1, 'Schema Design', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, priority_level, status) VALUES (1, 'Data Migration', 2, 'Pending');
INSERT INTO project_tasks (project_id, task_name, priority_level, status) VALUES (2, 'Dashboard UI', 1, 'Completed');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial phase started');
INSERT INTO project_assignments (task_id, user_id) VALUES (1, 1);

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET budget = budget * 1.10 WHERE project_name LIKE 'Migration%';
UPDATE project_tasks SET status = 'Done' WHERE status = 'Completed';
UPDATE task_comments SET is_flagged = TRUE WHERE comment_text LIKE '%urgent%';
UPDATE project_members SET role = 'Manager' WHERE role = 'Lead';

DELETE FROM project_assignments WHERE assignment_id > 1000;
DELETE FROM task_comments WHERE comment_id > 1000;
DELETE FROM project_tasks WHERE status = 'Archived';

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(255);
ALTER TABLE projects ALTER COLUMN project_description TYPE VARCHAR(1000);
ALTER TABLE task_comments ALTER COLUMN comment_text TYPE VARCHAR(2000);
ALTER TABLE project_tasks ALTER COLUMN task_name TYPE VARCHAR(500);

INSERT INTO users (username, email) VALUES ('temp_user_1', 'temp1@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_2', 'temp2@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_3', 'temp3@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_4', 'temp4@test.com');
INSERT INTO users (username, email) VALUES ('temp_user_5', 'temp5@test.com');
INSERT INTO projects (project_name) VALUES ('Project X'), ('Project Y'), ('Project Z'), ('Project A'), ('Project B');