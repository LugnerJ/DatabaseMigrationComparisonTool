DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio VARCHAR(500),
    department VARCHAR(50),
    job_title VARCHAR(50),
    phone_number VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description VARCHAR(1000),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority SMALLINT,
    status VARCHAR(20),
    owner_id INTEGER REFERENCES users(user_id),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(200) NOT NULL,
    details VARCHAR(2000),
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    severity VARCHAR(20)
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;
GRANT USAGE, SELECT ON SEQUENCE users_user_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE projects_project_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE project_members_member_id_seq TO application_user;
GRANT USAGE, SELECT ON SEQUENCE project_tasks_task_id_seq TO application_user;

ALTER TABLE users ADD COLUMN IF NOT EXISTS address VARCHAR(255);
ALTER TABLE users ADD COLUMN IF NOT EXISTS city VARCHAR(100);
ALTER TABLE users ADD COLUMN IF NOT EXISTS country VARCHAR(100);
ALTER TABLE users ADD COLUMN IF NOT EXISTS postal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN IF NOT EXISTS timezone VARCHAR(50);

ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_internal BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS category VARCHAR(50);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tags VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS dependencies VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS resolution_notes VARCHAR(2000);
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS verified_by INTEGER;

INSERT INTO users (username, email, department, job_title) VALUES ('admin_user', 'admin@company.com', 'IT', 'Administrator');
INSERT INTO users (username, email, department, job_title) VALUES ('dev_lead', 'lead@company.com', 'Engineering', 'Lead Developer');
INSERT INTO users (username, email, department, job_title) VALUES ('designer', 'design@company.com', 'Creative', 'UI Designer');

INSERT INTO projects (name, description, status, owner_id) VALUES ('Migration Alpha', 'Initial database migration', 'Active', 1);
INSERT INTO projects (name, description, status, owner_id) VALUES ('System Beta', 'Backend service expansion', 'Planning', 2);

INSERT INTO project_tasks (project_id, title, details, severity) VALUES (1, 'Schema Creation', 'Define primary tables', 'High');
INSERT INTO project_tasks (project_id, title, details, severity) VALUES (1, 'User Access', 'Set up application user', 'Medium');

INSERT INTO project_members (project_id, user_id, role, is_lead) VALUES (1, 1, 'Manager', TRUE);
INSERT INTO project_members (project_id, user_id, role, is_lead) VALUES (1, 2, 'Developer', FALSE);

UPDATE users SET active = TRUE WHERE username = 'admin_user';
UPDATE projects SET budget = 50000.00 WHERE name = 'Migration Alpha';
UPDATE project_tasks SET estimated_hours = 40 WHERE title = 'Schema Creation';
UPDATE project_members SET joined_date = CURRENT_DATE WHERE is_lead = TRUE;

INSERT INTO users (username, email) SELECT 'user_import_' || i, 'user' || i || '@example.com' FROM generate_series(1, 5) AS i;

ALTER TABLE projects ADD COLUMN IF NOT EXISTS last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS updated_by INTEGER;

INSERT INTO projects (name, description) VALUES ('Cleanup Project', 'Removing legacy data structures');

UPDATE projects SET status = 'Completed' WHERE name = 'Migration Alpha';
UPDATE project_tasks SET is_completed = TRUE WHERE task_id = 1;

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN name TYPE VARCHAR(200);

-- Finalizing database state
INSERT INTO users (username, email) VALUES ('maintenance', 'maint@company.com');
DELETE FROM project_tasks WHERE title = 'Placeholder';
COMMIT;