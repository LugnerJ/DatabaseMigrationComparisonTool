DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_app;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_read;
CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_read WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users_app (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    department_id INTEGER
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users_app(user_id)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER,
    assigned_to INTEGER REFERENCES users_app(user_id),
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_app(user_id),
    role_name VARCHAR(100),
    hours_allocated INTEGER
);
INSERT INTO users_app (user_id, username, email, department_id) VALUES (1, 'admin_user', 'admin@company.com', 10);
INSERT INTO users_app (user_id, username, email, department_id) VALUES (2, 'dev_user', 'dev@company.com', 20);
INSERT INTO projects (project_id, project_name, start_date, budget, manager_id) VALUES (101, 'Alpha Migration', '2023-01-01', 50000.00, 1);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to) VALUES (1, 101, 'Setup DB', 1, 2);
INSERT INTO project_assignments (assignment_id, project_id, user_id, role_name, hours_allocated) VALUES (1, 101, 2, 'Lead Developer', 160);
GRANT SELECT, INSERT, UPDATE ON users_app TO app_user_admin;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user_admin;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user_admin;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user_admin;
GRANT SELECT ON users_app TO app_user_read;
GRANT SELECT ON projects TO app_user_read;
GRANT SELECT ON tasks TO app_user_read;
GRANT SELECT ON project_assignments TO app_user_read;
ALTER TABLE users_app ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN status VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN start_date TIMESTAMP WITH TIME ZONE;
INSERT INTO users_app (user_id, username, email, department_id, bio) VALUES (3, 'tester_user', 'tester@company.com', 30, 'Senior QA Engineer');
INSERT INTO projects (project_id, project_name, start_date, budget, manager_id, status) VALUES (102, 'Beta Refactor', '2023-06-01', 75000.00, 1, 'IN_PROGRESS');
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to, status) VALUES (2, 102, 'Write Unit Tests', 2, 3, 'TODO');
INSERT INTO project_assignments (assignment_id, project_id, user_id, role_name, hours_allocated, start_date) VALUES (2, 102, 3, 'Tester', 80, CURRENT_TIMESTAMP);
ALTER TABLE users_app ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_assignments ADD COLUMN end_date TIMESTAMP WITH TIME ZONE;
UPDATE projects SET description = 'Main alpha migration project' WHERE project_id = 101;
UPDATE projects SET description = 'Refactor legacy code modules' WHERE project_id = 102;
UPDATE tasks SET complexity_score = 5 WHERE task_id = 1;
UPDATE tasks SET complexity_score = 8 WHERE task_id = 2;
INSERT INTO users_app (user_id, username, email, department_id, bio) VALUES (4, 'manager_user', 'manager@company.com', 10, 'Project Manager');
INSERT INTO projects (project_id, project_name, start_date, budget, manager_id, status, description) VALUES (103, 'Cloud Deployment', '2023-12-01', 120000.00, 4, 'PLANNED', 'Move services to cloud');
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to, status, complexity_score) VALUES (3, 103, 'Provision Servers', 1, 2, 'TODO', 10);
INSERT INTO project_assignments (assignment_id, project_id, user_id, role_name, hours_allocated, start_date) VALUES (3, 103, 4, 'Manager', 40, CURRENT_TIMESTAMP);
ALTER TABLE users_app ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN active_status BOOLEAN;
UPDATE projects SET priority_level = 1 WHERE project_id = 101;
UPDATE projects SET priority_level = 2 WHERE project_id = 102;
UPDATE projects SET priority_level = 3 WHERE project_id = 103;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 2;
UPDATE tasks SET estimated_hours = 30 WHERE task_id = 3;
UPDATE project_assignments SET active_status = TRUE;
INSERT INTO users_app (user_id, username, email, department_id, bio, phone_number) VALUES (5, 'dev_support', 'support@company.com', 20, 'Support Lead', '555-0101');
INSERT INTO projects (project_id, project_name, start_date, budget, manager_id, status, description, priority_level) VALUES (104, 'Legacy Cleanup', '2024-01-01', 10000.00, 1, 'BACKLOG', 'Cleanup old data', 4);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to, status, complexity_score, estimated_hours) VALUES (4, 104, 'Archive Logs', 3, 5, 'TODO', 2, 10);
INSERT INTO project_assignments (assignment_id, project_id, user_id, role_name, hours_allocated, start_date, active_status) VALUES (4, 104, 5, 'Developer', 20, CURRENT_TIMESTAMP, TRUE);
ALTER TABLE users_app ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN team_size INTEGER;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN comments TEXT;
UPDATE projects SET team_size = 5 WHERE project_id = 101;
UPDATE projects SET team_size = 3 WHERE project_id = 102;
UPDATE projects SET team_size = 8 WHERE project_id = 103;
UPDATE projects SET team_size = 2 WHERE project_id = 104;
UPDATE tasks SET blocker_id = 1 WHERE task_id = 2;
UPDATE project_assignments SET comments = 'Assigned by management' WHERE assignment_id = 1;
UPDATE project_assignments SET comments = 'Initial assignment' WHERE assignment_id = 2;
UPDATE project_assignments SET comments = 'Overseeing deployment' WHERE assignment_id = 3;
UPDATE project_assignments SET comments = 'Supporting cleanup' WHERE assignment_id = 4;
INSERT INTO users_app (user_id, username, email, department_id, bio, phone_number, office_location) VALUES (6, 'intern_user', 'intern@company.com', 20, 'Software Intern', '555-0202', 'Building A');
INSERT INTO projects (project_id, project_name, start_date, budget, manager_id, status, description, priority_level, team_size) VALUES (105, 'Documentation', '2024-02-01', 5000.00, 1, 'PLANNED', 'Create user manuals', 5, 1);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to, status, complexity_score, estimated_hours, blocker_id) VALUES (5, 105, 'Review existing docs', 4, 6, 'TODO', 1, 15, NULL);
INSERT INTO project_assignments (assignment_id, project_id, user_id, role_name, hours_allocated, start_date, active_status, comments) VALUES (5, 105, 6, 'Intern', 100, CURRENT_TIMESTAMP, TRUE, 'First task');
ALTER TABLE users_app ADD COLUMN salary_band VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN;
ALTER TABLE tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
UPDATE projects SET is_confidential = FALSE;
UPDATE tasks SET is_billable = TRUE;
UPDATE project_assignments SET is_remote = TRUE;
INSERT INTO users_app (user_id, username, email, department_id, bio, phone_number, office_location, salary_band) VALUES (7, 'manager_2', 'mgr2@company.com', 10, 'Team Manager', '555-0303', 'Building B', 'BAND-3');
INSERT INTO projects (project_id, project_name, start_date, budget, manager_id, status, description, priority_level, team_size, is_confidential) VALUES (106, 'Strategic Plan', '2024-03-01', 25000.00, 7, 'PLANNED', 'Quarterly strategy', 1, 4, TRUE);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to, status, complexity_score, estimated_hours, blocker_id, is_billable) VALUES (6, 106, 'Market Research', 1, 7, 'TODO', 5, 50, NULL, FALSE);
INSERT INTO project_assignments (assignment_id, project_id, user_id, role_name, hours_allocated, start_date, active_status, comments, is_remote) VALUES (6, 106, 7, 'Manager', 20, CURRENT_TIMESTAMP, TRUE, 'Strategic oversight', FALSE);
ALTER TABLE users_app ADD COLUMN language_preference VARCHAR(10);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;
UPDATE users_app SET language_preference = 'EN';
UPDATE projects SET category = 'IT';
UPDATE tasks SET category = 'Admin';
UPDATE project_assignments SET skill_level = 3;
INSERT INTO users_app (user_id, username, email, department_id, bio, phone_number, office_location, salary_band, language_preference) VALUES (8, 'guest_user', 'guest@company.com', 40, 'External Consultant', '555-0999', 'Remote', 'CONTRACT', 'EN');
INSERT INTO projects (project_id, project_name, start_date, budget, manager_id, status, description, priority_level, team_size, is_confidential, category) VALUES (107, 'Audit', '2024-04-01', 50000.00, 1, 'PLANNED', 'Yearly Audit', 2, 2, TRUE, 'Financial');
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to, status, complexity_score, estimated_hours, blocker_id, is_billable, category) VALUES (7, 107, 'Financial Review', 2, 8, 'TODO', 6, 60, NULL, TRUE, 'Finance');
INSERT INTO project_assignments (assignment_id, project_id, user_id, role_name, hours_allocated, start_date, active_status, comments, is_remote, skill_level) VALUES (7, 107, 8, 'Consultant', 100, CURRENT_TIMESTAMP, TRUE, 'External audit', TRUE, 5);
ALTER TABLE users_app ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE tasks ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN emergency_contact_access BOOLEAN;
UPDATE users_app SET emergency_contact = 'Not Provided';
UPDATE projects SET internal_code = 'PRJ-001';
UPDATE tasks SET internal_code = 'TSK-001';
UPDATE project_assignments SET emergency_contact_access = FALSE;
INSERT INTO users_app (user_id, username, email, department_id, bio, phone_number, office_location, salary_band, language_preference, emergency_contact) VALUES (9, 'security_user', 'sec@company.com', 50, 'Security Officer', '555-0808', 'Building C', 'BAND-4', 'EN', 'HQ Security');
INSERT INTO projects (project_id, project_name, start_date, budget, manager_id, status, description, priority_level, team_size, is_confidential, category, internal_code) VALUES (108, 'Security Hardening', '2024-05-01', 90000.00, 9, 'ACTIVE', 'System hardening', 1, 3, TRUE, 'Cyber', 'SEC-001');
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to, status, complexity_score, estimated_hours, blocker_id, is_billable, category, internal_code) VALUES (8, 108, 'Firewall Setup', 1, 9, 'IN_PROGRESS', 9, 80, NULL, FALSE, 'Security', 'SEC-001');
INSERT INTO project_assignments (assignment_id, project_id, user_id, role_name, hours_allocated, start_date, active_status, comments, is_remote, skill_level, emergency_contact_access) VALUES (8, 108, 9, 'Security Lead', 40, CURRENT_TIMESTAMP, TRUE, 'Hardening network', FALSE, 5, TRUE);