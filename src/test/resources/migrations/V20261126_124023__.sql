DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL UNIQUE,
    headquarters_location TEXT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);
CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(id),
    role_title TEXT NOT NULL,
    hire_date DATE,
    salary_grade INTEGER
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    estimated_end_date DATE,
    priority_level INTEGER DEFAULT 1,
    project_lead_id INTEGER REFERENCES users(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(id),
    title TEXT NOT NULL,
    assigned_to INTEGER REFERENCES users(id),
    status TEXT DEFAULT 'pending',
    due_date TIMESTAMP,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES tasks(id),
    author_id INTEGER NOT NULL REFERENCES users(id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER NOT NULL REFERENCES projects(id),
    user_id INTEGER NOT NULL REFERENCES users(id),
    assignment_date DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, user_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON team_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN internal_rank INTEGER;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN kpi_target_percentage INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN security_classification TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN;
ALTER TABLE tasks ADD COLUMN peer_review_id INTEGER REFERENCES users(id);
INSERT INTO departments (name, headquarters_location, budget) VALUES ('Engineering', 'Berlin', 500000.00);
INSERT INTO departments (name, headquarters_location, budget) VALUES ('Marketing', 'New York', 250000.00);
INSERT INTO users (username, email, full_name, department_id) VALUES ('admin_user', 'admin@company.com', 'System Admin', 1);
INSERT INTO users (username, email, full_name, department_id) VALUES ('dev_one', 'dev1@company.com', 'Developer One', 1);
INSERT INTO projects (title, description, start_date, priority_level) VALUES ('Alpha migration', 'Core db migration project', '2023-01-01', 5);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Schema design', 2, 40);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Review the design document first');
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 2);
UPDATE tasks SET status = 'in-progress' WHERE id = 1;
UPDATE projects SET kpi_target_percentage = 95 WHERE id = 1;
UPDATE users SET internal_rank = 1 WHERE id = 1;
UPDATE users SET internal_rank = 2 WHERE id = 2;
INSERT INTO team_members (user_id, role_title, hire_date, salary_grade) VALUES (1, 'Lead Architect', '2020-05-10', 10);
INSERT INTO team_members (user_id, role_title, hire_date, salary_grade) VALUES (2, 'Junior Dev', '2022-08-15', 3);
UPDATE departments SET budget = 550000.00 WHERE name = 'Engineering';
UPDATE tasks SET complexity_score = 8 WHERE id = 1;
UPDATE tasks SET verification_required = TRUE WHERE id = 1;
UPDATE projects SET security_classification = 'High' WHERE id = 1;
UPDATE users SET bio = 'Senior developer with 10 years exp' WHERE id = 1;
UPDATE users SET bio = 'Fresh grad focused on SQL' WHERE id = 2;
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Documentation', 2, 10);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Work started on documentation');
UPDATE tasks SET complexity_score = 2 WHERE id = 2;
UPDATE tasks SET verification_required = FALSE WHERE id = 2;
UPDATE users SET preferences = 'dark_mode' WHERE id = 1;
UPDATE users SET preferences = 'light_mode' WHERE id = 2;
INSERT INTO projects (title, description, start_date, priority_level) VALUES ('Beta Release', 'Prepare production build', '2023-06-01', 3);
UPDATE projects SET documentation_url = 'https://docs.company.com/beta' WHERE id = 2;
INSERT INTO team_members (user_id, role_title, hire_date, salary_grade) VALUES (1, 'Manager', '2019-01-01', 12);
UPDATE departments SET headquarters_location = 'San Francisco' WHERE name = 'Marketing';
UPDATE projects SET kpi_target_percentage = 80 WHERE id = 2;
UPDATE tasks SET status = 'completed' WHERE id = 2;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 2;
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 1, 'Great job on the doc');
UPDATE projects SET security_classification = 'Medium' WHERE id = 2;
UPDATE tasks SET peer_review_id = 1 WHERE id = 1;
UPDATE tasks SET peer_review_id = 1 WHERE id = 2;
UPDATE users SET internal_rank = 3 WHERE id = 1;
UPDATE users SET internal_rank = 1 WHERE id = 2;
INSERT INTO team_members (user_id, role_title, hire_date, salary_grade) VALUES (2, 'Senior Developer', '2023-12-01', 5);
UPDATE projects SET documentation_url = 'https://docs.company.com/alpha' WHERE id = 1;
UPDATE departments SET budget = 275000.00 WHERE name = 'Marketing';
UPDATE tasks SET complexity_score = 5 WHERE id = 1;
UPDATE tasks SET verification_required = TRUE WHERE id = 1;
UPDATE users SET bio = 'Global Architect' WHERE id = 1;
UPDATE users SET bio = 'Fullstack Developer' WHERE id = 2;
UPDATE users SET preferences = 'system_default' WHERE id = 1;
UPDATE users SET preferences = 'dark_mode' WHERE id = 2;
UPDATE projects SET kpi_target_percentage = 99 WHERE id = 1;
UPDATE projects SET kpi_target_percentage = 85 WHERE id = 2;
UPDATE tasks SET status = 'in-progress' WHERE id = 1;
UPDATE tasks SET status = 'completed' WHERE id = 2;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 2;
UPDATE projects SET security_classification = 'Critical' WHERE id = 1;
UPDATE projects SET security_classification = 'Low' WHERE id = 2;
UPDATE tasks SET peer_review_id = 1 WHERE id = 1;
UPDATE tasks SET peer_review_id = 1 WHERE id = 2;
UPDATE users SET internal_rank = 10 WHERE id = 1;
UPDATE users SET internal_rank = 5 WHERE id = 2;
UPDATE departments SET headquarters_location = 'Berlin' WHERE name = 'Engineering';
UPDATE departments SET headquarters_location = 'London' WHERE name = 'Marketing';
UPDATE projects SET documentation_url = 'https://internal.company.com/alpha' WHERE id = 1;
UPDATE projects SET documentation_url = 'https://internal.company.com/beta' WHERE id = 2;
UPDATE tasks SET complexity_score = 9 WHERE id = 1;
UPDATE tasks SET complexity_score = 3 WHERE id = 2;
UPDATE tasks SET verification_required = TRUE WHERE id = 1;
UPDATE tasks SET verification_required = TRUE WHERE id = 2;
UPDATE users SET bio = 'Chief Architect' WHERE id = 1;
UPDATE users SET bio = 'Lead Frontend' WHERE id = 2;
UPDATE users SET preferences = 'high_contrast' WHERE id = 1;
UPDATE users SET preferences = 'dark_mode' WHERE id = 2;
UPDATE projects SET kpi_target_percentage = 100 WHERE id = 1;
UPDATE projects SET kpi_target_percentage = 90 WHERE id = 2;
UPDATE tasks SET status = 'in-progress' WHERE id = 1;
UPDATE tasks SET status = 'completed' WHERE id = 2;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 2;
UPDATE projects SET security_classification = 'TopSecret' WHERE id = 1;
UPDATE projects SET security_classification = 'Public' WHERE id = 2;
UPDATE tasks SET peer_review_id = 1 WHERE id = 1;
UPDATE tasks SET peer_review_id = 1 WHERE id = 2;
UPDATE users SET internal_rank = 12 WHERE id = 1;
UPDATE users SET internal_rank = 7 WHERE id = 2;
UPDATE departments SET budget = 600000.00 WHERE name = 'Engineering';
UPDATE departments SET budget = 300000.00 WHERE name = 'Marketing';
UPDATE projects SET documentation_url = 'https://wiki.company.com/alpha' WHERE id = 1;
UPDATE projects SET documentation_url = 'https://wiki.company.com/beta' WHERE id = 2;
UPDATE tasks SET complexity_score = 10 WHERE id = 1;
UPDATE tasks SET complexity_score = 1 WHERE id = 2;
UPDATE tasks SET verification_required = TRUE WHERE id = 1;
UPDATE tasks SET verification_required = TRUE WHERE id = 2;
UPDATE users SET bio = 'Chief Technology Officer' WHERE id = 1;
UPDATE users SET bio = 'Senior UI Engineer' WHERE id = 2;
UPDATE users SET preferences = 'dark_mode' WHERE id = 1;
UPDATE users SET preferences = 'dark_mode' WHERE id = 2;
UPDATE projects SET kpi_target_percentage = 100 WHERE id = 1;
UPDATE projects SET kpi_target_percentage = 100 WHERE id = 2;
UPDATE tasks SET status = 'completed' WHERE id = 1;
UPDATE tasks SET status = 'completed' WHERE id = 2;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 2;
UPDATE projects SET security_classification = 'TopSecret' WHERE id = 1;
UPDATE projects SET security_classification = 'Public' WHERE id = 2;
UPDATE tasks SET peer_review_id = 1 WHERE id = 1;
UPDATE tasks SET peer_review_id = 1 WHERE id = 2;
UPDATE users SET internal_rank = 20 WHERE id = 1;
UPDATE users SET internal_rank = 10 WHERE id = 2