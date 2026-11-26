DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    role_name TEXT,
    department TEXT,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role TEXT,
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON team_members TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_manager;

GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON team_members TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_01', 'dev01@example.com');
INSERT INTO users (username, email) VALUES ('dev_user_02', 'dev02@example.com');
INSERT INTO users (username, email) VALUES ('qa_user_01', 'qa01@example.com');
INSERT INTO users (username, email) VALUES ('manager_user', 'mgr@example.com');

INSERT INTO projects (project_name, budget, status) VALUES ('Alpha Migration', 50000.00, 'ACTIVE');
INSERT INTO projects (project_name, budget, status) VALUES ('Beta Refactor', 75000.00, 'PLANNING');
INSERT INTO projects (project_name, budget, status) VALUES ('Gamma Security', 30000.00, 'COMPLETED');

INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 2, 'Setup DB Schema', 1);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 3, 'Configure Roles', 2);
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (2, 4, 'Refactor Auth', 1);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Initial commit of migration scripts.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Roles implemented for application_manager.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 4, 'Auth logic refactored successfully.');

INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 3, 'Backend Developer');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (2, 4, 'QA Engineer');

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE team_members ADD COLUMN phone_number TEXT;
ALTER TABLE team_members ADD COLUMN address TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN preferred_language TEXT DEFAULT 'en';
ALTER TABLE projects ADD COLUMN priority_level TEXT DEFAULT 'MEDIUM';

INSERT INTO users (username, email) VALUES ('support_user', 'support@example.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Delta Infrastructure', 100000.00, 'ON_HOLD');
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (3, 5, 'Review Documentation', 3);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Looks good.');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (3, 1, 'Project Manager');
INSERT INTO team_members (user_id, role_name, department) VALUES (1, 'Admin', 'IT');
INSERT INTO team_members (user_id, role_name, department) VALUES (2, 'Developer', 'Engineering');
INSERT INTO team_members (user_id, role_name, department) VALUES (3, 'Developer', 'Engineering');
INSERT INTO team_members (user_id, role_name, department) VALUES (4, 'QA', 'Testing');
INSERT INTO team_members (user_id, role_name, department) VALUES (5, 'Manager', 'Management');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE team_members ADD COLUMN office_location TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN feedback TEXT;
ALTER TABLE users ADD COLUMN avatar_url TEXT;
ALTER TABLE projects ADD COLUMN risk_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE team_members ADD COLUMN emergency_contact TEXT;

INSERT INTO users (username, email) VALUES ('intern_01', 'intern@example.com');
INSERT INTO projects (project_name, budget, status) VALUES ('Epsilon Research', 10000.00, 'PLANNING');
INSERT INTO tasks (project_id, assigned_to, title, priority) VALUES (1, 6, 'Clean Logs', 5);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 6, 'Cleaning up old logs.');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 6, 'Intern');
INSERT INTO team_members (user_id, role_name, department) VALUES (6, 'Intern', 'Research');

ALTER TABLE users ADD COLUMN last_ip_address TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE tasks ADD COLUMN difficulty_rating INTEGER DEFAULT 1;
ALTER TABLE team_members ADD COLUMN employment_type TEXT DEFAULT 'Full-time';
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN billable_hours NUMERIC(10,2) DEFAULT 0.00;
ALTER TABLE users ADD COLUMN two_factor_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE tasks ADD COLUMN dependencies INTEGER[];
ALTER TABLE team_members ADD COLUMN salary_grade INTEGER DEFAULT 1;