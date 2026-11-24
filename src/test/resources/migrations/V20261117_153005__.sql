DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_details;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 0,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_details (
    detail_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    client_name VARCHAR(255),
    notes TEXT,
    internal_code VARCHAR(50),
    is_confidential BOOLEAN DEFAULT FALSE,
    audit_log TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255),
    description TEXT,
    deadline TIMESTAMP,
    status VARCHAR(50),
    severity INTEGER,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_details TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_details TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO developer_user;

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(50) DEFAULT 'staging';
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE projects ADD COLUMN archive_flag BOOLEAN DEFAULT FALSE;

ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferences TEXT;

ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN parent_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN attachment_path VARCHAR(500);

ALTER TABLE project_details ADD COLUMN encryption_key VARCHAR(255);
ALTER TABLE project_details ADD COLUMN compliance_standard VARCHAR(100);
ALTER TABLE project_details ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_details ADD COLUMN reference_url VARCHAR(500);

INSERT INTO users (username, email, department, employee_id) VALUES ('admin_user', 'admin@corp.com', 'IT', 'EMP001');
INSERT INTO projects (title, description, budget, status) VALUES ('Migration Project', 'Database Migration Task', 50000.00, 'in-progress');
INSERT INTO project_tasks (title, status, severity) VALUES ('Refactor DB', 'pending', 5);

INSERT INTO users (username, email) SELECT 'migrator_' || i, 'migrator_' || i || '@test.com' FROM generate_series(1, 10) AS i;
INSERT INTO projects (title, status) SELECT 'Sub-Project ' || i, 'active' FROM generate_series(1, 5) AS i;

UPDATE projects SET status = 'completed' WHERE project_id < 3;
UPDATE project_tasks SET status = 'done' WHERE severity > 3;

ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'new';
ALTER TABLE users ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;

-- Additional structural adjustments
ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN sync_id UUID;
ALTER TABLE projects ADD COLUMN last_synced_at TIMESTAMP;

ALTER TABLE users ADD COLUMN social_security_id VARCHAR(20);
ALTER TABLE users ADD COLUMN nationality VARCHAR(50);
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);

ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN internal_reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);

ALTER TABLE project_details ADD COLUMN risk_level INTEGER;
ALTER TABLE project_details ADD COLUMN quality_score NUMERIC(5, 2);
ALTER TABLE project_details ADD COLUMN stakeholder_list TEXT;
ALTER TABLE project_details ADD COLUMN meeting_frequency VARCHAR(50);

ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN access_card_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_members ADD COLUMN manager_name VARCHAR(100)