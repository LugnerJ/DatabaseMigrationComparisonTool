DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_app_user;
DROP USER IF EXISTS migration_readonly_user;

CREATE USER migration_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER migration_readonly_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    profile_data VARCHAR(1000)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    description VARCHAR(2000),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_categories (
    category_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    name VARCHAR(100) NOT NULL,
    priority INTEGER,
    tags VARCHAR(500)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255) NOT NULL,
    details VARCHAR(4000),
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completion_percentage INTEGER
);

ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(50);
ALTER TABLE users ADD COLUMN office_location VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN dependencies VARCHAR(500);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO migration_readonly_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_app_user;

INSERT INTO users (user_id, username, email, department_id) VALUES (1, 'admin_user', 'admin@corp.com', 10);
INSERT INTO projects (project_id, owner_id, title, budget, status) VALUES (101, 1, 'Migration Alpha', 50000.00, 'in_progress');
INSERT INTO project_categories (category_id, project_id, name, priority) VALUES (1, 101, 'Infrastructure', 1);
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (1, 101, 1, 'Lead');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_name, estimated_hours) VALUES (1001, 101, 1, 'Database Schema Setup', 40);

INSERT INTO users (user_id, username, email, department_id) VALUES (2, 'dev_user', 'dev@corp.com', 12);
INSERT INTO users (user_id, username, email, department_id) VALUES (3, 'pm_user', 'pm@corp.com', 15);
INSERT INTO users (user_id, username, email, department_id) VALUES (4, 'support_user', 'support@corp.com', 20);
INSERT INTO users (user_id, username, email, department_id) VALUES (5, 'sales_user', 'sales@corp.com', 25);
INSERT INTO projects (project_id, owner_id, title, budget, status) VALUES (102, 3, 'Backend Overhaul', 75000.00, 'planning');
INSERT INTO projects (project_id, owner_id, title, budget, status) VALUES (103, 5, 'Client Portal', 120000.00, 'active');
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_name, estimated_hours) VALUES (1002, 102, 2, 'API Refactoring', 80);
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_name, estimated_hours) VALUES (1003, 103, 4, 'UI Implementation', 60);

INSERT INTO project_categories (category_id, project_id, name, priority) VALUES (2, 102, 'Backend', 2);
INSERT INTO project_categories (category_id, project_id, name, priority) VALUES (3, 103, 'Frontend', 1);
INSERT INTO project_categories (category_id, project_id, name, priority) VALUES (4, 101, 'Testing', 3);
INSERT INTO project_categories (category_id, project_id, name, priority) VALUES (5, 103, 'Security', 1);
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (2, 102, 2, 'Developer');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (3, 103, 4, 'Support Lead');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (4, 102, 3, 'Project Manager');
INSERT INTO project_members (member_id, project_id, user_id, role) VALUES (5, 103, 5, 'Sales Lead');

UPDATE projects SET status = 'active' WHERE project_id = 102;
UPDATE project_tasks SET completion_percentage = 20 WHERE task_id = 1001;
UPDATE project_tasks SET completion_percentage = 10 WHERE task_id = 1002;
UPDATE project_tasks SET completion_percentage = 5 WHERE task_id = 1003;

ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE users ADD COLUMN nickname VARCHAR(100);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN timezone VARCHAR(100);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN organization_unit VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN is_milestone BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN effort_complexity INTEGER;

INSERT INTO users (user_id, username, email, department_id, nickname) VALUES (6, 'guest_user', 'guest@corp.com', 99, 'guestie');
INSERT INTO projects (project_id, owner_id, title, budget, status, is_public) VALUES (104, 1, 'Legacy Cleanup', 10000.00, 'pending', TRUE);
INSERT INTO project_tasks (task_id, project_id, assigned_user_id, task_name, effort_complexity) VALUES (1004, 104, 6, 'Data Archival', 5);

UPDATE projects SET status = 'completed' WHERE project_id = 101;
UPDATE projects SET budget = budget * 1.10 WHERE status = 'active';
UPDATE project_tasks SET actual_hours = estimated_hours WHERE completion_percentage = 100;
UPDATE project_tasks SET is_flagged = TRUE WHERE effort_complexity > 8;

ALTER TABLE project_members ADD COLUMN notification_preference BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN vacation_status BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN manager_id INTEGER;
ALTER TABLE project_categories ADD COLUMN color_code VARCHAR(7);
ALTER TABLE project_categories ADD COLUMN display_order INTEGER;

COMMIT;