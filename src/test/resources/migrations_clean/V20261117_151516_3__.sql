DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    department_code VARCHAR(10)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    access_level VARCHAR(50)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_assignments TO developer_user;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_assignments ADD COLUMN workload_percent INTEGER;
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@example.com', 'admin');
INSERT INTO projects (project_name, status, budget) VALUES ('Alpha Project', 'in-progress', 50000.00);
INSERT INTO tasks (title, description, project_id) VALUES ('Initial Setup', 'Setting up the database environment', 1);
INSERT INTO task_assignments (task_id, user_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (1, 1, 'Owner');
CREATE INDEX idx_user_username ON users(username);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due_date ON tasks(due_date);
CREATE INDEX idx_assignment_task ON task_assignments(task_id);
CREATE INDEX idx_member_project ON project_members(project_id);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN reporter_id INTEGER;
ALTER TABLE task_assignments ADD COLUMN internal_notes TEXT;
ALTER TABLE project_members ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, role) VALUES ('dev_one', 'dev1@example.com', 'developer');
INSERT INTO projects (project_name, status, budget) VALUES ('Beta Project', 'planned', 25000.00);
INSERT INTO tasks (title, description, project_id) VALUES ('Code Refactor', 'Improving legacy code', 2);
INSERT INTO task_assignments (task_id, user_id, role_description) VALUES (2, 2, 'Contributor');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (2, 2, 'Member');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_assignments ADD COLUMN estimated_completion_date DATE;
ALTER TABLE project_members ADD COLUMN region VARCHAR(50);
INSERT INTO users (username, email, role) VALUES ('tester_one', 'test1@example.com', 'tester');
INSERT INTO projects (project_name, status, budget) VALUES ('Gamma Project', 'completed', 10000.00);
INSERT INTO tasks (title, description, project_id) VALUES ('Documentation', 'Writing project docs', 3);
INSERT INTO task_assignments (task_id, user_id, role_description) VALUES (3, 3, 'Writer');
INSERT INTO project_members (project_id, user_id, access_level) VALUES (3, 3, 'Observer');
ALTER TABLE users ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN team_lead_id INTEGER;
ALTER TABLE tasks ADD COLUMN tag_list VARCHAR(255);
ALTER TABLE task_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE project_members ADD COLUMN contract_type VARCHAR(50);