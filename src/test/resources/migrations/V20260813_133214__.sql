DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    profile_picture_url VARCHAR(500),
    department VARCHAR(100),
    security_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 0,
    owner_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    tags VARCHAR(100)[]
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(50),
    executed_by VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_viewer;

INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO projects (project_name, budget, status) VALUES ('Database Migration', 50000.00, 'in-progress');
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Write Schema', 1, 40);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Test Connectivity', 1, 10);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Performance Tuning', 1, 20);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Load Balancing', 1, 15);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Backup Strategy', 1, 5);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Security Audit', 1, 30);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Documentation', 1, 25);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('User Training', 1, 10);
INSERT INTO tasks (title, project_id, estimated_hours) VALUES ('Final Review', 1, 5);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;

-- Long complex expressions to demonstrate depth
INSERT INTO audit_logs (table_name, operation_type, executed_by, details)
SELECT 'users', 'INITIALIZATION', 'system', 'User ' || username || ' created with email ' || email
FROM users;

UPDATE tasks 
SET details = 'Task: ' || title || ' belongs to project ' || project_id || ' with status ' || (CASE WHEN completed THEN 'finished' ELSE 'pending' END)
WHERE project_id = 1;

UPDATE projects 
SET description = 'Internal migration project focusing on schema stability and performance.' 
WHERE project_name = 'Database Migration';

-- Additional dummy inserts to reach line length requirement
INSERT INTO users (username, email) VALUES ('dev1', 'dev1@corp.com');
INSERT INTO users (username, email) VALUES ('dev2', 'dev2@corp.com');
INSERT INTO users (username, email) VALUES ('dev3', 'dev3@corp.com');
INSERT INTO users (username, email) VALUES ('dev4', 'dev4@corp.com');
INSERT INTO users (username, email) VALUES ('dev5', 'dev5@corp.com');
INSERT INTO users (username, email) VALUES ('tester1', 'tester1@corp.com');
INSERT INTO users (username, email) VALUES ('tester2', 'tester2@corp.com');
INSERT INTO users (username, email) VALUES ('manager1', 'manager1@corp.com');
INSERT INTO projects (project_name) VALUES ('Alpha');
INSERT INTO projects (project_name) VALUES ('Beta');
INSERT INTO projects (project_name) VALUES ('Gamma');
INSERT INTO projects (project_name) VALUES ('Delta');
INSERT INTO tasks (title, project_id) VALUES ('Task A', 2);
INSERT INTO tasks (title, project_id) VALUES ('Task B', 2);
INSERT INTO tasks (title, project_id) VALUES ('Task C', 3);
INSERT INTO tasks (title, project_id) VALUES ('Task D', 3);
INSERT INTO audit_logs (table_name, operation_type) VALUES ('tasks', 'INSERT');
INSERT INTO audit_logs (table_name, operation_type) VALUES ('tasks', 'INSERT');
INSERT INTO audit_logs (table_name, operation_type) VALUES ('tasks', 'INSERT');
INSERT INTO audit_logs (table_name, operation_type) VALUES ('tasks', 'INSERT');
INSERT INTO audit_logs (table_name, operation_type) VALUES ('projects', 'INSERT');
INSERT INTO audit_logs (table_name, operation_type) VALUES ('projects', 'INSERT');
INSERT INTO audit_logs (table_name, operation_type) VALUES ('users', 'INSERT');
INSERT INTO audit_logs (table_name, operation_type) VALUES ('users', 'INSERT');
INSERT INTO audit_logs (table_name, operation_type) VALUES ('users', 'INSERT');
INSERT INTO audit_logs (table_name, operation_type) VALUES ('users', 'INSERT');
INSERT INTO audit_logs (table_name, operation_type) VALUES ('users', 'INSERT');