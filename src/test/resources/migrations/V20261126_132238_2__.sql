DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS system_settings;
DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_details;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS audit_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    role VARCHAR(20) DEFAULT 'employee',
    active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employee_details (
    employee_id INTEGER PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(user_id),
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    hire_date DATE,
    salary NUMERIC(12, 2),
    job_title VARCHAR(50)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(20)
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(30),
    joined_at DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(200),
    priority INTEGER,
    status VARCHAR(20),
    due_date DATE
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    comments TEXT
);

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    event_type VARCHAR(50),
    performed_by VARCHAR(50),
    log_time TIMESTAMP,
    table_name VARCHAR(50),
    record_id INTEGER
);

CREATE TABLE system_settings (
    key VARCHAR(50) PRIMARY KEY,
    value VARCHAR(255)
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO audit_user;

INSERT INTO departments VALUES (1, 'Engineering', 500000.00, 'Building A', CURRENT_TIMESTAMP, NULL);
INSERT INTO departments VALUES (2, 'Sales', 200000.00, 'Building B', CURRENT_TIMESTAMP, NULL);
INSERT INTO users VALUES (1, 'admin', 'admin@corp.com', 'admin', TRUE, NULL, CURRENT_TIMESTAMP);
INSERT INTO users VALUES (2, 'jdoe', 'jdoe@corp.com', 'employee', TRUE, NULL, CURRENT_TIMESTAMP);
INSERT INTO projects VALUES (101, 'Migration Project', 'System database migration', '2023-01-01', '2024-12-31', 1, 'active');
INSERT INTO project_tasks VALUES (5001, 101, 2, 'Setup Schema', 1, 'in_progress', '2024-06-01');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN managed_by VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

INSERT INTO project_assignments VALUES (1, 5001, 2, CURRENT_TIMESTAMP, 'Initial design phase');

COMMENT ON TABLE departments IS 'Stores organizational departments';
COMMENT ON TABLE users IS 'Master table for all system users';
COMMENT ON TABLE projects IS 'Tracks enterprise wide projects';
COMMENT ON TABLE project_tasks IS 'Individual tasks for project delivery';

INSERT INTO audit_logs VALUES (1, 'CREATE', 'admin', CURRENT_TIMESTAMP, 'departments', 1);
INSERT INTO audit_logs VALUES (2, 'CREATE', 'admin', CURRENT_TIMESTAMP, 'users', 1);
INSERT INTO audit_logs VALUES (3, 'CREATE', 'admin', CURRENT_TIMESTAMP, 'users', 2);
INSERT INTO audit_logs VALUES (4, 'CREATE', 'admin', CURRENT_TIMESTAMP, 'projects', 101);

UPDATE departments SET location = 'Building C' WHERE department_id = 1;
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin';
UPDATE project_tasks SET status = 'completed' WHERE task_id = 5001;

ALTER TABLE employee_details ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employee_details ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;

INSERT INTO audit_logs VALUES (5, 'UPDATE', 'admin', CURRENT_TIMESTAMP, 'departments', 1);
INSERT INTO audit_logs VALUES (6, 'UPDATE', 'admin', CURRENT_TIMESTAMP, 'users', 1);

INSERT INTO system_settings VALUES ('maintenance_mode', 'false');
INSERT INTO system_settings VALUES ('max_connections', '100');
INSERT INTO system_settings VALUES ('session_timeout', '3600');

ALTER TABLE system_settings ADD COLUMN description TEXT;
ALTER TABLE system_settings ADD COLUMN is_readonly BOOLEAN DEFAULT FALSE;

GRANT SELECT ON system_settings TO application_user;
GRANT ALL ON system_settings TO application_user;

INSERT INTO audit_logs VALUES (7, 'CREATE', 'admin', CURRENT_TIMESTAMP, 'system_settings', 0)