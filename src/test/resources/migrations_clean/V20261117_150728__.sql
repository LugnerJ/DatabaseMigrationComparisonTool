DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    full_name VARCHAR(200),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(250) NOT NULL,
    details TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    completed_at TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    is_internal BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON users TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT, INSERT ON tasks TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;
INSERT INTO users (username, email, full_name, access_level) VALUES ('admin_user', 'admin@corp.com', 'System Admin', 10);
INSERT INTO users (username, email, full_name, access_level) VALUES ('dev_one', 'dev1@corp.com', 'Junior Developer', 1);
INSERT INTO projects (project_name, description, budget, start_date, status, owner_id) VALUES ('Alpha', 'Core System Upgrade', 50000.00, '2024-01-01', 'ACTIVE', 1);
INSERT INTO projects (project_name, description, budget, start_date, status, owner_id) VALUES ('Beta', 'Cloud Migration', 75000.00, '2024-02-01', 'PLANNED', 1);
INSERT INTO tasks (project_id, title, details, priority, estimated_hours) VALUES (1, 'Database Refactor', 'Rewrite schema to support normalization', 1, 40);
INSERT INTO tasks (project_id, title, details, priority, estimated_hours) VALUES (1, 'User Auth Module', 'Implement oauth2 flow', 2, 20);
INSERT INTO tasks (project_id, title, details, priority, estimated_hours) VALUES (2, 'API Endpoint Creation', 'Build REST endpoints for assets', 3, 30);
INSERT INTO task_comments (task_id, author_id, comment_text, is_internal) VALUES (1, 1, 'Start on monday', FALSE);
INSERT INTO task_comments (task_id, author_id, comment_text, is_internal) VALUES (1, 2, 'Pending further requirements', TRUE);
INSERT INTO task_comments (task_id, author_id, comment_text, is_internal) VALUES (2, 1, 'Focus on security audit', FALSE);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Frontend Developer');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(500);
ALTER TABLE task_comments ADD COLUMN reaction_code INTEGER;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocked_by INTEGER;
ALTER TABLE projects ADD COLUMN compliance_level VARCHAR(20);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN version_number INTEGER;
ALTER TABLE project_assignments ADD COLUMN efficiency_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(200);
ALTER TABLE projects ADD COLUMN geo_region VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE projects ADD COLUMN risk_factor NUMERIC(5, 2);
ALTER TABLE task_comments ADD COLUMN urgency_level VARCHAR(20);
ALTER TABLE users ADD COLUMN certification_status BOOLEAN;
ALTER TABLE projects ADD COLUMN funding_source VARCHAR(100);
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE task_comments ADD COLUMN read_by_manager BOOLEAN;
ALTER TABLE users ADD COLUMN employee_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN review_needed BOOLEAN;
ALTER TABLE projects ADD COLUMN maintenance_mode BOOLEAN;
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(200);
ALTER TABLE tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN architecture_type VARCHAR(50);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE tasks ADD COLUMN deployment_env VARCHAR(20);
ALTER TABLE projects ADD COLUMN scaling_factor NUMERIC(4, 2);
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN performance_impact VARCHAR(50);
ALTER TABLE projects ADD COLUMN integration_key VARCHAR(100);
ALTER TABLE users ADD COLUMN clearance_level INTEGER;
ALTER TABLE tasks ADD COLUMN dependency_graph TEXT;
ALTER TABLE projects ADD COLUMN billing_cycle VARCHAR(20);
ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE tasks ADD COLUMN cleanup_script_run BOOLEAN;
ALTER TABLE projects ADD COLUMN audit_trail_enabled BOOLEAN;
ALTER TABLE users ADD COLUMN active_project_count INTEGER;
ALTER TABLE tasks ADD COLUMN automated_test_result VARCHAR(20);
ALTER TABLE projects ADD COLUMN custom_theme VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN ticket_reference VARCHAR(50);
ALTER TABLE projects ADD COLUMN encryption_standard VARCHAR(20);
ALTER TABLE users ADD COLUMN tenure_years INTEGER;
ALTER TABLE tasks ADD COLUMN feature_flag VARCHAR(50);
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(50)