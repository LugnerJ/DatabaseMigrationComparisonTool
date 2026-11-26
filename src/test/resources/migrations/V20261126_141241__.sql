DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP TABLE IF EXISTS audit_trails;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS report_viewer;
CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(id),
    rank_level INT DEFAULT 1,
    status VARCHAR(50),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    owner_id INT REFERENCES user_profiles(id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    task_name VARCHAR(255),
    priority INT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES user_profiles(id)
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(id),
    author_id INT REFERENCES user_profiles(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    user_id INT REFERENCES user_profiles(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    severity VARCHAR(20),
    details TEXT,
    log_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_trails (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action VARCHAR(10),
    performed_by VARCHAR(100),
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO user_profiles (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('bob_hr', 'bob@company.com', 2);
INSERT INTO projects (title, budget) VALUES ('Migration Project', 50000.00);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Schema Design', 1);
INSERT INTO system_logs (event_type, severity, details) VALUES ('AUTH', 'INFO', 'User login attempt');
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO service_app;
GRANT SELECT ON departments TO report_viewer;
GRANT SELECT ON user_profiles TO report_viewer;
GRANT SELECT ON projects TO report_viewer;
GRANT SELECT ON project_tasks TO report_viewer;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN status_code VARCHAR(20) DEFAULT 'OPEN';
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN efficiency_score INT;
ALTER TABLE system_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE audit_trails ADD COLUMN session_id VARCHAR(100);
INSERT INTO system_logs (event_type, severity, details) VALUES ('DB_INIT', 'CRITICAL', 'Full schema setup complete');
INSERT INTO audit_trails (table_name, action, performed_by) VALUES ('ALL', 'INIT', 'DB_ADMIN');
COMMENT ON TABLE departments IS 'Stores organizational hierarchy';
COMMENT ON TABLE user_profiles IS 'Contains employee credentials and contact info';
COMMENT ON TABLE projects IS 'Active project timelines and budgets';
COMMENT ON TABLE project_tasks IS 'Individual work items linked to projects';
COMMENT ON TABLE task_comments IS 'Discussion threads for specific tasks';
COMMENT ON TABLE project_assignments IS 'Mapping of employees to projects';
COMMENT ON TABLE system_logs IS 'Application runtime events';
COMMENT ON TABLE audit_trails IS 'Persistent change tracking';
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE user_profiles ALTER COLUMN rank_level SET DEFAULT 1;
ALTER TABLE projects ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE project_tasks ALTER COLUMN status_code SET DEFAULT 'OPEN';
ALTER TABLE task_comments ALTER COLUMN is_read SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN assigned_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE system_logs ALTER COLUMN log_time SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE audit_trails ALTER COLUMN change_date SET DEFAULT CURRENT_TIMESTAMP;
UPDATE user_profiles SET status = 'ACTIVE' WHERE username = 'alice_dev';
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '30 days' WHERE title = 'Migration Project';
UPDATE project_tasks SET due_date = CURRENT_DATE + INTERVAL '7 days' WHERE task_name = 'Schema Design';
UPDATE system_logs SET severity = 'WARNING' WHERE event_type = 'AUTH';
UPDATE audit_trails SET action = 'UPDATE' WHERE action = 'INIT';
UPDATE departments SET internal_code = 'ENG_001' WHERE code = 'ENG';
UPDATE user_profiles SET last_login = CURRENT_TIMESTAMP WHERE username = 'bob_hr';
UPDATE projects SET priority_level = 10 WHERE title = 'Migration Project';
UPDATE project_tasks SET status_code = 'IN_PROGRESS' WHERE task_name = 'Schema Design';
UPDATE task_comments SET content = 'Initial setup started' WHERE id = 1;
UPDATE project_assignments SET efficiency_score = 95 WHERE id = 1;
UPDATE system_logs SET ip_address = '127.0.0.1' WHERE log_id = 1;
UPDATE audit_trails SET session_id = 'SESS_999' WHERE id = 1;
INSERT INTO audit_trails (table_name, action, performed_by) VALUES ('system_logs', 'UPDATE', 'DB_ADMIN');
INSERT INTO audit_trails (table_name, action, performed_by) VALUES ('projects', 'UPDATE', 'DB_ADMIN');
INSERT INTO audit_trails (table_name, action, performed_by) VALUES ('user_profiles', 'UPDATE', 'DB_ADMIN');
INSERT INTO audit_trails (table_name, action, performed_by) VALUES ('departments', 'UPDATE', 'DB_ADMIN');
INSERT INTO audit_trails (table_name, action, performed_by) VALUES ('project_tasks', 'UPDATE', 'DB_ADMIN');
INSERT INTO audit_trails (table_name, action, performed_by) VALUES ('task_comments', 'UPDATE', 'DB_ADMIN');
INSERT INTO audit_trails (table_name, action, performed_by) VALUES ('project_assignments', 'UPDATE', 'DB_ADMIN');
INSERT INTO audit_trails (table_name, action, performed_by) VALUES ('audit_trails', 'INSERT', 'DB_ADMIN');