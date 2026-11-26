DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_attempts INTEGER DEFAULT 0
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(id),
    status VARCHAR(50),
    priority_level INTEGER DEFAULT 1,
    is_archived BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_categories (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    description VARCHAR(500),
    is_internal BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours REAL,
    actual_hours REAL,
    priority VARCHAR(20),
    version_number INTEGER DEFAULT 1,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT ON users TO project_manager;

GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_categories TO data_analyst;

INSERT INTO users (username, email) VALUES ('admin', 'admin@corp.local');
INSERT INTO users (username, email) VALUES ('dev_lead', 'lead@corp.local');
INSERT INTO users (username, email) VALUES ('analyst_01', 'analyst@corp.local');

INSERT INTO project_categories (name, code, description) VALUES ('Software Development', 'SD', 'Projects related to coding');
INSERT INTO project_categories (name, code, description) VALUES ('Infrastructure', 'INF', 'Network and server maintenance');
INSERT INTO project_categories (name, code, description) VALUES ('Research', 'RES', 'R&D initiatives');

INSERT INTO projects (name, description, budget, manager_id, status) VALUES ('Database Migration', 'Migration to PostgreSQL 16', 50000.00, 1, 'In Progress');
INSERT INTO projects (name, description, budget, manager_id, status) VALUES ('Cloud Transition', 'Moving to AWS', 120000.00, 2, 'Planning');

INSERT INTO project_tasks (project_id, title, details, assigned_to, estimated_hours) VALUES (1, 'Schema Design', 'Create core tables', 2, 20.5);
INSERT INTO project_tasks (project_id, title, details, assigned_to, estimated_hours) VALUES (1, 'Data Import', 'Load legacy data', 3, 40.0);
INSERT INTO project_tasks (project_id, title, details, assigned_to, estimated_hours) VALUES (2, 'Networking Setup', 'Configure VPC', 1, 15.0);
INSERT INTO project_tasks (project_id, title, details, assigned_to, estimated_hours) VALUES (2, 'Security Audit', 'Firewall checks', 2, 10.0);

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE projects ADD COLUMN completion_percentage REAL;
ALTER TABLE project_tasks ADD COLUMN labels TEXT[];
ALTER TABLE project_tasks ADD COLUMN blockers_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN last_reviewed_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_categories ADD COLUMN created_by_user INTEGER;

CREATE INDEX idx_projects_manager ON projects(manager_id);
CREATE INDEX idx_tasks_project ON project_tasks(project_id);
CREATE INDEX idx_tasks_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_users_username ON users(username);

INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (2, 3, 'Analyst');

UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE project_tasks SET is_completed = TRUE WHERE project_id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE id = 1;

COMMIT;