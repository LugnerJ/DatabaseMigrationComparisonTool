DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS reporting_service;
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE,
    bio TEXT,
    department VARCHAR(100),
    office_location VARCHAR(100),
    FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    budget NUMERIC(15, 2),
    priority_level INTEGER
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id INTEGER NOT NULL,
    role_type VARCHAR(50),
    joined_date DATE,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    task_name VARCHAR(255),
    assigned_to INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (assigned_to) REFERENCES system_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL,
    author_id INTEGER NOT NULL,
    comment_body TEXT,
    created_at TIMESTAMP,
    FOREIGN KEY (task_id) REFERENCES project_tasks(task_id),
    FOREIGN KEY (author_id) REFERENCES system_users(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    member_id INTEGER NOT NULL,
    task_id INTEGER NOT NULL,
    hours_allocated INTEGER,
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (member_id) REFERENCES project_members(member_id),
    FOREIGN KEY (task_id) REFERENCES project_tasks(task_id)
);
GRANT SELECT, INSERT, UPDATE ON system_users TO application_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_manager;
GRANT SELECT ON system_users TO reporting_service;
GRANT SELECT ON user_profiles TO reporting_service;
GRANT SELECT ON projects TO reporting_service;
GRANT SELECT ON project_members TO reporting_service;
GRANT SELECT ON project_tasks TO reporting_service;
GRANT SELECT ON task_comments TO reporting_service;
GRANT SELECT ON project_assignments TO reporting_service;
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN phase_id INTEGER;
INSERT INTO system_users (username, email) VALUES ('admin_root', 'root@corp.internal');
INSERT INTO projects (name, start_date, budget) VALUES ('Migration_Alpha', '2023-01-01', 50000.00);
INSERT INTO projects (name, start_date, budget) VALUES ('Infrastructure_Beta', '2023-06-15', 75000.50);
INSERT INTO projects (name, start_date, budget) VALUES ('Data_Warehouse_Gamma', '2023-09-20', 120000.00);
INSERT INTO projects (name, start_date, budget) VALUES ('Frontend_Refactor_Delta', '2023-11-01', 30000.00);
INSERT INTO projects (name, start_date, budget) VALUES ('Security_Audit_Epsilon', '2024-01-10', 45000.00);
INSERT INTO projects (name, start_date, budget) VALUES ('Cloud_Migration_Zeta', '2024-02-01', 200000.00);
INSERT INTO projects (name, start_date, budget) VALUES ('Mobile_App_Eta', '2024-03-15', 85000.00);
INSERT INTO projects (name, start_date, budget) VALUES ('API_Integration_Theta', '2024-04-01', 40000.00);
INSERT INTO projects (name, start_date, budget) VALUES ('Legacy_Support_Iota', '2024-05-01', 60000.00);
INSERT INTO projects (name, start_date, budget) VALUES ('Internal_Tooling_Kappa', '2024-06-01', 25000.00);
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Initial Setup', 'Complete');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (1, 'Code Review', 'Pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (2, 'Networking Config', 'In Progress');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (2, 'Firewall Setup', 'Pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (3, 'Schema Design', 'Complete');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (3, 'ETL Setup', 'In Progress');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (4, 'Layout Design', 'Pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (4, 'Component Library', 'Pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (5, 'Pen Testing', 'Pending');
INSERT INTO project_tasks (project_id, task_name, status) VALUES (5, 'Report Generation', 'Pending');