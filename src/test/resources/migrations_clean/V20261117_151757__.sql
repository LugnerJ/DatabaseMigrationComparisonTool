DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS organization_units;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE organization_units (
    unit_id INTEGER PRIMARY KEY,
    unit_name VARCHAR(255) NOT NULL,
    parent_unit_id INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    unit_id INTEGER REFERENCES organization_units(unit_id),
    hired_date DATE,
    department_code VARCHAR(50),
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_title VARCHAR(500) NOT NULL,
    manager_id INTEGER REFERENCES user_profiles(user_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    deadline DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1
);
CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_description VARCHAR(255),
    joined_date DATE
);
CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(500),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES user_profiles(user_id),
    content TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    allocation_percentage INTEGER DEFAULT 100,
    assignment_start DATE,
    assignment_end DATE
);
CREATE TABLE system_logs (
    log_id INTEGER PRIMARY KEY,
    log_level VARCHAR(20),
    message TEXT,
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    source_module VARCHAR(100)
);
CREATE TABLE audit_trails (
    audit_id INTEGER PRIMARY KEY,
    table_name VARCHAR(100),
    operation_type VARCHAR(20),
    changed_by INTEGER REFERENCES user_profiles(user_id),
    change_time TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    record_id INTEGER
);
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON organization_units TO application_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_manager;
GRANT SELECT ON system_logs TO data_analyst;
GRANT SELECT ON audit_trails TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE user_profiles ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE organization_units ADD COLUMN region_code VARCHAR(10);
ALTER TABLE project_members ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE system_logs ADD COLUMN process_id INTEGER;
ALTER TABLE audit_trails ADD COLUMN old_value_snapshot TEXT;
ALTER TABLE audit_trails ADD COLUMN new_value_snapshot TEXT;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
INSERT INTO organization_units (unit_id, unit_name, region_code) VALUES (1, 'Engineering', 'US-WEST');
INSERT INTO organization_units (unit_id, unit_name, region_code) VALUES (2, 'Operations', 'US-EAST');
INSERT INTO user_profiles (user_id, username, email, unit_id) VALUES (101, 'admin_user', 'admin@org.com', 1);
INSERT INTO user_profiles (user_id, username, email, unit_id) VALUES (102, 'analyst_user', 'analyst@org.com', 2);
INSERT INTO projects (project_id, project_title, budget, status) VALUES (5001, 'Cloud Migration', 50000.00, 'in-progress');
INSERT INTO project_tasks (task_id, project_id, task_name, estimated_hours) VALUES (9001, 5001, 'Database Refactor', 40);
INSERT INTO system_logs (log_id, log_level, message, process_id) VALUES (1, 'INFO', 'System initialized', 1001);
INSERT INTO audit_trails (audit_id, table_name, operation_type, changed_by) VALUES (1, 'projects', 'INSERT', 101);
UPDATE projects SET budget = 55000.00 WHERE project_id = 5001;
UPDATE user_profiles SET internal_phone = '555-0101' WHERE user_id = 101;
UPDATE project_tasks SET priority_score = 10 WHERE task_id = 9001;
UPDATE organization_units SET unit_name = 'Cloud Engineering' WHERE unit_id = 1;
UPDATE project_members SET security_clearance = 'LEVEL-A' WHERE member_id = 1;
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 1;
UPDATE system_logs SET process_id = 1002 WHERE log_id = 1;
UPDATE project_assignments SET is_remote = TRUE WHERE assignment_id = 1;
UPDATE audit_trails SET old_value_snapshot = '{}' WHERE audit_id = 1;