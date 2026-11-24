DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_system;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_reporter;
CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_reporter WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_system (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users_system(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_system(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    details TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users_system(user_id),
    deadline TIMESTAMP
);
INSERT INTO users_system (username, email, role) VALUES ('admin_user', 'admin@example.com', 'admin');
INSERT INTO users_system (username, email, role) VALUES ('dev_user', 'dev@example.com', 'developer');
INSERT INTO projects (name, description, budget, status) VALUES ('Alpha Project', 'Core system migration', 50000.00, 'in-progress');
INSERT INTO projects (name, description, budget, status) VALUES ('Beta Project', 'Research initiative', 25000.00, 'planning');
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Initial Database Schema', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Security Review', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Data Analysis', 3);
GRANT SELECT, INSERT, UPDATE, DELETE ON users_system TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT ON users_system TO app_reporter;
GRANT SELECT ON projects TO app_reporter;
GRANT SELECT ON project_members TO app_reporter;
GRANT SELECT ON project_tasks TO app_reporter;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE users_system ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users_system ADD COLUMN preferences TEXT;
ALTER TABLE users_system ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_system ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users_system ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_members ADD COLUMN vacation_days INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN department_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN performance_rating INTEGER;
INSERT INTO users_system (username, email, role) VALUES ('analyst_user', 'analyst@example.com', 'analyst');
INSERT INTO projects (name, description, budget, status) VALUES ('Gamma Project', 'Marketing campaign', 10000.00, 'completed');
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Campaign Launch', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Reporting', 2);
UPDATE projects SET status = 'completed' WHERE project_id = 1;
UPDATE projects SET budget = 30000.00 WHERE project_id = 2;
UPDATE users_system SET is_active = FALSE WHERE username = 'dev_user';
DELETE FROM project_tasks WHERE title = 'Reporting';
INSERT INTO project_tasks (project_id, title, priority) VALUES (3, 'Final Report', 3);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE projects ADD COLUMN fiscal_year INTEGER;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_manager VARCHAR(100);
ALTER TABLE projects ADD COLUMN technical_lead VARCHAR(100);
ALTER TABLE users_system ADD COLUMN certification_status VARCHAR(50);
ALTER TABLE users_system ADD COLUMN clearance_level INTEGER;
ALTER TABLE users_system ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE users_system ADD COLUMN hire_date DATE;
ALTER TABLE users_system ADD COLUMN termination_date DATE;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN risk_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN feedback TEXT;
ALTER TABLE project_members ADD COLUMN access_rights VARCHAR(100);
ALTER TABLE project_members ADD COLUMN security_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN primary_skill VARCHAR(50);
ALTER TABLE project_members ADD COLUMN secondary_skill VARCHAR(50);
ALTER TABLE project_members ADD COLUMN years_of_experience INTEGER;
INSERT INTO users_system (username, email, role) VALUES ('guest_user', 'guest@example.com', 'viewer');
INSERT INTO projects (name, description, budget, status) VALUES ('Delta Project', 'Internal Audit', 5000.00, 'planning');
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Initial Scan', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (4, 'Cleanup', 2);
UPDATE projects SET status = 'active' WHERE name = 'Delta Project';
UPDATE project_tasks SET priority = 5 WHERE title = 'Cleanup';
DELETE FROM project_tasks WHERE project_id = 1 AND priority = 2;
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Drafting Documentation', 4);
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE projects ADD COLUMN objective VARCHAR(255);
ALTER TABLE projects ADD COLUMN success_criteria TEXT;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE users_system ADD COLUMN home_address TEXT;
ALTER TABLE users_system ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_system ADD COLUMN job_title VARCHAR(100);
ALTER TABLE users_system ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE users_system ADD COLUMN work_shift VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN block_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN effort_units VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN sprint_name VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_members ADD COLUMN office_extension VARCHAR(10);
ALTER TABLE project_members ADD COLUMN building_id VARCHAR(10);
ALTER TABLE project_members ADD COLUMN floor_level INTEGER;
ALTER TABLE project_members ADD COLUMN entry_badge_id VARCHAR(20);
ALTER TABLE project_members ADD COLUMN parking_permit VARCHAR(20)