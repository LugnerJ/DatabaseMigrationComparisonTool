DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(255),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    created_by INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_history (
    history_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    changed_by INTEGER REFERENCES users(user_id),
    change_description TEXT,
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_history TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_history TO developer_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Admin');
INSERT INTO projects (name, description, budget, created_by) VALUES ('Project Alpha', 'Main infrastructure migration', 50000.00, 1);
INSERT INTO tasks (project_id, title, priority, status, assigned_to) VALUES (1, 'Setup DB', 1, 'In Progress', 1);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initialization phase started');
INSERT INTO task_history (task_id, changed_by, change_description) VALUES (1, 1, 'Initial creation of task');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead Architect');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN is_hidden BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN tags TEXT[];
ALTER TABLE task_history ADD COLUMN old_value TEXT;
ALTER TABLE task_history ADD COLUMN new_value TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN blocked_by INTEGER;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE users ADD COLUMN timezone VARCHAR(50);
ALTER TABLE projects ADD COLUMN security_clearance_required INTEGER;
ALTER TABLE tasks ADD COLUMN qa_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN verification_date TIMESTAMP;
ALTER TABLE task_history ADD COLUMN operation_type VARCHAR(20);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE projects ADD COLUMN industry VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependencies TEXT;
ALTER TABLE users ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(100);
ALTER TABLE tasks ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN custom_fields TEXT;
ALTER TABLE users ADD COLUMN role_id INTEGER;
ALTER TABLE projects ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN internal_note TEXT;
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(50);
ALTER TABLE users ADD COLUMN password_last_changed TIMESTAMP;
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN milestone_id INTEGER;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN linked_document_id VARCHAR(100);
ALTER TABLE users ADD COLUMN account_status VARCHAR(20);
ALTER TABLE projects ADD COLUMN vendor_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN feedback_score INTEGER;
ALTER TABLE users ADD COLUMN address_line1 TEXT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE tasks ADD COLUMN resolution_code VARCHAR(20);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE projects ADD COLUMN reporting_manager VARCHAR(255);
ALTER TABLE tasks ADD COLUMN effort_actual INTEGER;
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN country VARCHAR(100);
ALTER TABLE tasks ADD COLUMN ice_box BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN country_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN legacy_system_id VARCHAR(50);
ALTER TABLE tasks ADD COLUMN sprint_priority INTEGER;