DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS report_viewer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    department VARCHAR(50),
    role_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    action_type VARCHAR(50),
    performed_by INTEGER REFERENCES users(user_id),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager_user;
GRANT SELECT, INSERT ON project_logs TO project_manager_user;
GRANT SELECT ON users TO report_viewer_user;
GRANT SELECT ON projects TO report_viewer_user;
GRANT SELECT ON project_tasks TO report_viewer_user;
GRANT SELECT ON project_members TO report_viewer_user;
GRANT SELECT ON project_logs TO report_viewer_user;
INSERT INTO users (username, email, department, role_level) VALUES ('admin', 'admin@company.com', 'IT', 10);
INSERT INTO users (username, email, department, role_level) VALUES ('pm_user', 'pm@company.com', 'Management', 5);
INSERT INTO projects (project_name, budget, start_date, status, owner_id) VALUES ('Core Migration', 50000.00, '2023-01-01', 'Active', 1);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Setup Database', 1, 10);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Schema Design', 1, 20);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (1, 'Data Migration', 2, 40);
INSERT INTO project_members (project_id, user_id) VALUES (1, 1);
INSERT INTO project_members (project_id, user_id) VALUES (1, 2);
INSERT INTO project_logs (project_id, action_type, performed_by, details) VALUES (1, 'CREATE', 1, 'Project Core Migration initialized');
INSERT INTO project_logs (project_id, action_type, performed_by, details) VALUES (1, 'UPDATE', 2, 'Added task for Schema Design');
INSERT INTO project_logs (project_id, action_type, performed_by, details) VALUES (1, 'UPDATE', 2, 'Added task for Data Migration');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER DEFAULT 0;
ALTER TABLE project_logs ADD COLUMN severity_level INTEGER DEFAULT 1;
INSERT INTO users (username, email, department, role_level) VALUES ('analyst1', 'analyst1@company.com', 'Analytics', 2);
INSERT INTO users (username, email, department, role_level) VALUES ('analyst2', 'analyst2@company.com', 'Analytics', 2);
INSERT INTO projects (project_name, budget, start_date, status, owner_id) VALUES ('Data Warehouse', 120000.00, '2023-06-01', 'Planning', 1);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'Define Metrics', 1, 15);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'ETL Design', 1, 30);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (2, 'Dashboarding', 2, 25);
INSERT INTO project_members (project_id, user_id) VALUES (2, 3);
INSERT INTO project_members (project_id, user_id) VALUES (2, 4);
INSERT INTO project_logs (project_id, action_type, performed_by, details) VALUES (2, 'CREATE', 1, 'Project Data Warehouse created');
INSERT INTO project_logs (project_id, action_type, performed_by, details) VALUES (2, 'UPDATE', 3, 'Assigned task for Metrics');
INSERT INTO project_logs (project_id, action_type, performed_by, details) VALUES (2, 'UPDATE', 4, 'Assigned task for ETL');
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_members ADD COLUMN role_description VARCHAR(100);
ALTER TABLE project_logs ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
INSERT INTO users (username, email, department, role_level) VALUES ('dev1', 'dev1@company.com', 'Engineering', 3);
INSERT INTO users (username, email, department, role_level) VALUES ('dev2', 'dev2@company.com', 'Engineering', 3);
INSERT INTO projects (project_name, budget, start_date, status, owner_id) VALUES ('API Gateway', 80000.00, '2023-09-01', 'In Progress', 1);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (3, 'Auth Implementation', 1, 20);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (3, 'Rate Limiting', 1, 15);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (3, 'Logging Service', 2, 10);
INSERT INTO project_members (project_id, user_id) VALUES (3, 5);
INSERT INTO project_members (project_id, user_id) VALUES (3, 6);
INSERT INTO project_logs (project_id, action_type, performed_by, details) VALUES (3, 'CREATE', 1, 'Project API Gateway created');
INSERT INTO project_logs (project_id, action_type, performed_by, details) VALUES (3, 'UPDATE', 5, 'Starting Auth tasks');
INSERT INTO project_logs (project_id, action_type, performed_by, details) VALUES (3, 'UPDATE', 6, 'Setting up Rate Limiting');
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_rank INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_members ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE project_logs ADD COLUMN error_code VARCHAR(10);
INSERT INTO users (username, email, department, role_level) VALUES ('qa1', 'qa1@company.com', 'QA', 3);
INSERT INTO users (username, email, department, role_level) VALUES ('qa2', 'qa2@company.com', 'QA', 3);
INSERT INTO projects (project_name, budget, start_date, status, owner_id) VALUES ('Performance Suite', 45000.00, '2023-11-01', 'Design', 1);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (4, 'Load Test Plan', 1, 10);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (4, 'Script Creation', 1, 20);
INSERT INTO project_tasks (project_id, task_description, priority, estimated_hours) VALUES (4, 'Report Generation', 2, 5);
INSERT INTO project_members (project_id, user_id) VALUES (4, 7);
INSERT INTO project_members (project_id, user_id) VALUES (4, 8);
INSERT INTO project_logs (project_id, action_type, performed_by, details) VALUES (4, 'CREATE', 1, 'Project Performance Suite started');
INSERT INTO project_logs (project_id, action_type, performed_by, details) VALUES (4, 'UPDATE', 7, 'Testing Plan finalized');
INSERT INTO project_logs (project_id, action_type, performed_by, details) VALUES (4, 'UPDATE', 8, 'Scripts approved');
ALTER TABLE projects ADD COLUMN visibility VARCHAR(20) DEFAULT 'private';
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(20) DEFAULT 'pending';
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_logs ADD COLUMN request_id VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN ip_address VARCHAR(45)