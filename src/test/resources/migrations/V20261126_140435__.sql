DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department VARCHAR(100),
    performance_score INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    role VARCHAR(100),
    assigned_on DATE DEFAULT CURRENT_DATE
);

INSERT INTO users (username, email, department) VALUES ('admin_user', 'admin@corp.com', 'IT');
INSERT INTO users (username, email, department) VALUES ('analyst_one', 'analyst@corp.com', 'Analytics');

INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Migration Alpha', '2023-01-01', 50000.00, 'in-progress');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('System Upgrade', '2023-06-01', 120000.00, 'planned');

INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Setup Schema', 'Define base tables', 5);
INSERT INTO tasks (project_id, title, description, priority) VALUES (1, 'Configure Roles', 'Set up granular permissions', 4);

GRANT SELECT, INSERT, UPDATE ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT, INSERT ON tasks TO analyst_user;
GRANT ALL PRIVILEGES ON TABLE projects TO project_manager;
GRANT ALL PRIVILEGES ON TABLE tasks TO project_manager;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO project_manager;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE tasks ADD COLUMN is_critical BOOLEAN;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;

INSERT INTO users (username, email, department, job_title) VALUES ('dev_alpha', 'dev@corp.com', 'Eng', 'Developer');
INSERT INTO users (username, email, department, job_title) VALUES ('dev_beta', 'beta@corp.com', 'Eng', 'Developer');
INSERT INTO users (username, email, department, job_title) VALUES ('manager_one', 'm1@corp.com', 'Mgmt', 'Lead');
INSERT INTO users (username, email, department, job_title) VALUES ('manager_two', 'm2@corp.com', 'Mgmt', 'Lead');
INSERT INTO users (username, email, department, job_title) VALUES ('hr_user', 'hr@corp.com', 'HR', 'Recruiter');
INSERT INTO users (username, email, department, job_title) VALUES ('ops_user', 'ops@corp.com', 'Ops', 'Engineer');

INSERT INTO project_assignments (user_id, project_id, role) SELECT user_id, 1, 'Contributor' FROM users WHERE username = 'dev_alpha';
INSERT INTO project_assignments (user_id, project_id, role) SELECT user_id, 1, 'Contributor' FROM users WHERE username = 'dev_beta';

UPDATE projects SET completion_percentage = 25 WHERE project_name = 'Migration Alpha';
UPDATE tasks SET is_critical = true WHERE priority > 3;

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    event_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

ALTER TABLE audit_log ADD COLUMN user_affected INTEGER;
ALTER TABLE audit_log ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_log ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE audit_log ADD COLUMN reference_table VARCHAR(50);
ALTER TABLE audit_log ADD COLUMN affected_id INTEGER;

GRANT SELECT ON audit_log TO analyst_user;

INSERT INTO audit_log (event_type, details, severity_level) VALUES ('DB_INIT', 'Migration completed successfully', 'INFO');
INSERT INTO audit_log (event_type, details, severity_level) VALUES ('USER_ADD', 'Initial users populated', 'INFO');

ALTER TABLE projects ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(10);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN resolution_date TIMESTAMP;

ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN two_fa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN security_question VARCHAR(255);

ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE projects ADD COLUMN legal_compliance_req BOOLEAN;
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE projects ADD COLUMN archival_status BOOLEAN;

ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER;
ALTER TABLE task_comments ADD COLUMN report_count INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);

ALTER TABLE project_assignments ADD COLUMN permissions_mask INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN external_id VARCHAR(100);