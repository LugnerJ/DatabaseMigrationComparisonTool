DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS system_analyst;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INT REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INT DEFAULT 1,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    user_id INT REFERENCES users(user_id),
    content TEXT NOT NULL,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assignment_role VARCHAR(100),
    allocated_hours INT DEFAULT 0
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER system_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON users TO system_analyst;
GRANT SELECT ON projects TO system_analyst;
GRANT SELECT ON tasks TO system_analyst;
GRANT SELECT ON task_comments TO system_analyst;

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@example.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('manager_one', 'manager1@example.com', 'manager');
INSERT INTO projects (project_name, budget, start_date, manager_id) VALUES ('Alpha Infrastructure', 500000.00, '2023-01-01', 2);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Setup DB', 'Initialize PostgreSQL clusters', 1);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Initial migration completed successfully.');

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_due ON tasks(due_date);
CREATE INDEX idx_comment_task ON task_comments(task_id);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN complexity_score INT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);

INSERT INTO users (username, email, role, department) VALUES ('dev_one', 'dev1@example.com', 'developer', 'Engineering');
INSERT INTO users (username, email, role, department) VALUES ('dev_two', 'dev2@example.com', 'developer', 'Engineering');
INSERT INTO users (username, email, role, department) VALUES ('qa_one', 'qa1@example.com', 'qa', 'Quality Assurance');
INSERT INTO users (username, email, role, department) VALUES ('qa_two', 'qa2@example.com', 'qa', 'Quality Assurance');

INSERT INTO projects (project_name, budget, start_date, manager_id, complexity_score) VALUES ('Beta Cloud Migration', 750000.00, '2023-06-01', 2, 8);
INSERT INTO tasks (project_id, title, description, priority, estimated_hours, severity_level) VALUES (2, 'Migrate RDS', 'Move data to cloud', 2, 120, 'High');

INSERT INTO project_assignments (project_id, user_id, assignment_role, allocated_hours) VALUES (1, 3, 'Lead Developer', 40);
INSERT INTO project_assignments (project_id, user_id, assignment_role, allocated_hours) VALUES (1, 4, 'Support Developer', 20);
INSERT INTO project_assignments (project_id, user_id, assignment_role, allocated_hours) VALUES (2, 5, 'Test Lead', 30);
INSERT INTO project_assignments (project_id, user_id, assignment_role, allocated_hours) VALUES (2, 6, 'QA Analyst', 30);

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1;

INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 2, 'Verified logs.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 3, 'Patching in progress.');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 5, 'Initial test cases drafted.');

INSERT INTO users (username, email, role, department) VALUES ('consultant', 'consultant@example.com', 'external', 'Strategy');
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
UPDATE projects SET internal_code = 'PRJ001' WHERE project_id = 1;
UPDATE projects SET internal_code = 'PRJ002' WHERE project_id = 2;

CREATE INDEX idx_project_internal_code ON projects(internal_code);
CREATE INDEX idx_tasks_project ON tasks(project_id);

GRANT SELECT, INSERT ON task_comments TO project_manager;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN linkedin_profile VARCHAR(255);
INSERT INTO users (username, email, role, department) VALUES ('hr_admin', 'hr@example.com', 'admin', 'Human Resources');