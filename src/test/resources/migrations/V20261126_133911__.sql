DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    full_name VARCHAR(100),
    email VARCHAR(255) NOT NULL UNIQUE,
    department VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(20) DEFAULT 'employee',
    phone_number VARCHAR(20),
    address TEXT,
    timezone VARCHAR(50) DEFAULT 'UTC',
    last_login TIMESTAMP,
    login_attempts INTEGER DEFAULT 0,
    preferred_language VARCHAR(5) DEFAULT 'en'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planning',
    priority INTEGER DEFAULT 1,
    client_name VARCHAR(100),
    manager_id INTEGER REFERENCES users(user_id),
    is_internal BOOLEAN DEFAULT FALSE,
    project_code VARCHAR(20) UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(200) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    status VARCHAR(20) DEFAULT 'open',
    effort_hours INTEGER,
    priority INTEGER,
    category VARCHAR(50),
    is_flagged BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    attachment_ref VARCHAR(255)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO users (username, email, full_name) VALUES ('admin', 'admin@org.com', 'System Admin');
INSERT INTO projects (project_name, project_code) VALUES ('Alpha Project', 'ALPHA-001');
INSERT INTO projects (project_name, project_code) VALUES ('Beta Project', 'BETA-002');
INSERT INTO projects (project_name, project_code) VALUES ('Gamma Project', 'GAMMA-003');
INSERT INTO projects (project_name, project_code) VALUES ('Delta Project', 'DELTA-004');
INSERT INTO projects (project_name, project_code) VALUES ('Epsilon Project', 'EPSILON-005');
INSERT INTO projects (project_name, project_code) VALUES ('Zeta Project', 'ZETA-006');
INSERT INTO projects (project_name, project_code) VALUES ('Eta Project', 'ETA-007');
INSERT INTO projects (project_name, project_code) VALUES ('Theta Project', 'THETA-008');
INSERT INTO projects (project_name, project_code) VALUES ('Iota Project', 'IOTA-009');
INSERT INTO projects (project_name, project_code) VALUES ('Kappa Project', 'KAPPA-010');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(255);
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN feedback_required BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency VARCHAR(3) DEFAULT 'USD';
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER DEFAULT 100;

INSERT INTO tasks (task_title, project_id) VALUES ('Initial Setup', 1);
INSERT INTO tasks (task_title, project_id) VALUES ('Database Schema', 1);
INSERT INTO tasks (task_title, project_id) VALUES ('API Implementation', 1);
INSERT INTO tasks (task_title, project_id) VALUES ('UI Design', 2);
INSERT INTO tasks (task_title, project_id) VALUES ('Component Library', 2);
INSERT INTO tasks (task_title, project_id) VALUES ('Unit Testing', 2);
INSERT INTO tasks (task_title, project_id) VALUES ('Security Audit', 3);
INSERT INTO tasks (task_title, project_id) VALUES ('Load Testing', 3);
INSERT INTO tasks (task_title, project_id) VALUES ('Deployment', 3);
INSERT INTO tasks (task_title, project_id) VALUES ('Documentation', 4);
INSERT INTO tasks (task_title, project_id) VALUES ('Onboarding', 4);
INSERT INTO tasks (task_title, project_id) VALUES ('Training', 4);
INSERT INTO tasks (task_title, project_id) VALUES ('QA Session', 5);
INSERT INTO tasks (task_title, project_id) VALUES ('Bug Fixing', 5);
INSERT INTO tasks (task_title, project_id) VALUES ('Release Candidate', 5);
INSERT INTO tasks (task_title, project_id) VALUES ('Production Push', 5);
INSERT INTO tasks (task_title, project_id) VALUES ('Monitoring', 6);
INSERT INTO tasks (task_title, project_id) VALUES ('Backup Verification', 6);
INSERT INTO tasks (task_title, project_id) VALUES ('Performance Tuning', 6);
INSERT INTO tasks (task_title, project_id) VALUES ('Refactoring', 6);
INSERT INTO tasks (task_title, project_id) VALUES ('Code Review', 7);
INSERT INTO tasks (task_title, project_id) VALUES ('Peer Programming', 7);
INSERT INTO tasks (task_title, project_id) VALUES ('Standup Meeting', 7);
INSERT INTO tasks (task_title, project_id) VALUES ('Retrospective', 8);
INSERT INTO tasks (task_title, project_id) VALUES ('Sprint Planning', 8);
INSERT INTO tasks (task_title, project_id) VALUES ('Backlog Grooming', 8);
INSERT INTO tasks (task_title, project_id) VALUES ('Stakeholder Review', 9);
INSERT INTO tasks (task_title, project_id) VALUES ('Requirement Gathering', 9);
INSERT INTO tasks (task_title, project_id) VALUES ('Scope Definition', 9);
INSERT INTO tasks (task_title, project_id) VALUES ('Project Charter', 10);
INSERT INTO tasks (task_title, project_id) VALUES ('Risk Analysis', 10);
INSERT INTO tasks (task_title, project_id) VALUES ('Resource Allocation', 10);