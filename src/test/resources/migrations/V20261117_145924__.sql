DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS service_admin;
DROP USER IF EXISTS reporter_user;

CREATE USER service_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporter_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    department VARCHAR(100),
    office_location VARCHAR(100),
    employee_grade INTEGER,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    author_id INTEGER NOT NULL REFERENCES system_users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    task_type VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporter_user;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO system_users (username, email) VALUES ('dev_user', 'dev@corp.com');
INSERT INTO system_users (username, email) VALUES ('manager_user', 'manager@corp.com');
INSERT INTO system_users (username, email) VALUES ('tester_user', 'tester@corp.com');
INSERT INTO system_users (username, email) VALUES ('hr_user', 'hr@corp.com');
INSERT INTO system_users (username, email) VALUES ('legal_user', 'legal@corp.com');
INSERT INTO system_users (username, email) VALUES ('finance_user', 'finance@corp.com');
INSERT INTO system_users (username, email) VALUES ('support_user', 'support@corp.com');
INSERT INTO system_users (username, email) VALUES ('ops_user', 'ops@corp.com');
INSERT INTO system_users (username, email) VALUES ('sales_user', 'sales@corp.com');

INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Alpha', '2023-01-01', 50000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Data Sync Beta', '2023-02-01', 75000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Cloud Gateway', '2023-03-01', 120000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Internal Portal', '2023-04-01', 30000.00);
INSERT INTO projects (project_name, start_date, budget) VALUES ('Security Audit', '2023-05-01', 45000.00);

INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initialize Database', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Schema Migration', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'API Integration', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Load Testing', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Cluster Setup', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'UI Refactor', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (5, 'Penetration Test', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (5, 'Report Generation', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Networking Config', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'User Auth Fix', 1);

ALTER TABLE system_users ADD COLUMN bio TEXT;
ALTER TABLE system_users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_lead INTEGER REFERENCES system_users(user_id);
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN hours_allocated NUMERIC(10, 2);
ALTER TABLE project_members ADD COLUMN vacation_days_available INTEGER;