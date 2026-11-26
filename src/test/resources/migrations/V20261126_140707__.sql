DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    role VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    department VARCHAR(100),
    employee_number INTEGER UNIQUE,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    country VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES users(user_id),
    priority INTEGER,
    tags VARCHAR(500),
    location_code VARCHAR(10),
    created_by INTEGER REFERENCES users(user_id),
    updated_at TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    completion_percentage INTEGER,
    task_type VARCHAR(50),
    severity VARCHAR(20),
    notes TEXT,
    is_milestone BOOLEAN DEFAULT FALSE,
    dependencies VARCHAR(500)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_in_project VARCHAR(100),
    allocation_percentage INTEGER,
    start_date DATE,
    end_date DATE,
    is_lead BOOLEAN,
    comments TEXT
);
GRANT SELECT, INSERT, UPDATE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON users TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(100);
ALTER TABLE tasks ADD COLUMN version_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN cost_center VARCHAR(50);
INSERT INTO users (username, email, role, department) VALUES ('admin_user', 'admin@company.com', 'admin', 'IT');
INSERT INTO projects (project_name, status, priority) VALUES ('Migration Project', 'Planning', 1);
INSERT INTO tasks (title, project_id, severity) VALUES ('Refactor DB Schema', 1, 'High');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 1, 'Lead Architect');
INSERT INTO users (username, email, role, department) VALUES ('dev_one', 'dev1@company.com', 'developer', 'Engineering');
INSERT INTO users (username, email, role, department) VALUES ('dev_two', 'dev2@company.com', 'developer', 'Engineering');
INSERT INTO projects (project_name, status, priority) VALUES ('API Development', 'Active', 2);
INSERT INTO tasks (title, project_id, severity) VALUES ('REST Endpoint Auth', 2, 'Medium');
INSERT INTO tasks (title, project_id, severity) VALUES ('Database Connector', 2, 'Critical');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (2, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (2, 3, 'Fullstack Developer');
INSERT INTO users (username, email, role, department) VALUES ('manager_one', 'mgr1@company.com', 'manager', 'Operations');
INSERT INTO projects (project_name, status, priority) VALUES ('Infrastructure Upgrade', 'Pending', 3);
INSERT INTO tasks (title, project_id, severity) VALUES ('Network Config', 3, 'Medium');
INSERT INTO tasks (title, project_id, severity) VALUES ('Server Patching', 3, 'High');
INSERT INTO tasks (title, project_id, severity) VALUES ('Security Audit', 3, 'Critical');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (3, 4, 'Project Manager');
UPDATE users SET is_active = TRUE WHERE username LIKE 'dev%';
UPDATE projects SET budget = 50000.00 WHERE status = 'Active';
UPDATE tasks SET completion_percentage = 10 WHERE severity = 'Critical';
UPDATE project_assignments SET allocation_percentage = 100 WHERE is_lead = TRUE;
DELETE FROM tasks WHERE severity = 'Low';
ALTER TABLE users ADD COLUMN temp_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE users DROP COLUMN temp_flag;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects DROP COLUMN archived;
ALTER TABLE tasks ADD COLUMN internal_id UUID DEFAULT gen_random_uuid();
ALTER TABLE tasks DROP COLUMN internal_id;
ALTER TABLE project_assignments ADD COLUMN active_status VARCHAR(10) DEFAULT 'ACTIVE';
ALTER TABLE project_assignments DROP COLUMN active_status;
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users DROP COLUMN login_attempts;