DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS service_account_dev;
CREATE USER service_account_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_app (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department_code VARCHAR(50),
    login_attempts INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    user_profile_data TEXT,
    bio_text TEXT,
    phone_number VARCHAR(20),
    preferred_language VARCHAR(10)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    manager_id INTEGER,
    priority_level INTEGER DEFAULT 1,
    description TEXT,
    is_public BOOLEAN DEFAULT FALSE,
    external_ref_id VARCHAR(100),
    metadata_info TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users_app(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_description TEXT,
    difficulty_score INTEGER,
    tags VARCHAR(255),
    created_by INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_app(user_id),
    comment_body TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500),
    reaction_count INTEGER DEFAULT 0,
    sentiment_score REAL,
    category_label VARCHAR(100),
    is_private BOOLEAN DEFAULT FALSE,
    flagged_for_review BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    hours_allocated INTEGER,
    is_primary_lead BOOLEAN DEFAULT FALSE,
    notes TEXT,
    access_level INTEGER,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON users_app TO service_account_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_account_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO service_account_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_account_dev;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_account_dev;
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS middle_name VARCHAR(255);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS timezone VARCHAR(100);
ALTER TABLE users_app ADD COLUMN IF NOT EXISTS security_question TEXT;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS recurring_schedule VARCHAR(100);
ALTER TABLE tasks ADD COLUMN IF NOT EXISTS completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS ip_address VARCHAR(45);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS browser_agent VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN IF NOT EXISTS version_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS department_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS billing_rate REAL;
ALTER TABLE project_assignments ADD COLUMN IF NOT EXISTS overtime_approved BOOLEAN DEFAULT FALSE;
INSERT INTO users_app (username, email, department_code) VALUES ('admin_user', 'admin@enterprise.com', 'IT');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Project Alpha', '2023-01-01', 50000.00);
INSERT INTO tasks (task_name, project_id, assigned_to) VALUES ('Setup Infrastructure', 1, 1);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Initial migration setup complete.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO users_app (username, email, department_code) VALUES ('dev_user', 'dev@enterprise.com', 'ENG');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Cloud Integration Beta', '2023-06-01', 75000.00);
INSERT INTO tasks (task_name, project_id, assigned_to) VALUES ('Test API endpoints', 2, 2);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 2, 'Endpoints respond with 200 OK.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Software Engineer');
INSERT INTO users_app (username, email, department_code) VALUES ('qa_user', 'qa@enterprise.com', 'QA');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Security Audit Gamma', '2023-09-01', 25000.00);
INSERT INTO tasks (task_name, project_id, assigned_to) VALUES ('Vulnerability Scan', 3, 3);
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 3, 'Scan finished with no critical findings.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 3, 'QA Analyst');
UPDATE users_app SET login_attempts = 0 WHERE username = 'admin_user';
UPDATE projects SET status = 'IN_PROGRESS' WHERE project_id = 1;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE task_comments SET sentiment_score = 0.95 WHERE comment_id = 1;
UPDATE project_assignments SET overtime_approved = TRUE WHERE assignment_id = 1;