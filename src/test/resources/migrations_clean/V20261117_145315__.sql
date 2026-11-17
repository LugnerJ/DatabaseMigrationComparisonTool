DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS task_editor;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    department_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    owner_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50),
    priority_level INTEGER DEFAULT 1,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    assigned_user_id INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    category_label VARCHAR(100),
    tags TEXT[]
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    edit_count INTEGER DEFAULT 0
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER task_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON users TO task_editor;
GRANT SELECT ON projects TO task_editor;
GRANT SELECT, INSERT, UPDATE ON tasks TO task_editor;
GRANT SELECT, INSERT ON task_comments TO task_editor;

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE users ADD COLUMN internal_rank INTEGER;
ALTER TABLE users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE users ADD COLUMN backup_email VARCHAR(255);
ALTER TABLE users ADD COLUMN verification_token VARCHAR(100);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE users ADD COLUMN contract_type VARCHAR(50);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users ADD COLUMN skill_set TEXT;
ALTER TABLE users ADD COLUMN time_zone VARCHAR(50);
ALTER TABLE users ADD COLUMN account_status VARCHAR(20);

ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(5);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN milestone_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN steering_committee_lead VARCHAR(255);
ALTER TABLE projects ADD COLUMN procurement_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN audit_trail_log BOOLEAN DEFAULT TRUE;

INSERT INTO users (username, email, department_code) VALUES ('admin_user', 'admin@internal.corp', 'ADM');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Project', '2024-01-01', 50000.00);
INSERT INTO tasks (project_id, task_title) VALUES (1, 'Initial Setup');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial migration setup complete.');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');