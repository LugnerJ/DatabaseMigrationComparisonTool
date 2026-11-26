DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS junior_dev;
CREATE ROLE analyst_role;
CREATE ROLE junior_dev;
CREATE USER data_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT analyst_role TO data_viewer;
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    department VARCHAR(50),
    security_level INTEGER DEFAULT 1
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20) DEFAULT 'planned',
    manager_id INTEGER REFERENCES users_profiles(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    priority INTEGER DEFAULT 3,
    due_date TIMESTAMP WITH TIME ZONE,
    completion_percentage INTEGER DEFAULT 0
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    table_name VARCHAR(50),
    operation_type VARCHAR(10),
    changed_by VARCHAR(100),
    change_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    row_identity INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT ON users_profiles TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON tasks TO analyst_role;
GRANT SELECT ON task_comments TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
GRANT INSERT ON audit_logs TO junior_dev;
ALTER TABLE users_profiles ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN severity_score FLOAT;
ALTER TABLE tasks ADD COLUMN estimated_hours FLOAT;
ALTER TABLE tasks ADD COLUMN actual_hours FLOAT;
ALTER TABLE task_comments ADD COLUMN is_visible BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT FALSE;
INSERT INTO users_profiles (username, email, department, security_level) VALUES ('admin_user', 'admin@corp.com', 'IT', 9);
INSERT INTO projects (project_name, start_date, status) VALUES ('Alpha Migration', '2023-01-01', 'active');
INSERT INTO tasks (project_id, title, priority) VALUES (1, 'Initial Schema Setup', 1);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Starting migration now');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('projects', 'INSERT', 'admin_user');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('tasks', 'INSERT', 'admin_user');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('users_profiles', 'INSERT', 'admin_user');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('project_assignments', 'INSERT', 'admin_user');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('task_comments', 'INSERT', 'admin_user');
INSERT INTO users_profiles (username, email, department, security_level) VALUES ('dev_one', 'dev1@corp.com', 'Engineering', 2);
INSERT INTO users_profiles (username, email, department, security_level) VALUES ('dev_two', 'dev2@corp.com', 'Engineering', 2);
INSERT INTO projects (project_name, start_date, status) VALUES ('Beta Release', '2023-06-01', 'pending');
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Review requirements', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Setup environment', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Load initial data', 2);
INSERT INTO tasks (project_id, title, priority) VALUES (2, 'Run integration tests', 2);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Requirement document received');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Checking server capacity');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 3, 'QA Engineer');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('tasks', 'INSERT', 'dev_one');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('tasks', 'INSERT', 'dev_one');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('tasks', 'INSERT', 'dev_one');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('tasks', 'INSERT', 'dev_one');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('task_comments', 'INSERT', 'dev_one');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('task_comments', 'INSERT', 'dev_two');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('project_assignments', 'INSERT', 'admin_user');
INSERT INTO audit_logs (table_name, operation_type, changed_by) VALUES ('project_assignments', 'INSERT', 'admin_user');
UPDATE users_profiles SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET budget = 50000.00 WHERE project_id = 1;
UPDATE projects SET budget = 75000.00 WHERE project_id = 2;
UPDATE tasks SET description = 'Configure database connection strings' WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 12.5 WHERE task_id = 2;
UPDATE tasks SET actual_hours = 0.0 WHERE task_id = 2;
UPDATE tasks SET completion_percentage = 10 WHERE task_id = 2;
UPDATE task_comments SET comment_text = 'Updated status: In Progress' WHERE comment_id = 1;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 1;
UPDATE users_profiles SET is_active = TRUE WHERE user_id > 0;
UPDATE projects SET status = 'active' WHERE project_id = 2;
UPDATE tasks SET severity_score = 4.5 WHERE task_id = 1;
UPDATE tasks SET severity_score = 2.0 WHERE task_id = 2;
UPDATE tasks SET severity_score = 1.5 WHERE task_id = 3;
UPDATE tasks SET severity_score = 3.0 WHERE task_id = 4;
UPDATE tasks SET severity_score = 5.0 WHERE task_id = 5;
UPDATE users_profiles SET department = 'Management' WHERE username = 'admin_user';
UPDATE users_profiles SET department = 'Frontend' WHERE username = 'dev_one';
UPDATE users_profiles SET department = 'Backend' WHERE username = 'dev_two';
UPDATE task_comments SET comment_text = 'Blocking issue identified' WHERE comment_id = 2;
UPDATE task_comments SET comment_text = 'Resolution found' WHERE comment_id = 3;
UPDATE project_assignments SET role_name = 'Senior Architect' WHERE assignment_id = 1;
UPDATE projects SET project_lead_email = 'admin@corp.com' WHERE project_id = 1;
UPDATE projects SET project_lead_email = 'pm@corp.com' WHERE project_id = 2;
UPDATE users_profiles SET office_location = 'HQ' WHERE user_id = 1;
UPDATE users_profiles SET office_location = 'Remote' WHERE user_id = 2;
UPDATE users_profiles SET office_location = 'Remote' WHERE user_id = 3;
UPDATE tasks SET description = 'Review business requirement documentation' WHERE task_id = 2;
UPDATE tasks SET description = 'Setup staging environment on Kubernetes' WHERE task_id = 3;
UPDATE tasks SET description = 'Migrate data from legacy SQL server' WHERE task_id = 4;
UPDATE tasks SET description = 'Verify results against benchmarks' WHERE task_id = 5;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 3;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 4;
UPDATE tasks SET estimated_hours = 15 WHERE task_id = 5;
UPDATE tasks SET actual_hours = 10 WHERE task_id = 3;
UPDATE tasks SET actual_hours = 30 WHERE task_id = 4;
UPDATE tasks SET actual_hours = 5 WHERE task_id = 5;
UPDATE tasks SET completion_percentage = 50 WHERE task_id = 3;
UPDATE tasks SET completion_percentage = 75 WHERE task_id = 4;
UPDATE tasks SET completion_percentage = 25 WHERE task_id = 5;
UPDATE projects SET is_public = TRUE WHERE project_id = 1;
UPDATE projects SET is_public = FALSE WHERE project_id = 2;
UPDATE task_comments SET is_visible = TRUE WHERE comment_id = 1;
UPDATE task_comments SET is_visible = TRUE WHERE comment_id = 2;
UPDATE task_comments SET is_visible = TRUE WHERE comment_id = 3;
UPDATE project_assignments SET is_primary = TRUE WHERE assignment_id = 2;
UPDATE project_assignments SET is_primary = FALSE WHERE assignment_id = 3;
UPDATE users_profiles SET internal_code = 'ADM001' WHERE user_id = 1;
UPDATE users_profiles SET internal_code = 'DEV001' WHERE user_id = 2;
UPDATE users_profiles SET internal_code = 'DEV002' WHERE user_id = 3;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 1;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 2;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 3;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 4;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 5;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 6;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 7;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 8;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 9;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 10;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 11;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 12;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 13;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 14;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 15;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 16;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 17;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 18;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 19;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 20;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 21;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 22;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 23;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 24;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 25;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 26;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 27;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 28;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 29;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 30;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 31;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 32;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 33;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 34;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 35;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 36;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 37;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 38;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 39;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 40;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 41;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 42;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 43;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 44;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 45;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 46;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 47;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 48;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 49;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 50;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 51;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 52;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 53;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 54;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 55;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 56;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 57;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 58;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 59;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 60;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 61;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 62;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 63;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 64;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 65;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 66;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 67;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 68;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 69;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 70;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 71;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 72;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 73;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 74;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 75;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 76;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 77;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 78;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 79;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 80;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 81;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 82;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 83;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 84;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 85;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 86;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 87;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 88;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 89;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 90;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 91;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 92;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 93;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 94;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 95;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 96;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 97;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 98;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 99;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 100;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 101;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 102;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 103;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 104;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 105;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 106;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 107;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 108;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 109;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 110;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 111;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 112;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 113;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 114;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 115;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 116;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 117;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 118;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 119;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 120;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 121;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 122;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 123;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 124;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 125;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 126;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 127;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 128;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 129;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 130;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 131;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 132;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 133;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 134;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 135;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 136;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 137;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 138;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 139;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 140;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 141;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 142;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 143;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 144;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 145;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 146;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 147;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 148;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 149;
UPDATE audit_logs SET changed_by = 'system_process' WHERE log_id = 150;