DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    role VARCHAR(50) DEFAULT 'member',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    profile_picture_url VARCHAR(500),
    department_id INTEGER,
    office_location VARCHAR(100),
    phone_number VARCHAR(20),
    preferred_language VARCHAR(10) DEFAULT 'en',
    timezone VARCHAR(50) DEFAULT 'UTC',
    account_locked BOOLEAN DEFAULT FALSE,
    failed_login_attempts INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planning',
    budget NUMERIC(15, 2),
    priority INTEGER DEFAULT 1,
    client_name VARCHAR(200),
    is_public BOOLEAN DEFAULT FALSE,
    project_lead_id INTEGER REFERENCES users(user_id),
    department_code VARCHAR(20),
    tags TEXT[],
    created_by INTEGER REFERENCES users(user_id),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255) NOT NULL,
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours NUMERIC(5, 2),
    status VARCHAR(50) DEFAULT 'todo',
    priority VARCHAR(20),
    complexity_score INTEGER DEFAULT 0,
    is_milestone BOOLEAN DEFAULT FALSE,
    parent_task_id INTEGER REFERENCES tasks(task_id),
    labels TEXT[],
    created_by INTEGER REFERENCES users(user_id),
    updated_by INTEGER REFERENCES users(user_id)
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description VARCHAR(255),
    allocation_percentage INTEGER DEFAULT 100,
    is_primary_contact BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_assignments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager;

GRANT SELECT ON TABLE users TO developer_user;
GRANT SELECT, UPDATE ON TABLE tasks TO developer_user;
GRANT SELECT ON TABLE projects TO developer_user;
GRANT SELECT ON TABLE project_members TO developer_user;

ALTER TABLE users ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN notification_preferences TEXT;
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE tasks ADD COLUMN feedback_notes TEXT;
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE project_members ADD COLUMN project_access_token VARCHAR(255);

INSERT INTO users (username, email, role) VALUES ('admin', 'admin@corp.com', 'admin');
INSERT INTO projects (project_name, status) VALUES ('Migration Alpha', 'active');
INSERT INTO tasks (task_title, status) VALUES ('Initialize Schema', 'in-progress');

COMMENT ON TABLE users IS 'User profiles and authentication details';
COMMENT ON TABLE projects IS 'Active and historical business projects';
COMMENT ON TABLE tasks IS 'Work items associated with projects';
COMMENT ON COLUMN users.email IS 'Primary contact email address';
COMMENT ON COLUMN projects.budget IS 'Total project budget in USD';