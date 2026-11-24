DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS dev_user_01;
DROP USER IF EXISTS dev_user_02;
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance INTEGER DEFAULT 0,
    department_code CHAR(5),
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget INTEGER,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER,
    priority_level SMALLINT
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_type VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_title VARCHAR(255) NOT NULL,
    assigned_to INTEGER,
    status_code VARCHAR(20),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    author_id INTEGER NOT NULL,
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    project_id INTEGER NOT NULL,
    assigned_date DATE
);
CREATE USER dev_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users_profiles TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON projects TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON project_members TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON task_comments TO dev_user_01;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO dev_user_01;
GRANT SELECT ON users_profiles TO dev_user_02;
GRANT SELECT ON projects TO dev_user_02;
GRANT SELECT ON project_tasks TO dev_user_02;
INSERT INTO users_profiles (username, email, department_code) VALUES ('admin_user', 'admin@corp.com', 'MGMT');
INSERT INTO projects (project_name, budget, priority_level) VALUES ('Alpha Initiative', 50000, 1);
INSERT INTO projects (project_name, budget, priority_level) VALUES ('Beta Expansion', 75000, 2);
INSERT INTO projects (project_name, budget, priority_level) VALUES ('Gamma Research', 120000, 1);
INSERT INTO project_tasks (project_id, task_title, status_code, estimated_hours) VALUES (1, 'Design UI', 'OPEN', 40);
INSERT INTO project_tasks (project_id, task_title, status_code, estimated_hours) VALUES (1, 'Setup DB', 'IN_PROGRESS', 20);
INSERT INTO project_tasks (project_id, task_title, status_code, estimated_hours) VALUES (2, 'Draft Specs', 'OPEN', 15);
ALTER TABLE users_profiles ADD COLUMN internal_note TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_value INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 1;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users_profiles ADD COLUMN zip_code INTEGER;
ALTER TABLE users_profiles ADD COLUMN country_code CHAR(3);
ALTER TABLE projects ADD COLUMN location_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
UPDATE users_profiles SET internal_note = 'Primary admin account' WHERE username = 'admin_user';
UPDATE projects SET is_archived = TRUE WHERE project_name = 'Gamma Research';
UPDATE project_tasks SET priority_value = 5 WHERE status_code = 'OPEN';
UPDATE project_tasks SET category_tag = 'DEVELOPMENT' WHERE task_title = 'Setup DB';
UPDATE project_tasks SET category_tag = 'DESIGN' WHERE task_title = 'Design UI';
UPDATE users_profiles SET account_balance = account_balance + 1000 WHERE department_code = 'MGMT';
ALTER TABLE users_profiles ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN visibility_level SET DEFAULT 1;
ALTER TABLE project_members ALTER COLUMN joined_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ALTER COLUMN status_code SET DEFAULT 'PENDING';
ALTER TABLE users_profiles ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_tasks ALTER COLUMN estimated_hours SET DEFAULT 0;
ALTER TABLE users_profiles ALTER COLUMN login_count SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0;
ALTER TABLE project_members ALTER COLUMN hours_allocated SET DEFAULT 0;
ALTER TABLE project_tasks ALTER COLUMN priority_value SET DEFAULT 0;
ALTER TABLE users_profiles ALTER COLUMN zip_code SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN is_archived SET DEFAULT FALSE;
ALTER TABLE task_comments ALTER COLUMN visibility_level SET DEFAULT 0;
ALTER TABLE users_profiles ALTER COLUMN internal_note SET DEFAULT 'N/A';
ALTER TABLE users_profiles ALTER COLUMN middle_name SET DEFAULT '';
ALTER TABLE users_profiles ALTER COLUMN country_code SET DEFAULT 'USA';
ALTER TABLE project_tasks ALTER COLUMN category_tag SET DEFAULT 'GENERAL';
ALTER TABLE project_assignments ALTER COLUMN phase_name SET DEFAULT 'INITIAL';
ALTER TABLE project_tasks ALTER COLUMN blocker_id SET DEFAULT 0;
ALTER TABLE users_profiles ALTER COLUMN phone_number SET DEFAULT '000-000-0000';
ALTER TABLE projects ALTER COLUMN location_code SET DEFAULT 'HQ';
ALTER TABLE users_profiles ALTER COLUMN account_balance SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN description SET DEFAULT '';
ALTER TABLE project_members ALTER COLUMN role_type SET DEFAULT 'CONTRIBUTOR';
ALTER TABLE project_tasks ALTER COLUMN task_title SET DEFAULT 'Untitled Task';
ALTER TABLE task_comments ALTER COLUMN comment_text SET DEFAULT '';
ALTER TABLE project_assignments ALTER COLUMN project_id SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN project_id SET DEFAULT 1;
ALTER TABLE project_members ALTER COLUMN project_id SET DEFAULT 1;
ALTER TABLE project_members ALTER COLUMN user_id SET DEFAULT 1;
ALTER TABLE task_comments ALTER COLUMN task_id SET DEFAULT 1;
ALTER TABLE task_comments ALTER COLUMN author_id SET DEFAULT 1;
ALTER TABLE project_assignments ALTER COLUMN task_id SET DEFAULT 1;
ALTER TABLE users_profiles ALTER COLUMN username SET DEFAULT 'guest';
ALTER TABLE users_profiles ALTER COLUMN email SET DEFAULT 'none@none.com';
ALTER TABLE projects ALTER COLUMN project_name SET DEFAULT 'Untitled Project';
ALTER TABLE projects ALTER COLUMN manager_id SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN assigned_to SET DEFAULT 1;
ALTER TABLE project_tasks ALTER COLUMN due_date SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users_profiles ALTER COLUMN last_login SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users_profiles ALTER COLUMN department_code SET DEFAULT 'NONE';
ALTER TABLE projects ALTER COLUMN start_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN end_date SET DEFAULT CURRENT_DATE;
ALTER TABLE project_members ALTER COLUMN membership_id DROP DEFAULT;
ALTER TABLE projects ALTER COLUMN project_id DROP DEFAULT;
ALTER TABLE users_profiles ALTER COLUMN user_id DROP DEFAULT;
ALTER TABLE project_tasks ALTER COLUMN task_id DROP DEFAULT;
ALTER TABLE task_comments ALTER COLUMN comment_id DROP DEFAULT;
ALTER TABLE project_assignments ALTER COLUMN assignment_id DROP DEFAULT;
SELECT count(*) FROM users_profiles;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT current_user;