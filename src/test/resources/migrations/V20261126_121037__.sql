DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS guest_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2) DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    location_code VARCHAR(10)
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    joined_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    rank_level INTEGER DEFAULT 1,
    status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 0,
    owner_id INTEGER REFERENCES users(user_id),
    is_internal BOOLEAN DEFAULT TRUE,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(500),
    complexity_score INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER DEFAULT 0
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER guest_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON departments, users, projects TO guest_analyst;

INSERT INTO departments (name, budget, location_code) VALUES ('Engineering', 500000.00, 'NYC');
INSERT INTO departments (name, budget, location_code) VALUES ('Marketing', 250000.00, 'SF');

INSERT INTO users (username, email, department_id) VALUES ('admin_user', 'admin@corp.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('marketing_lead', 'lead@corp.com', 2);

INSERT INTO projects (project_name, priority, owner_id) VALUES ('Cloud Migration', 1, 1);
INSERT INTO projects (project_name, priority, owner_id) VALUES ('Q3 Campaign', 2, 2);

INSERT INTO tasks (project_id, assigned_to, title, complexity_score) VALUES (1, 1, 'Setup Kubernetes', 10);
INSERT INTO tasks (project_id, assigned_to, title, complexity_score) VALUES (2, 2, 'Ad Copy', 5);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial setup completed');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Pending approval');

INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (1, 1, 40);
INSERT INTO project_assignments (project_id, user_id, hours_allocated) VALUES (2, 2, 20);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_pct INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);
ALTER TABLE team_members ADD COLUMN hire_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN assigned_role VARCHAR(50);

INSERT INTO departments (name, budget, location_code, manager_name) VALUES ('HR', 100000.00, 'LON', 'Alice Smith');
INSERT INTO users (username, email, department_id, last_login) VALUES ('hr_admin', 'hr@corp.com', 3, CURRENT_TIMESTAMP);
INSERT INTO projects (project_name, priority, owner_id, progress_pct) VALUES ('Diversity Audit', 3, 1, 10);
INSERT INTO tasks (project_id, assigned_to, title, complexity_score, category) VALUES (3, 1, 'Review Policies', 3, 'Admin');
INSERT INTO task_comments (task_id, author_id, content, is_flagged) VALUES (3, 1, 'Review in progress', FALSE);
INSERT INTO team_members (user_id, role, rank_level, hire_date) VALUES (1, 'Lead', 5, '2020-01-01');
INSERT INTO team_members (user_id, role, rank_level, hire_date) VALUES (2, 'Manager', 4, '2021-05-15');
INSERT INTO project_assignments (project_id, user_id, hours_allocated, assigned_role) VALUES (3, 1, 10, 'Reviewer');

UPDATE tasks SET category = 'Infrastructure' WHERE task_id = 1;
UPDATE tasks SET category = 'Content' WHERE task_id = 2;
UPDATE projects SET progress_pct = 50 WHERE project_id = 1;
UPDATE projects SET progress_pct = 75 WHERE project_id = 2;
UPDATE users SET is_active = TRUE WHERE username = 'admin_user';
UPDATE departments SET budget = 600000.00 WHERE name = 'Engineering';

DELETE FROM task_comments WHERE content = 'Pending approval';
DELETE FROM project_assignments WHERE hours_allocated = 0;
DELETE FROM users WHERE username = 'non_existent_user';

ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE team_members ALTER COLUMN status SET DEFAULT 'active';
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE projects ALTER COLUMN is_internal SET DEFAULT TRUE