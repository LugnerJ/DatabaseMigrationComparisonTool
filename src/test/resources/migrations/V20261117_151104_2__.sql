DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    owner_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON users TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_members TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@sys.com', 'System Administrator');
INSERT INTO users (username, email, full_name) VALUES ('alice', 'alice@company.com', 'Alice Smith');
INSERT INTO users (username, email, full_name) VALUES ('bob', 'bob@company.com', 'Bob Jones');

INSERT INTO projects (project_name, owner_id, budget, start_date, status, priority) VALUES ('Cloud Migration', 1, 50000.00, '2023-10-01', 'in-progress', 5);
INSERT INTO projects (project_name, owner_id, budget, start_date, status, priority) VALUES ('Data Warehouse', 1, 75000.00, '2023-11-01', 'planned', 3);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Analyst');

INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Architecture Design', 'Design the cloud infrastructure layout', 2, '2023-10-15', 40);
INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Database Schema', 'Define relational tables', 3, '2023-10-20', 20);

ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER DEFAULT 1;

UPDATE users SET department = 'IT', office_location = 'Building A' WHERE username = 'admin';
UPDATE users SET department = 'Engineering', office_location = 'Building B' WHERE username = 'alice';
UPDATE users SET department = 'Analytics', office_location = 'Building C' WHERE username = 'bob';

UPDATE projects SET client_name = 'Alpha Corp', is_confidential = TRUE WHERE project_name = 'Cloud Migration';
UPDATE projects SET client_name = 'Beta Inc', is_confidential = FALSE WHERE project_name = 'Data Warehouse';

UPDATE project_tasks SET difficulty_level = 3 WHERE task_name = 'Architecture Design';
UPDATE project_tasks SET difficulty_level = 2 WHERE task_name = 'Database Schema';

CREATE INDEX idx_project_owner ON projects(owner_id);
CREATE INDEX idx_task_assignee ON project_tasks(assigned_to);
CREATE INDEX idx_project_member_user ON project_members(user_id);
CREATE INDEX idx_project_name_lookup ON projects(project_name);
CREATE INDEX idx_user_email_lookup ON users(email);

ALTER TABLE users ALTER COLUMN full_name SET DEFAULT 'Unknown User';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;

INSERT INTO project_tasks (project_id, task_name, description, assigned_to, due_date, estimated_hours, difficulty_level) 
VALUES (2, 'Initial Research', 'Perform stakeholder interviews', 2, '2023-11-10', 15, 1);

UPDATE projects SET budget = budget + 5000 WHERE status = 'in-progress';

DELETE FROM project_tasks WHERE estimated_hours < 5;

ALTER TABLE users RENAME COLUMN office_location TO site_code;

ALTER TABLE projects ADD COLUMN total_spent NUMERIC(15, 2) DEFAULT 0.00;

UPDATE projects SET total_spent = 12000.50 WHERE project_id = 1;

INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Consultant');

ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT TRUE;

UPDATE project_tasks SET review_needed = FALSE WHERE is_completed = TRUE;

INSERT INTO users (username, email, full_name, department, site_code) VALUES ('charlie', 'charlie@company.com', 'Charlie Brown', 'Support', 'Building A');

UPDATE projects SET status = 'completed' WHERE project_id = 1 AND total_spent >= 10000;

ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);

UPDATE project_tasks SET tags = 'high-priority,critical' WHERE difficulty_level > 2;

ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

ALTER TABLE users ADD COLUMN salary_grade INTEGER DEFAULT 1;

UPDATE users SET salary_grade = 5 WHERE username = 'admin';

ALTER TABLE project_members ADD COLUMN active_participation BOOLEAN DEFAULT TRUE;

COMMIT;