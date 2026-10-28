DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_contributor;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget_code INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    status VARCHAR(50),
    last_login TIMESTAMP,
    years_of_experience INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_type VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    comment_body TEXT,
    post_date TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    department_id INTEGER REFERENCES departments(department_id),
    allocation_percentage INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_contributor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON users_profiles TO project_manager;
GRANT SELECT ON project_tasks TO task_contributor;
GRANT INSERT ON task_comments TO task_contributor;

INSERT INTO departments (department_name, budget_code) VALUES ('Engineering', 101);
INSERT INTO departments (department_name, budget_code) VALUES ('Marketing', 102);
INSERT INTO departments (department_name, budget_code) VALUES ('HR', 103);
INSERT INTO departments (department_name, budget_code) VALUES ('Sales', 104);
INSERT INTO departments (department_name, budget_code) VALUES ('Research', 105);

INSERT INTO users_profiles (username, email, department_id) VALUES ('alice', 'alice@company.com', 1);
INSERT INTO users_profiles (username, email, department_id) VALUES ('bob', 'bob@company.com', 1);
INSERT INTO users_profiles (username, email, department_id) VALUES ('charlie', 'charlie@company.com', 2);
INSERT INTO users_profiles (username, email, department_id) VALUES ('david', 'david@company.com', 3);
INSERT INTO users_profiles (username, email, department_id) VALUES ('eve', 'eve@company.com', 4);

INSERT INTO projects (project_name, priority_level) VALUES ('Alpha', 1);
INSERT INTO projects (project_name, priority_level) VALUES ('Beta', 2);
INSERT INTO projects (project_name, priority_level) VALUES ('Gamma', 3);

INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Design', 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (1, 'Develop', 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (2, 'Research', 3);

ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_value VARCHAR(20);

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Work in progress');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 1, 'Review required');

CREATE TABLE archive_log (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(20),
    timestamp_occured TIMESTAMP
);

INSERT INTO archive_log (table_name, action_type) VALUES ('projects', 'INIT');
INSERT INTO archive_log (table_name, action_type) VALUES ('users_profiles', 'INIT');

ALTER TABLE departments ADD COLUMN site_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN join_date DATE;

INSERT INTO project_members (project_id, user_id, role_type) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (2, 2, 'Support');

UPDATE projects SET progress_pct = 50 WHERE project_id = 1;
UPDATE projects SET progress_pct = 20 WHERE project_id = 2;

CREATE TABLE audit_trail (
    audit_id SERIAL PRIMARY KEY,
    entity_name VARCHAR(100),
    old_value TEXT,
    new_value TEXT
);

INSERT INTO audit_trail (entity_name, new_value) VALUES ('project_tasks', 'Priority set to HIGH');

ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES users_profiles(user_id);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;

INSERT INTO project_assignments (project_id, department_id, allocation_percentage) VALUES (1, 1, 100);
INSERT INTO project_assignments (project_id, department_id, allocation_percentage) VALUES (2, 2, 50);

ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

INSERT INTO audit_trail (entity_name, new_value) VALUES ('users', 'Profile updated');

ALTER TABLE departments ADD COLUMN manager_user_id INTEGER REFERENCES users_profiles(user_id);

INSERT INTO projects (project_name, priority_level) VALUES ('Delta', 4);
INSERT INTO projects (project_name, priority_level) VALUES ('Epsilon', 5);

ALTER TABLE projects ADD COLUMN category_tag VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN bio TEXT;

INSERT INTO archive_log (table_name, action_type) VALUES ('project_tasks', 'CLEANUP');
INSERT INTO archive_log (table_name, action_type) VALUES ('project_assignments', 'MAINTENANCE');

ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 3, 'Initial research complete');

ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_members ADD COLUMN security_level INTEGER;

INSERT INTO project_members (project_id, user_id, role_type) VALUES (3, 5, 'Consultant');

UPDATE projects SET budget_estimate = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget_estimate = 75000.00 WHERE project_id = 2;

INSERT INTO archive_log (table_name, action_type) VALUES ('audit_trail', 'ROTATE');

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE departments ADD COLUMN division_code VARCHAR(10);

INSERT INTO audit_trail (entity_name, new_value) VALUES ('departments', 'New division added');

ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER REFERENCES project_tasks(task_id);
ALTER TABLE users_profiles ADD COLUMN access_token VARCHAR(255);

INSERT INTO project_tasks (project_id, task_name, assigned_to) VALUES (3, 'Review', 5);

ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;

INSERT INTO archive_log (table_name, action_type) VALUES ('system', 'VACUUM');

ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN external_link VARCHAR(255);

INSERT INTO audit_trail (entity_name, new_value) VALUES ('system', 'Security patch 1.0.1');

ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE users_profiles ADD COLUMN notification_pref VARCHAR(20);

INSERT INTO project_assignments (project_id, department_id, allocation_percentage) VALUES (3, 4, 30);

ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN internal_memo TEXT;

INSERT INTO archive_log (table_name, action_type) VALUES ('db_stats', 'UPDATE');

ALTER TABLE departments ADD COLUMN head_office_address VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN hiring_date DATE;

INSERT INTO audit_trail (entity_name, new_value) VALUES ('auth', 'Session reset');

ALTER TABLE projects ADD COLUMN encryption_level VARCHAR(20);
ALTER TABLE project_members ADD COLUMN contact_extension VARCHAR(10);

INSERT INTO project_members (project_id, user_id, role_type) VALUES (1, 4, 'Analyst');

ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE departments ADD COLUMN establishment_year INTEGER;

INSERT INTO archive_log (table_name, action_type) VALUES ('migration', 'COMPLETED');