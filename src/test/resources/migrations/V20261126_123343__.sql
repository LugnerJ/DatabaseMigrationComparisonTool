DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS application_user_v1;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    office_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_system (
    user_id INTEGER PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hashed_password TEXT NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    role TEXT DEFAULT 'staff',
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planning',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    assigned_role TEXT,
    join_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users_system(user_id),
    title TEXT NOT NULL,
    details TEXT,
    estimated_hours INTEGER,
    status TEXT DEFAULT 'todo'
);

INSERT INTO departments (department_id, name, office_location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_id, name, office_location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);

INSERT INTO users_system (user_id, username, email, hashed_password) VALUES (1, 'admin', 'admin@system.local', 'iAmAHighlySecure!Password!1');
INSERT INTO users_system (user_id, username, email, hashed_password) VALUES (2, 'dev_user', 'dev@system.local', 'iAmAHighlySecure!Password!1');

CREATE USER application_user_v1 WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO application_user_v1;
GRANT SELECT, INSERT, UPDATE ON users_system TO application_user_v1;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user_v1;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user_v1;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user_v1;

INSERT INTO projects (project_id, department_id, title, description, status, priority) VALUES (1, 1, 'Core Infrastructure', 'Upgrade database clusters', 'active', 3);
INSERT INTO projects (project_id, department_id, title, description, status, priority) VALUES (2, 2, 'Campaign Alpha', 'Market research for product launch', 'planning', 2);

INSERT INTO project_tasks (task_id, project_id, assigned_to, title, details, estimated_hours, status) VALUES (1, 1, 2, 'Query Optimization', 'Review slow indices', 20, 'in_progress');
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, details, estimated_hours, status) VALUES (2, 1, 2, 'Vacuum Analysis', 'Clean up bloated tables', 10, 'todo');

ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE users_system ADD COLUMN phone_number TEXT;
ALTER TABLE users_system ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;

UPDATE departments SET internal_code = 'ENG-001' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT-001' WHERE department_id = 2;
UPDATE users_system SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE users_system SET bio = 'Lead Developer' WHERE user_id = 2;
UPDATE projects SET repository_url = 'git@github.com:corp/infra.git' WHERE project_id = 1;
UPDATE project_tasks SET due_date = '2024-12-31' WHERE task_id = 1;

INSERT INTO project_members (member_id, project_id, user_id, assigned_role) VALUES (1, 1, 2, 'Lead');
INSERT INTO project_members (member_id, project_id, user_id, assigned_role) VALUES (2, 2, 1, 'Manager');

COMMENT ON TABLE departments IS 'Organizational divisions';
COMMENT ON TABLE users_system IS 'Authenticated system users';
COMMENT ON TABLE projects IS 'Active and planned initiatives';
COMMENT ON TABLE project_tasks IS 'Granular work units';

INSERT INTO project_tasks (task_id, project_id, assigned_to, title, details, estimated_hours, status) VALUES (3, 2, 1, 'Ad Copywriting', 'Prepare social media drafts', 5, 'todo');
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, details, estimated_hours, status) VALUES (4, 1, 2, 'Backup Verification', 'Verify nightly rsync logs', 2, 'todo');
INSERT INTO project_tasks (task_id, project_id, assigned_to, title, details, estimated_hours, status) VALUES (5, 2, 1, 'Target Audience Analysis', 'Analyze demographics', 15, 'in_progress');

UPDATE users_system SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE projects SET progress_percentage = 25 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 2;

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name TEXT,
    event_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER
);

INSERT INTO audit_logs (event_name, actor_id) VALUES ('Initial Migration Finished', 1);

UPDATE projects SET status = 'active' WHERE project_id = 2;
UPDATE project_tasks SET status = 'completed' WHERE task_id = 1;
UPDATE users_system SET role = 'superuser' WHERE user_id = 1;

ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET is_flagged = TRUE WHERE estimated_hours > 15;

CREATE TABLE contact_info (
    contact_id INTEGER PRIMARY KEY,
    owner_id INTEGER REFERENCES users_system(user_id),
    address TEXT,
    zip_code TEXT
);

INSERT INTO contact_info (contact_id, owner_id, address, zip_code) VALUES (1, 1, '123 Tech Way', '90210');
INSERT INTO contact_info (contact_id, owner_id, address, zip_code) VALUES (2, 2, '456 Innovation Blvd', '94105');

ALTER TABLE contact_info ADD COLUMN region TEXT;
UPDATE contact_info SET region = 'North' WHERE contact_id = 1;
UPDATE contact_info SET region = 'West' WHERE contact_id = 2;

CREATE TABLE project_tags (
    tag_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    tag_name TEXT
);

INSERT INTO project_tags (tag_id, project_id, tag_name) VALUES (1, 1, 'Infrastructure');
INSERT INTO project_tags (tag_id, project_id, tag_name) VALUES (2, 1, 'Security');
INSERT INTO project_tags (tag_id, project_id, tag_name) VALUES (3, 2, 'Marketing');

GRANT SELECT, INSERT, UPDATE ON audit_logs TO application_user_v1;
GRANT SELECT, INSERT, UPDATE ON contact_info TO application_user_v1;
GRANT SELECT, INSERT, UPDATE ON project_tags TO application_user_v1;

INSERT INTO audit_logs (event_name, actor_id) VALUES ('Final System Polish', 1)