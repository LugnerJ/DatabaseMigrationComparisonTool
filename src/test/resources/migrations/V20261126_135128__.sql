DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS application_viewer;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    account_locked BOOLEAN DEFAULT FALSE,
    password_hash VARCHAR(255) NOT NULL
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department VARCHAR(100),
    office_location VARCHAR(100),
    phone_number VARCHAR(20),
    hire_date DATE,
    employee_level INTEGER DEFAULT 1,
    preferences_theme VARCHAR(20) DEFAULT 'light'
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    created_by INTEGER REFERENCES system_users(user_id),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'todo',
    progress_percentage INTEGER DEFAULT 0,
    tags TEXT[],
    notes TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE system_users TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_metadata TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_manager;

GRANT SELECT ON TABLE system_users TO application_viewer;
GRANT SELECT ON TABLE users_metadata TO application_viewer;
GRANT SELECT ON TABLE projects TO application_viewer;
GRANT SELECT ON TABLE project_tasks TO application_viewer;
GRANT SELECT ON TABLE project_members TO application_viewer;

INSERT INTO system_users (username, email, password_hash) VALUES ('admin_user', 'admin@corp.com', 'hash_123');
INSERT INTO system_users (username, email, password_hash) VALUES ('viewer_user', 'viewer@corp.com', 'hash_456');

INSERT INTO projects (project_name, description, start_date, budget, created_by) 
VALUES ('Project Alpha', 'Main infrastructure migration', '2023-01-01', 50000.00, 1);

INSERT INTO projects (project_name, description, start_date, budget, created_by) 
VALUES ('Project Beta', 'Data warehousing initiative', '2023-06-01', 75000.00, 1);

INSERT INTO project_tasks (project_id, task_name, assigned_to, status, tags) 
VALUES (1, 'Initial Server Setup', 1, 'in-progress', ARRAY['infra', 'setup']);

INSERT INTO project_tasks (project_id, task_name, assigned_to, status, tags) 
VALUES (1, 'Security Review', 2, 'todo', ARRAY['security', 'review']);

INSERT INTO project_tasks (project_id, task_name, assigned_to, status, tags) 
VALUES (2, 'Define Schema', 1, 'todo', ARRAY['db', 'design']);

INSERT INTO project_tasks (project_id, task_name, assigned_to, status, tags) 
VALUES (2, 'Load Historical Data', 2, 'todo', ARRAY['data', 'migration']);

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');

INSERT INTO users_metadata (user_id, first_name, last_name, department) VALUES (1, 'System', 'Admin', 'IT');
INSERT INTO users_metadata (user_id, first_name, last_name, department) VALUES (2, 'Jane', 'Doe', 'Engineering');

ALTER TABLE system_users ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE users_metadata ADD COLUMN office_phone VARCHAR(20);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 40;