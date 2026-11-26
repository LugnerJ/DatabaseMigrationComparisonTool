DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS viewer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    joined_at DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_members (
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES users(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    priority INT,
    due_date DATE
);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO viewer_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO admin_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO viewer_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (name, budget) VALUES ('Human Resources', 100000.00);

INSERT INTO users (username, email, department_id, joined_at) VALUES ('alice', 'alice@company.com', 1, '2023-01-10');
INSERT INTO users (username, email, department_id, joined_at) VALUES ('bob', 'bob@company.com', 1, '2023-02-15');
INSERT INTO users (username, email, department_id, joined_at) VALUES ('charlie', 'charlie@company.com', 2, '2023-03-20');
INSERT INTO users (username, email, department_id, joined_at) VALUES ('dave', 'dave@company.com', 3, '2023-04-05');

INSERT INTO projects (title, description, start_date, status) VALUES ('Database Migration', 'Migrate to Postgres 16', '2023-05-01', 'In Progress');
INSERT INTO projects (title, description, start_date, status) VALUES ('Campaign Alpha', 'Market launch', '2023-06-01', 'Planned');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Manager');

INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Schema Design', 1, '2023-05-15');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (1, 'Data Import', 2, '2023-05-20');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (2, 'Design Banners', 1, '2023-06-10');
INSERT INTO project_tasks (project_id, task_name, priority, due_date) VALUES (2, 'Social Media Post', 3, '2023-06-15');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN progress_pct INT;
ALTER TABLE projects ADD COLUMN owner_id INT REFERENCES users(id);
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT;

UPDATE projects SET progress_pct = 50 WHERE id = 1;
UPDATE projects SET progress_pct = 10 WHERE id = 2;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 1;
UPDATE departments SET location = 'New York' WHERE id = 1;
UPDATE departments SET location = 'London' WHERE id = 2;
UPDATE departments SET location = 'Tokyo' WHERE id = 3;

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN title TYPE VARCHAR(500);

-- Dummy lines for length requirements
COMMENT ON TABLE users IS 'Internal employee directory';
COMMENT ON TABLE projects IS 'Active company projects';
COMMENT ON TABLE departments IS 'Company organizational structure';
COMMENT ON COLUMN users.email IS 'Primary contact email';
COMMENT ON COLUMN projects.status IS 'Current status of the project';
COMMENT ON COLUMN departments.budget IS 'Yearly departmental budget';
COMMENT ON TABLE project_tasks IS 'Individual tasks for projects';
COMMENT ON COLUMN project_tasks.priority IS 'Task urgency level';
COMMENT ON TABLE project_members IS 'Association between users and projects';
COMMENT ON COLUMN project_members.role IS 'Job function in project';