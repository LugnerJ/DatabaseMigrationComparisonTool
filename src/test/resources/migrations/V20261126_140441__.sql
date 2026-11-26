DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP TABLE IF EXISTS department_hierarchy;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS app_analyst;

CREATE TABLE department_hierarchy (
    dept_id INTEGER PRIMARY KEY,
    parent_id INTEGER,
    dept_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE application_users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES department_hierarchy(dept_id),
    status VARCHAR(50),
    registration_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE user_profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES application_users(user_id),
    bio TEXT,
    last_login TIMESTAMP,
    preferences TEXT
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES application_users(user_id)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role_assigned VARCHAR(100)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title VARCHAR(255),
    priority INTEGER,
    assigned_to INTEGER REFERENCES application_users(user_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES application_users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    dept_id INTEGER REFERENCES department_hierarchy(dept_id),
    allocated_hours INTEGER
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    event_type VARCHAR(100),
    table_name VARCHAR(100),
    record_id INTEGER,
    executed_by VARCHAR(100),
    log_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_analyst;

INSERT INTO department_hierarchy (dept_id, parent_id, dept_name) VALUES (1, NULL, 'Executive');
INSERT INTO department_hierarchy (dept_id, parent_id, dept_name) VALUES (2, 1, 'Engineering');
INSERT INTO department_hierarchy (dept_id, parent_id, dept_name) VALUES (3, 1, 'Marketing');

INSERT INTO application_users (user_id, username, email, dept_id, status) VALUES (101, 'admin_user', 'admin@corp.com', 1, 'active');
INSERT INTO application_users (user_id, username, email, dept_id, status) VALUES (102, 'eng_lead', 'lead@corp.com', 2, 'active');

INSERT INTO user_profiles (profile_id, user_id, bio) VALUES (1, 101, 'System Administrator with full access.');
INSERT INTO user_profiles (profile_id, user_id, bio) VALUES (2, 102, 'Lead developer for project infrastructure.');

INSERT INTO projects (project_id, project_name, budget, start_date, manager_id) VALUES (501, 'Migration Alpha', 50000.00, '2023-01-01', 101);
INSERT INTO projects (project_id, project_name, budget, start_date, manager_id) VALUES (502, 'Cloud Transition', 75000.00, '2023-06-01', 102);

INSERT INTO project_tasks (task_id, project_id, task_title, priority, assigned_to) VALUES (1001, 501, 'Database Design', 1, 101);
INSERT INTO project_tasks (task_id, project_id, task_title, priority, assigned_to) VALUES (1002, 502, 'Architecture Review', 2, 102);

INSERT INTO audit_logs (log_id, event_type, table_name, record_id, executed_by) VALUES (1, 'CREATE', 'projects', 501, 'admin_user');
INSERT INTO audit_logs (log_id, event_type, table_name, record_id, executed_by) VALUES (2, 'CREATE', 'projects', 502, 'eng_lead');

ALTER TABLE department_hierarchy ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE application_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_status VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE audit_logs ADD COLUMN severity_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_complexity INTEGER;
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE user_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE department_hierarchy ADD COLUMN contact_email VARCHAR(255);