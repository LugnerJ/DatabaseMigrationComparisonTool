DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    birth_date DATE,
    department VARCHAR(50),
    office_location VARCHAR(100),
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(250) NOT NULL,
    start_date DATE NOT NULL,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES users(user_id),
    role_assigned VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    estimated_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    created_by INTEGER REFERENCES users(user_id)
);

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON user_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO users (user_id, username, email) VALUES (1, 'admin_user', 'admin@company.com');
INSERT INTO users (user_id, username, email) VALUES (2, 'manager_user', 'manager@company.com');
INSERT INTO users (user_id, username, email) VALUES (3, 'analyst_user', 'analyst@company.com');

INSERT INTO user_profiles (profile_id, user_id, first_name, last_name, department) VALUES (1, 1, 'Super', 'Admin', 'IT');
INSERT INTO user_profiles (profile_id, user_id, first_name, last_name, department) VALUES (2, 2, 'Jane', 'Doe', 'Management');
INSERT INTO user_profiles (profile_id, user_id, first_name, last_name, department) VALUES (3, 3, 'John', 'Smith', 'Data');

INSERT INTO projects (project_id, project_name, start_date, budget, manager_id) VALUES (101, 'Data Migration', '2023-01-01', 50000.00, 2);
INSERT INTO projects (project_id, project_name, start_date, budget, manager_id) VALUES (102, 'System Upgrade', '2023-06-01', 75000.00, 2);

INSERT INTO project_members (membership_id, project_id, user_id, role_assigned) VALUES (1, 101, 1, 'Lead');
INSERT INTO project_members (membership_id, project_id, user_id, role_assigned) VALUES (2, 101, 3, 'Analyst');
INSERT INTO project_members (membership_id, project_id, user_id, role_assigned) VALUES (3, 102, 2, 'Lead');

INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours, created_by) VALUES (1001, 101, 'Setup DB', 1, 10, 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours, created_by) VALUES (1002, 101, 'Data Import', 2, 20, 3);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours, created_by) VALUES (1003, 102, 'Refactor Code', 1, 40, 2);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, estimated_hours, created_by) VALUES (1004, 102, 'Testing', 3, 15, 2);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_members ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN access_level VARCHAR(20) DEFAULT 'standard';
ALTER TABLE projects ADD COLUMN completion_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_tasks ADD COLUMN tags TEXT[];
ALTER TABLE users ADD COLUMN failure_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE user_profiles ADD COLUMN salary_grade INTEGER;
ALTER TABLE project_members ADD COLUMN notes TEXT;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE projects ADD COLUMN location VARCHAR(100);
ALTER TABLE user_profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_members ADD COLUMN weekly_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE users ADD COLUMN secret_key VARCHAR(100);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_members ADD COLUMN vacation_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE users ADD COLUMN two_fa_enabled BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN customer_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE users ADD COLUMN last_ip_address VARCHAR(45);
ALTER TABLE projects ADD COLUMN contract_number VARCHAR(100);