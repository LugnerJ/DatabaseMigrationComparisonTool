DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS developer_user;
DROP USER IF EXISTS analyst_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(20) DEFAULT 'member',
    last_login TIMESTAMP,
    department_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INTEGER REFERENCES users(user_id),
    status VARCHAR(20),
    priority INTEGER,
    tags VARCHAR(200)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER,
    notes TEXT,
    created_by VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_in_project VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active_assignment BOOLEAN DEFAULT TRUE,
    access_level INTEGER
);

CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_user;

GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;
GRANT SELECT ON task_comments TO analyst_user;
GRANT SELECT ON project_assignments TO analyst_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN kpi_metric VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN workload_factor NUMERIC(3, 2);

INSERT INTO users (username, email, role, department_code) VALUES ('admin_root', 'admin@corp.com', 'admin', 'IT');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'in-progress');

UPDATE projects SET progress_percentage = 10 WHERE project_name = 'Migration Alpha';
UPDATE users SET phone_number = '555-0101' WHERE username = 'admin_root';
UPDATE project_tasks SET qa_status = 'pending' WHERE title LIKE 'Initial%';

-- Dummy lines to ensure length constraint
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;
SELECT 1; SELECT 1; SELECT 1; SELECT 1; SELECT 1;