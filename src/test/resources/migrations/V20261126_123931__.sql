DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    biography TEXT,
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    can_edit BOOLEAN DEFAULT FALSE,
    UNIQUE(project_id, user_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50) DEFAULT 'TODO',
    estimated_hours INTEGER,
    actual_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_members TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;

ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;

INSERT INTO users (username, email, first_name, last_name, department) VALUES ('admin', 'admin@corp.com', 'System', 'Admin', 'IT');
INSERT INTO projects (title, description, budget) VALUES ('Migration Alpha', 'System database migration', 50000.00);

INSERT INTO project_tasks (project_id, task_name, task_description, status) VALUES (1, 'Initial Schema Setup', 'Create core tables', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_name, task_description, status) VALUES (1, 'User Auth Implementation', 'Integrate security', 'TODO');
INSERT INTO project_tasks (project_id, task_name, task_description, status) VALUES (1, 'Reporting Setup', 'Configure read replicas', 'TODO');
INSERT INTO project_tasks (project_id, task_name, task_description, status) VALUES (1, 'Backup Strategy', 'Implement WAL archiving', 'TODO');
INSERT INTO project_tasks (project_id, task_name, task_description, status) VALUES (1, 'Audit Logs', 'Enable table triggers', 'TODO');

UPDATE project_tasks SET actual_hours = 5 WHERE task_name = 'Initial Schema Setup';
UPDATE users SET login_count = 1 WHERE username = 'admin';
UPDATE projects SET is_public = TRUE WHERE title = 'Migration Alpha';

ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE project_members ADD COLUMN security_clearance INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;

INSERT INTO users (username, email, first_name) VALUES ('dev1', 'dev1@corp.com', 'Dev');
INSERT INTO users (username, email, first_name) VALUES ('dev2', 'dev2@corp.com', 'Dev');
INSERT INTO users (username, email, first_name) VALUES ('pm1', 'pm1@corp.com', 'Manager');
INSERT INTO users (username, email, first_name) VALUES ('qa1', 'qa1@corp.com', 'Tester');

INSERT INTO project_members (project_id, user_id, role_name) SELECT 1, user_id, 'Developer' FROM users WHERE username IN ('dev1', 'dev2');
INSERT INTO project_members (project_id, user_id, role_name) SELECT 1, user_id, 'Project Manager' FROM users WHERE username = 'pm1';

ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE projects ADD COLUMN project_lead_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN approved_by INTEGER;

UPDATE project_tasks SET complexity_score = 10 WHERE task_name = 'Initial Schema Setup';
UPDATE project_tasks SET complexity_score = 8 WHERE task_name = 'User Auth Implementation';
UPDATE project_tasks SET complexity_score = 5 WHERE task_name = 'Reporting Setup';
UPDATE project_tasks SET complexity_score = 7 WHERE task_name = 'Backup Strategy';
UPDATE project_tasks SET complexity_score = 9 WHERE task_name = 'Audit Logs';

INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Documentation', 'TODO');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'User Training', 'TODO');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Infrastructure Provisioning', 'TODO');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Final UAT', 'TODO');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Go Live', 'TODO');

ALTER TABLE projects ADD COLUMN version_code VARCHAR(50);
ALTER TABLE users ADD COLUMN last_updated_by INTEGER;
ALTER TABLE project_members ADD COLUMN is_active_member BOOLEAN DEFAULT TRUE;

UPDATE projects SET version_code = 'v1.0.0' WHERE project_id = 1;
UPDATE users SET last_updated_by = 1 WHERE user_id = 1;

COMMIT;