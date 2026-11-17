DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_manager;
DROP USER IF EXISTS app_user_reporter;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    department_id INTEGER,
    office_code CHAR(5),
    login_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1,
    project_lead_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title TEXT NOT NULL,
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    due_date DATE,
    assigned_user_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    assignment_details TEXT
);

CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_manager;

GRANT SELECT ON users TO app_user_reporter;
GRANT SELECT ON projects TO app_user_reporter;
GRANT SELECT ON project_members TO app_user_reporter;
GRANT SELECT ON project_tasks TO app_user_reporter;
GRANT SELECT ON task_comments TO app_user_reporter;
GRANT SELECT ON project_assignments TO app_user_reporter;

INSERT INTO users (username, email, department_id, office_code) VALUES ('admin_user', 'admin@corp.com', 1, 'OFF01');
INSERT INTO users (username, email, department_id, office_code) VALUES ('staff_one', 'staff1@corp.com', 2, 'OFF02');
INSERT INTO users (username, email, department_id, office_code) VALUES ('staff_two', 'staff2@corp.com', 2, 'OFF02');

INSERT INTO projects (project_name, start_date, budget, priority) VALUES ('Alpha Project', '2024-01-01', 50000.00, 1);
INSERT INTO projects (project_name, start_date, budget, priority) VALUES ('Beta Project', '2024-02-01', 75000.00, 2);

INSERT INTO project_tasks (project_id, task_title, task_description) VALUES (1, 'Setup DB', 'Initialize database structure');
INSERT INTO project_tasks (project_id, task_title, task_description) VALUES (1, 'Refactor UI', 'Update styling for dashboard');
INSERT INTO project_tasks (project_id, task_title, task_description) VALUES (2, 'CI/CD Pipeline', 'Implement automated deployments');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting DB migration');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'DB structure is ready');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Pending approval for UI changes');

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 3, 'Developer');

INSERT INTO project_assignments (project_id, assignment_details) VALUES (1, 'High priority initiative');
INSERT INTO project_assignments (project_id, assignment_details) VALUES (2, 'Research and development task');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN status_code INTEGER;
ALTER TABLE projects ADD COLUMN owner_dept TEXT;
ALTER TABLE project_tasks ADD COLUMN priority_level TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN estimated_hours INTEGER;

UPDATE users SET bio = 'Senior Systems Engineer', phone_number = '555-0101' WHERE username = 'admin_user';
UPDATE projects SET status_code = 1, owner_dept = 'Engineering' WHERE project_name = 'Alpha Project';
UPDATE projects SET status_code = 0, owner_dept = 'R&D' WHERE project_name = 'Beta Project';
UPDATE project_tasks SET priority_level = 'High' WHERE task_title = 'Setup DB';
UPDATE project_tasks SET priority_level = 'Medium' WHERE task_title = 'CI/CD Pipeline';
UPDATE task_comments SET is_flagged = TRUE WHERE comment_text LIKE '%Pending%';
UPDATE project_members SET security_clearance = 5 WHERE role_name = 'Manager';
UPDATE project_assignments SET estimated_hours = 120 WHERE assignment_details LIKE '%High priority%';

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN start_date SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_title SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN joined_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;

-- End of long migration script