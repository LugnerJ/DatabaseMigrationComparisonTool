DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS app_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER app_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(50),
    joined_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    worker_id INTEGER REFERENCES users_profiles(user_id),
    hourly_rate NUMERIC(10, 2),
    is_billable BOOLEAN DEFAULT TRUE
);

GRANT SELECT, INSERT, UPDATE ON users_profiles TO app_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_manager;

GRANT SELECT ON users_profiles TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;

INSERT INTO users_profiles (username, email) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO projects (title, description, budget, priority) VALUES ('Alpha Project', 'Core Infrastructure Migration', 50000.00, 3);
INSERT INTO projects (title, description, budget, priority) VALUES ('Beta Project', 'Frontend Refactoring', 25000.00, 2);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Setup DB Cluster', 'PENDING', 40);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (1, 'Configure Networking', 'IN_PROGRESS', 20);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (2, 'Design CSS Grid', 'NOT_STARTED', 15);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initialization phase started');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Waiting for hardware approval');
INSERT INTO project_assignments (project_id, worker_id, hourly_rate) VALUES (1, 1, 150.00);

ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(20);

INSERT INTO users_profiles (username, email, internal_code) VALUES ('dev_one', 'dev1@corp.com', 'D-001');
INSERT INTO users_profiles (username, email, internal_code) VALUES ('dev_two', 'dev2@corp.com', 'D-002');
INSERT INTO projects (title, description, budget, priority, department_id) VALUES ('Gamma Project', 'Research and Development', 10000.00, 1, 501);
INSERT INTO project_tasks (project_id, title, status, estimated_hours, priority_level) VALUES (3, 'Initial Research', 'PENDING', 100, 1);
INSERT INTO task_comments (task_id, user_id, comment_text, is_flagged) VALUES (3, 1, 'Kickoff meeting held.', FALSE);
INSERT INTO project_assignments (project_id, worker_id, hourly_rate, contract_type) VALUES (3, 2, 95.00, 'FULLTIME');

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE users_profiles ADD COLUMN department_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN importance_score INTEGER;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;

INSERT INTO projects (title, description, budget, priority, department_id, is_archived) VALUES ('Delta Project', 'Legacy Maintenance', 5000.00, 1, 999, TRUE);
INSERT INTO project_tasks (project_id, title, status, estimated_hours, priority_level, is_blocked) VALUES (4, 'Cleanup Old Logs', 'DONE', 5, 1, FALSE);
INSERT INTO task_comments (task_id, user_id, comment_text, is_flagged, importance_score) VALUES (4, 1, 'Cleanup complete', FALSE, 2);
INSERT INTO project_assignments (project_id, worker_id, hourly_rate, contract_type) VALUES (4, 3, 120.00, 'CONTRACT');

ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN dependencies_id INTEGER;
ALTER TABLE task_comments ADD COLUMN version_tag VARCHAR(10);
ALTER TABLE project_members ADD COLUMN supervisor_id INTEGER;

INSERT INTO users_profiles (username, email, internal_code, department_name, phone_number) VALUES ('manager_a', 'mgr@corp.com', 'M-001', 'Management', '555-0101');
INSERT INTO projects (title, description, budget, priority, department_id, is_archived, region_code) VALUES ('Epsilon Project', 'Global Expansion', 1000000.00, 5, 100, FALSE, 'EMEA');
INSERT INTO project_tasks (project_id, title, status, estimated_hours, priority_level, is_blocked, dependencies_id) VALUES (5, 'Legal Review', 'PENDING', 200, 5, FALSE, 0);
INSERT INTO task_comments (task_id, user_id, comment_text, is_flagged, importance_score, version_tag) VALUES (5, 4, 'Contracts are under review', FALSE, 10, 'V1.0.0');
INSERT INTO project_members (project_id, user_id, role, hours_allocated, supervisor_id) VALUES (5, 4, 'Lead', 400, 4);

ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN category_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN category_label VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN billing_cycle VARCHAR(20);

INSERT INTO users_profiles (username, email, internal_code, department_name, phone_number, office_location) VALUES ('intern_a', 'intern@corp.com', 'I-001', 'Training', '555-0102', 'London');
INSERT INTO projects (title, description, budget, priority, department_id, is_archived, region_code, manager_email) VALUES ('Zeta Project', 'Automation Initiative', 75000.00, 4, 200, FALSE, 'APAC', 'mgr@corp.com');
INSERT INTO project_tasks (project_id, title, status, estimated_hours, priority_level, is_blocked, dependencies_id, category_code) VALUES (6, 'Scripting', 'IN_PROGRESS', 50, 4, FALSE, 0, 'AUTO-01');
INSERT INTO task_comments (task_id, user_id, comment_text, is_flagged, importance_score, version_tag, category_label) VALUES (6, 5, 'Writing Python hooks', FALSE, 8, 'V0.9.0', 'Development');
INSERT INTO project_assignments (project_id, worker_id, hourly_rate, contract_type, billing_cycle) VALUES (6, 5, 45.00, 'INTERN', 'MONTHLY');