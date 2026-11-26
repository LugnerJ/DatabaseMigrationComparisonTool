DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    preferences_data TEXT,
    last_login_attempt TIMESTAMP,
    failed_login_count INTEGER DEFAULT 0,
    phone_number VARCHAR(20),
    department_code VARCHAR(10),
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget_limit NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    priority_level INTEGER,
    department_id VARCHAR(10),
    is_public BOOLEAN DEFAULT FALSE,
    external_reference_code VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255) NOT NULL,
    task_details TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    task_priority VARCHAR(20),
    category_id INTEGER,
    reviewer_id INTEGER REFERENCES users(user_id),
    last_modified TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;

INSERT INTO users (username, email, department_code, is_admin) 
VALUES ('admin_user', 'admin@corp.com', 'MGMT', TRUE);

INSERT INTO projects (project_name, budget_limit, status, manager_id)
VALUES ('Alpha Integration', 50000.00, 'PLANNING', 1);

INSERT INTO project_members (project_id, user_id, role_name, is_lead)
VALUES (1, 1, 'Project Manager', TRUE);

INSERT INTO project_tasks (project_id, assigned_user_id, task_title, task_priority)
VALUES (1, 1, 'Initial Setup', 'HIGH');

INSERT INTO users (username, email, department_code) VALUES ('dev_one', 'd1@corp.com', 'DEV');
INSERT INTO users (username, email, department_code) VALUES ('dev_two', 'd2@corp.com', 'DEV');
INSERT INTO users (username, email, department_code) VALUES ('qa_lead', 'q1@corp.com', 'QA');
INSERT INTO users (username, email, department_code) VALUES ('designer', 'ds@corp.com', 'DSN');
INSERT INTO users (username, email, department_code) VALUES ('manager', 'm1@corp.com', 'MGMT');

ALTER TABLE users ADD COLUMN bio_text TEXT;
ALTER TABLE users ADD COLUMN nickname VARCHAR(50);
ALTER TABLE users ADD COLUMN region_code VARCHAR(5);
ALTER TABLE users ADD COLUMN security_clearance INTEGER;
ALTER TABLE users ADD COLUMN internal_id VARCHAR(20);

ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN cost_center_id VARCHAR(20);
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);

ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN work_type VARCHAR(30);
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;

CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_user_id);
CREATE INDEX idx_membership_lookup ON project_members(project_id, user_id);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);
CREATE INDEX idx_user_dept ON users(department_code);
CREATE INDEX idx_task_priority ON project_tasks(task_priority);
CREATE INDEX idx_project_name ON projects(project_name);
CREATE INDEX idx_membership_role ON project_members(role_name);

UPDATE users SET is_active = TRUE WHERE username = 'admin_user';
UPDATE projects SET status = 'ACTIVE' WHERE project_name = 'Alpha Integration';
UPDATE project_tasks SET is_completed = FALSE WHERE task_priority = 'HIGH';

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO service_app;