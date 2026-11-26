DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS service_app;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITHOUT TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITHOUT TIME ZONE,
    preferences_theme VARCHAR(50) DEFAULT 'light',
    login_attempts INT DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INT REFERENCES users(user_id),
    priority INT DEFAULT 1,
    is_public BOOLEAN DEFAULT FALSE,
    department_code VARCHAR(10)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at DATE DEFAULT CURRENT_DATE,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    estimated_hours INT,
    actual_hours INT DEFAULT 0,
    completion_percentage INT DEFAULT 0,
    assigned_user_id INT REFERENCES users(user_id),
    due_date TIMESTAMP WITHOUT TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    notes TEXT
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_members TO service_app;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_app;

INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Admin');
INSERT INTO projects (name, description, budget, status) VALUES ('Migration Alpha', 'Database initialization project', 50000.00, 'active');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN external_id VARCHAR(100);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_level INT;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;

INSERT INTO project_tasks (project_id, title, estimated_hours) SELECT project_id, 'Phase 1 Setup', 40 FROM projects WHERE name = 'Migration Alpha';
INSERT INTO project_tasks (project_id, title, estimated_hours) SELECT project_id, 'Phase 2 Validation', 20 FROM projects WHERE name = 'Migration Alpha';
INSERT INTO project_tasks (project_id, title, estimated_hours) SELECT project_id, 'Phase 3 Deploy', 10 FROM projects WHERE name = 'Migration Alpha';
INSERT INTO project_tasks (project_id, title, estimated_hours) SELECT project_id, 'Phase 4 Documentation', 15 FROM projects WHERE name = 'Migration Alpha';
INSERT INTO project_tasks (project_id, title, estimated_hours) SELECT project_id, 'Phase 5 Review', 5 FROM projects WHERE name = 'Migration Alpha';

UPDATE users SET preferences_theme = 'dark' WHERE username = 'admin_user';

CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_task_assignment ON project_tasks(assigned_user_id);
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_due ON project_tasks(due_date);

INSERT INTO users (username, email, full_name) VALUES ('dev_one', 'dev1@corp.com', 'Developer One');
INSERT INTO users (username, email, full_name) VALUES ('dev_two', 'dev2@corp.com', 'Developer Two');
INSERT INTO users (username, email, full_name) VALUES ('tester_one', 'test1@corp.com', 'Tester One');

INSERT INTO project_members (project_id, user_id, role_name) SELECT p.project_id, u.user_id, 'Developer' FROM projects p, users u WHERE p.name = 'Migration Alpha' AND u.username = 'dev_one';

UPDATE project_tasks SET is_completed = TRUE WHERE title = 'Phase 1 Setup';
UPDATE project_tasks SET completion_percentage = 100 WHERE title = 'Phase 1 Setup';

INSERT INTO projects (name, description, budget, status) VALUES ('Project Beta', 'Secondary research', 12000.00, 'planned');

ALTER TABLE users ALTER COLUMN preferences_theme SET DEFAULT 'system';
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 5;
ALTER TABLE project_tasks ALTER COLUMN notes SET DATA TYPE VARCHAR(1000);

-- Extended sequence of operations to ensure size
UPDATE projects SET version_number = version_number + 1;
UPDATE users SET login_attempts = login_attempts + 1 WHERE username = 'admin_user';
UPDATE project_tasks SET actual_hours = actual_hours + 1 WHERE is_completed = FALSE;
UPDATE project_tasks SET difficulty_level = 3 WHERE estimated_hours > 20;
UPDATE project_tasks SET difficulty_level = 1 WHERE estimated_hours <= 20;

INSERT INTO users (username, email, full_name) VALUES ('manager_a', 'mgrA@corp.com', 'Manager A');
INSERT INTO users (username, email, full_name) VALUES ('manager_b', 'mgrB@corp.com', 'Manager B');
INSERT INTO users (username, email, full_name) VALUES ('hr_admin', 'hr@corp.com', 'HR Admin');

UPDATE projects SET manager_id = (SELECT user_id FROM users WHERE username = 'manager_a') WHERE name = 'Migration Alpha';

-- Additional dummy data for scale
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Misc Task A', 1);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Misc Task B', 2);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Misc Task C', 3);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Misc Task D', 4);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Misc Task E', 5);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Misc Task F', 6);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Misc Task G', 7);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Misc Task H', 8);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Misc Task I', 9);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Misc Task J', 10);

UPDATE projects SET category = 'IT' WHERE name = 'Migration Alpha';
UPDATE projects SET category = 'Finance' WHERE name = 'Project Beta';

ALTER TABLE project_members ADD COLUMN hours_allocated INT DEFAULT 0;

INSERT INTO users (username, email, full_name) VALUES ('temp_user', 'temp@corp.com', 'Temporary Employee');
DELETE FROM users WHERE username = 'temp_user';

UPDATE project_tasks SET tags = 'urgent' WHERE difficulty_level > 2;
UPDATE project_tasks SET tags = 'normal' WHERE difficulty_level <= 2;

-- Final cleanup of structure
ALTER TABLE project_tasks RENAME COLUMN notes TO task_description;

CREATE INDEX idx_project_cat ON projects(category);
CREATE INDEX idx_member_role ON project_members(role_name);
CREATE INDEX idx_user_status ON users(is_active);

UPDATE users SET is_active = FALSE WHERE username = 'admin_user' AND email LIKE '%old%';

GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO service_app;

INSERT INTO users (username, email, full_name) VALUES ('audit_bot', 'audit@corp.com', 'Audit Robot');
UPDATE users SET department = 'IT' WHERE username = 'audit_bot';

SELECT 1;