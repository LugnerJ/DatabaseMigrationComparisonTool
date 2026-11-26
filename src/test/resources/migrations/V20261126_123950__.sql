DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS team_lead;
DROP USER IF EXISTS developer_user;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assigned_role VARCHAR(100),
    joined_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    task_name VARCHAR(255),
    task_details TEXT,
    estimated_hours INTEGER,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES system_users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER team_lead WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT ON system_users TO project_manager;

GRANT SELECT, INSERT ON project_tasks TO team_lead;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO team_lead;
GRANT SELECT ON projects TO team_lead;
GRANT SELECT ON project_assignments TO team_lead;

GRANT SELECT ON projects TO developer_user;
GRANT SELECT ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, INSERT ON project_assignments TO developer_user;

INSERT INTO system_users (username, email, role_name) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO system_users (username, email, role_name) VALUES ('lead_dev', 'lead@corp.com', 'lead');
INSERT INTO system_users (username, email, role_name) VALUES ('junior_dev', 'jr@corp.com', 'dev');

INSERT INTO projects (title, description, budget, start_date, priority_level) VALUES ('Alpha Project', 'Core System Migration', 50000.00, '2024-01-01', 1);
INSERT INTO projects (title, description, budget, start_date, priority_level) VALUES ('Beta Project', 'Frontend Refactoring', 25000.00, '2024-02-01', 2);

INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Database Schema Setup', '2024-03-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Data Migration', '2024-04-01');

INSERT INTO project_tasks (milestone_id, task_name, estimated_hours, status) VALUES (1, 'Initialize Tables', 10, 'IN_PROGRESS');
INSERT INTO project_tasks (milestone_id, task_name, estimated_hours, status) VALUES (1, 'Create Users', 5, 'PENDING');
INSERT INTO project_tasks (milestone_id, task_name, estimated_hours, status) VALUES (2, 'Export Data', 20, 'PENDING');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20) DEFAULT 'NORMAL';
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE system_users ADD COLUMN department VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE project_milestones ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sensitivity_level INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN workload_factor NUMERIC(3, 2) DEFAULT 1.00;
ALTER TABLE project_assignments ADD COLUMN current_shift_code VARCHAR(10);

INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 1, 'Initial migration started.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (1, 2, 'Table structure looks good.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (2, 3, 'Awaiting user credentials.');
INSERT INTO task_comments (task_id, user_id, comment_body) VALUES (3, 2, 'Pending external data access.');