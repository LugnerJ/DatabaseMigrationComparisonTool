DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    phone_number VARCHAR(20),
    department VARCHAR(100),
    job_title VARCHAR(100),
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    created_by_user_id INTEGER REFERENCES users(user_id),
    priority INTEGER,
    category VARCHAR(100)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to_user_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    task_description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(5, 2),
    actual_hours NUMERIC(5, 2),
    severity_level VARCHAR(20),
    completion_percentage INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE,
    attachment_path VARCHAR(500),
    edit_count INTEGER DEFAULT 0
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
INSERT INTO users (username, email, department, job_title) VALUES ('admin', 'admin@org.com', 'IT', 'Administrator');
INSERT INTO users (username, email, department, job_title) VALUES ('dev_lead', 'lead@org.com', 'Engineering', 'Tech Lead');
INSERT INTO projects (project_name, budget, status, created_by_user_id) VALUES ('Alpha Migration', 50000.00, 'In Progress', 1);
INSERT INTO tasks (project_id, assigned_to_user_id, title, severity_level) VALUES (1, 2, 'Setup DB', 'High');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Initial schema created.');
INSERT INTO project_assignments (project_id, user_id, role_name, is_lead) VALUES (1, 2, 'Lead Developer', TRUE);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN home_address VARCHAR(255);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN sprint_name VARCHAR(100);
ALTER TABLE tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN platform_source VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN efficiency_rating NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN departure_date TIMESTAMP;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN bonus_percentage NUMERIC(5, 2);