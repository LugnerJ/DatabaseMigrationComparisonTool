DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS organization_units;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE organization_units (
    unit_id INTEGER PRIMARY KEY,
    unit_name VARCHAR(255) NOT NULL,
    parent_unit_id INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE system_users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES organization_units(unit_id),
    account_status VARCHAR(50),
    last_login TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE,
    profile_data TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES system_users(user_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_description TEXT,
    assignment_date DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES system_users(user_id),
    deadline TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    allocated_hours INTEGER,
    is_billed BOOLEAN DEFAULT FALSE
);

CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE organization_units TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE system_users TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO application_svc;

GRANT SELECT ON TABLE organization_units TO reporting_analyst;
GRANT SELECT ON TABLE system_users TO reporting_analyst;
GRANT SELECT ON TABLE projects TO reporting_analyst;
GRANT SELECT ON TABLE project_members TO reporting_analyst;
GRANT SELECT ON TABLE project_tasks TO reporting_analyst;
GRANT SELECT ON TABLE task_comments TO reporting_analyst;
GRANT SELECT ON TABLE project_assignments TO reporting_analyst;

ALTER TABLE system_users ADD COLUMN bio VARCHAR(1000);
ALTER TABLE system_users ADD COLUMN preferences TEXT;
ALTER TABLE system_users ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE system_users ADD COLUMN office_location VARCHAR(100);

ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN project_tags TEXT;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;

ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE project_tasks ADD COLUMN estimated_days INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);

ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN resource_group VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN override_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE project_assignments ADD COLUMN modified_by VARCHAR(100);

INSERT INTO organization_units (unit_id, unit_name) VALUES (1, 'Engineering');
INSERT INTO organization_units (unit_id, unit_name) VALUES (2, 'Operations');
INSERT INTO organization_units (unit_id, unit_name) VALUES (3, 'Finance');

INSERT INTO system_users (user_id, username, email, department_id) VALUES (1, 'admin_user', 'admin@example.com', 1);
INSERT INTO system_users (user_id, username, email, department_id) VALUES (2, 'dev_lead', 'lead@example.com', 1);

INSERT INTO projects (project_id, project_name, status) VALUES (101, 'Cloud Migration', 'IN_PROGRESS');
INSERT INTO projects (project_id, project_name, status) VALUES (102, 'Data Warehouse', 'PLANNING');

INSERT INTO project_tasks (task_id, project_id, task_title) VALUES (5001, 101, 'Provision Infrastructure');
INSERT INTO project_tasks (task_id, project_id, task_title) VALUES (5002, 101, 'Database Migration');

INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (9001, 5001, 2, 'Starting initial setup');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_text) VALUES (9002, 5001, 1, 'Looks good, proceed');

INSERT INTO project_assignments (assignment_id, project_id, task_id, allocated_hours) VALUES (1, 101, 5001, 40);
INSERT INTO project_assignments (assignment_id, project_id, task_id, allocated_hours) VALUES (2, 101, 5002, 80);

UPDATE projects SET budget = 50000.00 WHERE project_id = 101;
UPDATE projects SET budget = 120000.50 WHERE project_id = 102;

UPDATE system_users SET account_status = 'ACTIVE' WHERE user_id = 1;
UPDATE system_users SET account_status = 'PENDING' WHERE user_id = 2;

UPDATE project_tasks SET priority_level = 1 WHERE task_id = 5001;
UPDATE project_tasks SET priority_level = 2 WHERE task_id = 5002;

DELETE FROM task_comments WHERE comment_id = 9002;
DELETE FROM project_assignments WHERE assignment_id = 1;

VACUUM;