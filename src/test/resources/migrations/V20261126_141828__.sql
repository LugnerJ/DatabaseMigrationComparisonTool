DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_role;
DROP USER IF EXISTS alice_admin;
DROP USER IF EXISTS bob_dev;
DROP USER IF EXISTS charlie_analyst;

CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    internal_code INT DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    priority INT DEFAULT 1,
    description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users_system(user_id),
    role_type VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    deadline TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT DEFAULT 0
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users_system(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users_system(user_id),
    assigned_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE developer_role;
CREATE ROLE analyst_role;

CREATE USER alice_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER charlie_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_system TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO developer_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO developer_role;

GRANT SELECT ON users_system TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON task_comments TO analyst_role;

GRANT developer_role TO bob_dev;
GRANT analyst_role TO charlie_analyst;

ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN project_manager VARCHAR(100);
ALTER TABLE projects ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN updated_by INT;
ALTER TABLE projects ADD COLUMN encryption_key VARCHAR(128);
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN office_location VARCHAR(50);
ALTER TABLE users_system ADD COLUMN preferred_language VARCHAR(10) DEFAULT 'en';
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN actual_hours INT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN audit_trail TEXT;
ALTER TABLE project_tasks ADD COLUMN resource_group VARCHAR(50);

INSERT INTO users_system (username, email, phone_number, office_location) VALUES ('alice', 'alice@corp.com', '12345', 'NYC');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Migration Alpha', CURRENT_DATE, 50000.00, 'active');
INSERT INTO project_tasks (project_id, title, details) VALUES (1, 'Initial Setup', 'Initialize the database schema');

UPDATE projects SET project_manager = 'Alice' WHERE project_name = 'Migration Alpha';
UPDATE users_system SET last_login = CURRENT_TIMESTAMP WHERE username = 'alice';

ALTER TABLE project_tasks ADD COLUMN category_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN owner_id INT;
ALTER TABLE projects ADD COLUMN risk_score INT;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN availability_percent INT;
ALTER TABLE project_members ADD COLUMN shift_pattern VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN reaction_emoji VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN phase_id INT;
ALTER TABLE project_assignments ADD COLUMN priority_weight FLOAT;

INSERT INTO project_members (project_id, user_id, role_type) VALUES (1, 1, 'Manager');

UPDATE project_tasks SET actual_hours = 0 WHERE project_id = 1;
UPDATE projects SET risk_score = 5 WHERE project_id = 1;

COMMIT;