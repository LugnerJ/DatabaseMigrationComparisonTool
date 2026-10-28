DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    rank_level INTEGER DEFAULT 1
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    bio TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(10),
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    post_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(100),
    access_level INTEGER
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_read;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_write;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_write;

INSERT INTO departments (dept_name, budget_code) VALUES ('Engineering', 'ENG-100');
INSERT INTO departments (dept_name, budget_code) VALUES ('Marketing', 'MKT-200');
INSERT INTO departments (dept_name, budget_code) VALUES ('HR', 'HR-300');
INSERT INTO departments (dept_name, budget_code) VALUES ('Finance', 'FIN-400');
INSERT INTO departments (dept_name, budget_code) VALUES ('Support', 'SUP-500');

INSERT INTO users (username, email, dept_id, hire_date) VALUES ('alice_dev', 'alice@company.com', 1, '2020-01-15');
INSERT INTO users (username, email, dept_id, hire_date) VALUES ('bob_mark', 'bob@company.com', 2, '2021-03-22');
INSERT INTO users (username, email, dept_id, hire_date) VALUES ('charlie_hr', 'charlie@company.com', 3, '2019-11-05');
INSERT INTO users (username, email, dept_id, hire_date) VALUES ('dave_fin', 'dave@company.com', 4, '2022-07-19');

ALTER TABLE users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours DECIMAL(10,2);
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);

INSERT INTO projects (project_name, start_date, status, manager_id, complexity_score) VALUES ('Alpha', '2023-01-01', 'active', 1, 10);
INSERT INTO projects (project_name, start_date, status, manager_id, complexity_score) VALUES ('Beta', '2023-02-01', 'planning', 2, 5);
INSERT INTO projects (project_name, start_date, status, manager_id, complexity_score) VALUES ('Gamma', '2023-03-01', 'active', 1, 8);

INSERT INTO tasks (project_id, description, priority, assigned_to, estimated_hours) VALUES (1, 'Setup DB', 1, 1, 5.5);
INSERT INTO tasks (project_id, description, priority, assigned_to, estimated_hours) VALUES (1, 'API Design', 2, 1, 10.0);
INSERT INTO tasks (project_id, description, priority, assigned_to, estimated_hours) VALUES (2, 'Campaign Plan', 1, 2, 20.0);

INSERT INTO project_assignments (project_id, user_id, role_description, access_level) VALUES (1, 1, 'Lead', 5);
INSERT INTO project_assignments (project_id, user_id, role_description, access_level) VALUES (2, 2, 'Lead', 5);
INSERT INTO project_assignments (project_id, user_id, role_description, access_level) VALUES (3, 1, 'Contributor', 3);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial commit done.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Swagger docs pending.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 2, 'Audience target identified.');

UPDATE projects SET complexity_score = complexity_score + 1 WHERE status = 'active';
UPDATE users SET rank_level = rank_level + 1 WHERE hire_date < '2020-01-01';
UPDATE tasks SET estimated_hours = estimated_hours * 1.1 WHERE priority = 1;
UPDATE departments SET office_location = 'New York' WHERE dept_name = 'Engineering';
UPDATE departments SET office_location = 'London' WHERE dept_name = 'Marketing';
UPDATE departments SET office_location = 'Tokyo' WHERE dept_name = 'HR';
UPDATE departments SET office_location = 'Berlin' WHERE dept_name = 'Finance';
UPDATE departments SET office_location = 'Paris' WHERE dept_name = 'Support';

INSERT INTO user_profiles (user_id, bio, phone_number, preferred_language) VALUES (1, 'Fullstack dev', '555-0101', 'en');
INSERT INTO user_profiles (user_id, bio, phone_number, preferred_language) VALUES (2, 'Marketing wiz', '555-0102', 'en');
INSERT INTO user_profiles (user_id, bio, phone_number, preferred_language) VALUES (3, 'HR expert', '555-0103', 'fr');
INSERT INTO user_profiles (user_id, bio, phone_number, preferred_language) VALUES (4, 'Number cruncher', '555-0104', 'de');

ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN phone_work VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);

UPDATE projects SET cost_center = 'CC-101' WHERE project_id = 1;
UPDATE projects SET cost_center = 'CC-102' WHERE project_id = 2;
UPDATE projects SET cost_center = 'CC-103' WHERE project_id = 3;
UPDATE tasks SET is_flagged = TRUE WHERE priority > 2;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    executed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (event_name) VALUES ('Migration Started');
INSERT INTO audit_log (event_name) VALUES ('Tables Created');
INSERT INTO audit_log (event_name) VALUES ('Users Defined');
INSERT INTO audit_log (event_name) VALUES ('Permissions Granted');
INSERT INTO audit_log (event_name) VALUES ('Data Populated');
INSERT INTO audit_log (event_name) VALUES ('Schema Tweaked');
INSERT INTO audit_log (event_name) VALUES ('Migration Completed');