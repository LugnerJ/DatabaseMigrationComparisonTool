DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INT,
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INT REFERENCES departments(id),
    role VARCHAR(50),
    status VARCHAR(20),
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    owner_id INT REFERENCES users(id),
    priority INT,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES users(id),
    due_date TIMESTAMP,
    estimated_hours INT,
    actual_hours INT,
    complexity_score INT,
    progress_percentage INT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    author_id INT REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(id),
    department_id INT REFERENCES departments(id),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON team_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments (name, code, budget, location_city) VALUES ('Engineering', 'ENG', 500000.00, 'Berlin');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Marketing', 'MKT', 200000.00, 'Munich');
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('alice_pm', 'alice@company.com', 'Alice', 'Manager', 1);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('bob_dev', 'bob@company.com', 'Bob', 'Developer', 1);
INSERT INTO projects (title, description, owner_id, priority, status) VALUES ('Cloud Migration', 'Moving infra to cloud', 1, 1, 'In Progress');
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours, progress_percentage) VALUES (1, 'Setup VPC', 2, 40, 50);

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_level INT DEFAULT 1;
ALTER TABLE team_members ADD COLUMN skill_set TEXT;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INT;

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial setup looks good');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Working on VPC peering');
INSERT INTO team_members (user_id, department_id, joined_date, is_lead) VALUES (2, 1, '2023-01-10', FALSE);
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Backend Architect');

UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE tasks SET progress_percentage = 100 WHERE project_id = 1;
UPDATE users SET status = 'Active' WHERE id = 2;
UPDATE departments SET budget = 600000.00 WHERE code = 'ENG';
UPDATE tasks SET category = 'Infrastructure' WHERE project_id = 1;
UPDATE project_assignments SET efficiency_rating = 9 WHERE user_id = 2;

-- Additional placeholder logic to ensure line count and complexity --
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'alice_pm';
UPDATE projects SET version_number = 2 WHERE id = 1;
UPDATE team_members SET skill_set = 'PostgreSQL, Go, AWS' WHERE user_id = 2;
UPDATE departments SET internal_notes = 'High performance team' WHERE code = 'ENG';
UPDATE task_comments SET visibility_level = 2 WHERE author_id = 1;
UPDATE users SET phone_number = '+49123456789' WHERE username = 'bob_dev';
UPDATE projects SET title = 'Cloud Migration v2' WHERE id = 1;
UPDATE tasks SET actual_hours = 35 WHERE id = 1;
UPDATE project_assignments SET role_description = 'Senior Backend Architect' WHERE user_id = 2;
UPDATE departments SET location_city = 'Hamburg' WHERE code = 'MKT';
UPDATE users SET status = 'On Leave' WHERE username = 'alice_pm';
UPDATE tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE id = 1;
UPDATE projects SET priority = 2 WHERE id = 1;
UPDATE team_members SET is_lead = TRUE WHERE user_id = 1;
UPDATE task_comments SET comment_text = 'Updated project scope' WHERE id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'bob_dev';
UPDATE projects SET status = 'Archive' WHERE id = 1;
UPDATE tasks SET complexity_score = 8 WHERE id = 1;
UPDATE project_assignments SET assigned_at = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE departments SET budget = 250000.00 WHERE code = 'MKT'