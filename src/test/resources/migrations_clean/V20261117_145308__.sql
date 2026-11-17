DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS project_viewer;

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    first_name TEXT,
    last_name TEXT,
    department TEXT,
    salary_grade INTEGER,
    bio TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    owner_id INTEGER REFERENCES users_profiles(user_id)
);

CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority INTEGER,
    status TEXT,
    estimated_hours INTEGER,
    completed_at TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;

GRANT SELECT ON users_profiles TO project_viewer;
GRANT SELECT ON projects TO project_viewer;
GRANT SELECT ON project_members TO project_viewer;
GRANT SELECT ON project_tasks TO project_viewer;

INSERT INTO users_profiles (username, email, first_name, last_name, department) VALUES ('admin_user', 'admin@company.com', 'System', 'Admin', 'IT');
INSERT INTO projects (project_name, start_date, budget, owner_id) VALUES ('Alpha Deployment', '2023-01-01', 50000.00, 1);
INSERT INTO project_tasks (project_id, task_description, priority, status, estimated_hours) VALUES (1, 'Database Schema Migration', 1, 'In Progress', 20);
INSERT INTO project_tasks (project_id, task_description, priority, status, estimated_hours) VALUES (1, 'User Auth Implementation', 2, 'Pending', 40);
INSERT INTO project_tasks (project_id, task_description, priority, status, estimated_hours) VALUES (1, 'Frontend Integration', 3, 'Pending', 60);

ALTER TABLE users_profiles ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN project_status TEXT;
ALTER TABLE project_tasks ADD COLUMN assignee_id INTEGER;

INSERT INTO users_profiles (username, email, first_name, last_name, department) VALUES ('dev_lead', 'lead@company.com', 'Lead', 'Developer', 'Engineering');
INSERT INTO project_members (project_id, user_id, role_name) VALUES (1, 2, 'Tech Lead');

UPDATE project_tasks SET assignee_id = 2 WHERE task_description = 'Database Schema Migration';
UPDATE projects SET project_status = 'Active' WHERE project_name = 'Alpha Deployment';

ALTER TABLE users_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;

INSERT INTO project_tasks (project_id, task_description, priority, status, estimated_hours) VALUES (1, 'Performance Tuning', 1, 'Pending', 15);
INSERT INTO project_tasks (project_id, task_description, priority, status, estimated_hours) VALUES (1, 'API Documentation', 4, 'Pending', 10);
INSERT INTO project_tasks (project_id, task_description, priority, status, estimated_hours) VALUES (1, 'Log Monitoring', 2, 'Pending', 5);

UPDATE project_tasks SET deadline = '2023-12-31' WHERE status = 'Pending';

ALTER TABLE projects ADD COLUMN priority_level TEXT;
UPDATE projects SET priority_level = 'High' WHERE project_name = 'Alpha Deployment';

ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
UPDATE project_members SET hours_allocated = 100 WHERE role_name = 'Tech Lead';

INSERT INTO users_profiles (username, email, first_name, last_name, department) VALUES ('qa_tester', 'qa@company.com', 'QA', 'Tester', 'Quality Assurance');
INSERT INTO project_members (project_id, user_id, role_name, hours_allocated) VALUES (1, 3, 'QA Engineer', 50);

ALTER TABLE project_tasks ADD COLUMN quality_gate BOOLEAN DEFAULT FALSE;
UPDATE project_tasks SET quality_gate = TRUE WHERE task_description = 'Database Schema Migration';

INSERT INTO project_tasks (project_id, task_description, priority, status, estimated_hours) VALUES (1, 'Load Testing', 1, 'Pending', 25);
INSERT INTO project_tasks (project_id, task_description, priority, status, estimated_hours) VALUES (1, 'Regression Suite', 2, 'Pending', 30);
INSERT INTO project_tasks (project_id, task_description, priority, status, estimated_hours) VALUES (1, 'Integration Tests', 2, 'Pending', 20);

ALTER TABLE users_profiles ADD COLUMN office_location TEXT;
UPDATE users_profiles SET office_location = 'New York' WHERE department = 'Engineering';

INSERT INTO project_tasks (project_id, task_description, priority, status, estimated_hours) VALUES (1, 'Network Security Review', 1, 'Pending', 12);
INSERT INTO project_tasks (project_id, task_description, priority, status, estimated_hours) VALUES (1, 'Compliance Check', 1, 'Pending', 8);

ALTER TABLE projects ADD COLUMN compliance_standard TEXT;
UPDATE projects SET compliance_standard = 'ISO27001' WHERE project_name = 'Alpha Deployment';

INSERT INTO project_tasks (project_id, task_description, priority, status, estimated_hours) VALUES (1, 'Auditing Preparation', 3, 'Pending', 15);
INSERT INTO project_tasks (project_id, task_description, priority, status, estimated_hours) VALUES (1, 'Final Report', 2, 'Pending', 5);

UPDATE projects SET budget = budget + 5000 WHERE project_name = 'Alpha Deployment';
ALTER TABLE projects ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

INSERT INTO users_profiles (username, email, first_name, last_name, department) VALUES ('project_sec', 'sec@company.com', 'Project', 'Secretary', 'Admin');
INSERT INTO project_members (project_id, user_id, role_name, hours_allocated) VALUES (1, 4, 'Coordinator', 20);

ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE projects ADD COLUMN description TEXT;

UPDATE projects SET description = 'Main alpha migration project.' WHERE project_name = 'Alpha Deployment';
INSERT INTO project_tasks (project_id, task_description, priority, status, estimated_hours) VALUES (1, 'Final Signoff', 1, 'Pending', 2);