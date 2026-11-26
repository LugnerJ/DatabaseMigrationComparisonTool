DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(50),
    employment_years INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(250) NOT NULL,
    due_date DATE,
    status VARCHAR(20) DEFAULT 'pending',
    complexity_score INTEGER,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    commented_by INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, email, department, employment_years) VALUES ('admin_user', 'admin@corp.com', 'IT', 10);
INSERT INTO users (username, email, department, employment_years) VALUES ('dev_one', 'dev1@corp.com', 'Engineering', 2);

INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('System Migration', '2023-01-01', 50000.00, 1);
INSERT INTO projects (project_name, start_date, budget, manager_id) VALUES ('Database Upgrade', '2023-06-01', 25000.00, 1);

INSERT INTO project_tasks (project_id, task_title, status, complexity_score) VALUES (1, 'Schema Design', 'completed', 5);
INSERT INTO project_tasks (project_id, task_title, status, complexity_score) VALUES (1, 'Data Migration', 'in-progress', 8);
INSERT INTO project_tasks (project_id, task_title, status, complexity_score) VALUES (2, 'Indices Optimization', 'pending', 3);

INSERT INTO task_comments (task_id, comment_body, commented_by) VALUES (1, 'Initial schema looks good.', 1);
INSERT INTO task_comments (task_id, comment_body, commented_by) VALUES (2, 'Migration script needs review.', 2);

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_task_status ON project_tasks(status);

INSERT INTO users (username, email, department, employment_years) VALUES ('user_3', 'u3@test.com', 'HR', 1);
INSERT INTO users (username, email, department, employment_years) VALUES ('user_4', 'u4@test.com', 'Sales', 5);
INSERT INTO users (username, email, department, employment_years) VALUES ('user_5', 'u5@test.com', 'Support', 3);
INSERT INTO users (username, email, department, employment_years) VALUES ('user_6', 'u6@test.com', 'Engineering', 4);

UPDATE projects SET priority_level = 1 WHERE project_name = 'System Migration';
UPDATE projects SET priority_level = 2 WHERE project_name = 'Database Upgrade';

INSERT INTO project_assignments (user_id, project_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (user_id, project_id, role_description) VALUES (2, 2, 'Junior Analyst');

DELETE FROM task_comments WHERE comment_id = 999999;
DELETE FROM project_tasks WHERE complexity_score < 0;

ALTER TABLE users ALTER COLUMN username SET NOT NULL;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN status SET DEFAULT 'pending';
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;

-- End of migration script for PostgreSQL 16 structure setup --