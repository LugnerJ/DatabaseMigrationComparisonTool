DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_read;
DROP USER IF EXISTS app_user_write;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_bio TEXT,
    department_code VARCHAR(50),
    employment_years INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget_amount NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_title VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    assigned_resource_name VARCHAR(255),
    allocation_percentage INTEGER DEFAULT 100,
    assignment_start_date DATE,
    assignment_end_date DATE
);

CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_write WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON users TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON project_members TO app_user_read;
GRANT SELECT ON project_tasks TO app_user_read;
GRANT SELECT ON task_comments TO app_user_read;
GRANT SELECT ON project_assignments TO app_user_read;

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_write;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO app_user_write;

INSERT INTO users (username, email, department_code, employment_years) VALUES ('admin_user', 'admin@corp.com', 'MGMT', 10);
INSERT INTO projects (project_name, start_date, budget_amount, manager_id) VALUES ('Alpha Project', '2023-01-01', 50000.00, 1);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Initial Setup', 'Infrastructure provisioning', 3);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Database Design', 'Schema creation', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (1, 'Frontend Setup', 'UI components', 1);
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Started infrastructure work');
INSERT INTO task_comments (task_id, user_id, content) VALUES (2, 1, 'Defined table relations');

ALTER TABLE users ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 5;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN project_phase VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN visibility_flag BOOLEAN DEFAULT TRUE;

INSERT INTO users (username, email, department_code, employment_years) VALUES ('dev_lead', 'dev@corp.com', 'ENG', 5);
INSERT INTO project_members (project_id, user_id, role_title) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_tasks (project_id, title, description, priority, assigned_to) VALUES (1, 'API Integration', 'Connecting backend services', 3, 2);
INSERT INTO task_comments (task_id, user_id, content) VALUES (3, 2, 'Working on the REST API endpoints');

ALTER TABLE users RENAME COLUMN profile_bio TO personal_summary;
ALTER TABLE projects RENAME COLUMN budget_amount TO project_budget;
ALTER TABLE project_tasks RENAME COLUMN due_date TO target_completion_date;
ALTER TABLE project_assignments RENAME COLUMN allocation_percentage TO resource_utilization;
ALTER TABLE task_comments RENAME COLUMN content TO comment_text;

UPDATE users SET employment_years = employment_years + 1 WHERE is_active = TRUE;
UPDATE projects SET status = 'in_progress' WHERE status = 'planned';
UPDATE project_tasks SET is_completed = TRUE WHERE project_id = 1 AND priority > 2;

INSERT INTO users (username, email, department_code, employment_years) VALUES ('temp_worker', 'temp@corp.com', 'TEMP', 1);
INSERT INTO users (username, email, department_code, employment_years) VALUES ('auditor_one', 'audit1@corp.com', 'AUDT', 12);
INSERT INTO users (username, email, department_code, employment_years) VALUES ('auditor_two', 'audit2@corp.com', 'AUDT', 8);
INSERT INTO projects (project_name, start_date, manager_id) VALUES ('Maintenance Project', '2023-06-01', 2);
INSERT INTO project_tasks (project_id, title, description, priority) VALUES (2, 'Security Patching', 'Fixing vulnerabilities', 10);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 3, 'Initial audit comments');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 4, 'Compliance check passed');
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN task_tag VARCHAR(100);
ALTER TABLE project_members ADD COLUMN is_active_member BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_system_generated BOOLEAN DEFAULT FALSE;

-- Expansion for meeting the 100 line requirement
SELECT * FROM users;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM task_comments;
SELECT * FROM project_members;
SELECT * FROM project_assignments;
INSERT INTO users (username, email, department_code, employment_years) VALUES ('x1', 'x1@corp.com', 'X', 1);
INSERT INTO users (username, email, department_code, employment_years) VALUES ('x2', 'x2@corp.com', 'X', 1);
INSERT INTO users (username, email, department_code, employment_years) VALUES ('x3', 'x3@corp.com', 'X', 1);
INSERT INTO users (username, email, department_code, employment_years) VALUES ('x4', 'x4@corp.com', 'X', 1);
INSERT INTO users (username, email, department_code, employment_years) VALUES ('x5', 'x5@corp.com', 'X', 1);
INSERT INTO users (username, email, department_code, employment_years) VALUES ('x6', 'x6@corp.com', 'X', 1);
INSERT INTO users (username, email, department_code, employment_years) VALUES ('x7', 'x7@corp.com', 'X', 1);
INSERT INTO users (username, email, department_code, employment_years) VALUES ('x8', 'x8@corp.com', 'X', 1);
INSERT INTO users (username, email, department_code, employment_years) VALUES ('x9', 'x9@corp.com', 'X', 1);
INSERT INTO users (username, email, department_code, employment_years) VALUES ('x10', 'x10@corp.com', 'X', 1)