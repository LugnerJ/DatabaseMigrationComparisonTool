DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS project_manager;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(255),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(500),
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    due_date TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO project_manager;

GRANT SELECT, INSERT, UPDATE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO manager_role;
GRANT SELECT ON departments TO manager_role;

GRANT SELECT ON projects TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;

INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Admin');
INSERT INTO users (username, email, full_name) VALUES ('dev_lead', 'lead@corp.com', 'Senior Developer');
INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 5000000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Design', 'Building B', 1200000.00);
INSERT INTO projects (project_name, dept_id, priority) VALUES ('Core Migration', 1, 10);
INSERT INTO projects (project_name, dept_id, priority) VALUES ('UI Refresh', 2, 5);

INSERT INTO project_tasks (project_id, task_name, status, due_date) VALUES (1, 'Schema Design', 'IN_PROGRESS', CURRENT_TIMESTAMP + INTERVAL '7 days');
INSERT INTO project_tasks (project_id, task_name, status, due_date) VALUES (1, 'Data Import', 'PENDING', CURRENT_TIMESTAMP + INTERVAL '14 days');
INSERT INTO project_tasks (project_id, task_name, status, due_date) VALUES (1, 'Testing', 'PENDING', CURRENT_TIMESTAMP + INTERVAL '21 days');
INSERT INTO project_tasks (project_id, task_name, status, due_date) VALUES (2, 'Wireframes', 'COMPLETED', CURRENT_TIMESTAMP - INTERVAL '1 day');

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 2, 'Contributor');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN internal_id INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

INSERT INTO users (username, email, full_name) SELECT 'user_' || i, 'user' || i || '@test.com', 'Generic User ' || i FROM generate_series(1, 10) i;

UPDATE projects SET description = 'Main platform migration' WHERE project_name = 'Core Migration';
UPDATE projects SET description = 'Corporate identity update' WHERE project_name = 'UI Refresh';

UPDATE departments SET manager_id = 1 WHERE dept_name = 'Engineering';

CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_project_dept ON projects(dept_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_task_assigned ON project_tasks(assigned_to);

ALTER TABLE users RENAME COLUMN full_name TO display_name;
ALTER TABLE projects RENAME COLUMN priority TO importance_level;

COMMENT ON TABLE users IS 'Table storing corporate user accounts';
COMMENT ON TABLE projects IS 'Tracking project milestones';
COMMENT ON COLUMN projects.importance_level IS 'Scale 1-10 of business impact';

INSERT INTO project_tasks (project_id, task_name, status, due_date) VALUES (2, 'Approval', 'PENDING', '2025-12-31');

GRANT USAGE ON SCHEMA public TO manager_role;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO manager_role;