DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS analyst_user;
DROP USER IF EXISTS project_manager_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_text TEXT NOT NULL,
    created_by INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_assignments TO project_manager_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'HR', 'Building C', 100000.00, CURRENT_TIMESTAMP);

INSERT INTO employees VALUES (101, 'John', 'Doe', 'john.doe@corp.com', 1, '2020-01-15', 85000, TRUE);
INSERT INTO employees VALUES (102, 'Jane', 'Smith', 'jane.smith@corp.com', 1, '2021-03-22', 92000, TRUE);
INSERT INTO employees VALUES (103, 'Alice', 'Brown', 'alice.brown@corp.com', 2, '2019-11-05', 78000, TRUE);
INSERT INTO employees VALUES (104, 'Bob', 'White', 'bob.white@corp.com', 3, '2022-07-12', 65000, TRUE);

INSERT INTO projects VALUES (1001, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress', 1);
INSERT INTO projects VALUES (1002, 'New Brand Launch', '2023-06-01', '2024-06-01', 'Planning', 2);

INSERT INTO project_tasks VALUES (5001, 1001, 'Setup Servers', 'Provision new AWS infrastructure', 1, '2023-02-01 09:00:00');
INSERT INTO project_tasks VALUES (5002, 1001, 'Database Migration', 'Migrate production data to new instance', 1, '2023-05-01 17:00:00');
INSERT INTO project_tasks VALUES (5003, 1002, 'Ad Campaign', 'Prepare social media assets', 2, '2023-08-01 12:00:00');

INSERT INTO project_assignments VALUES (9001, 1001, 101, 'Lead Developer', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (9002, 1001, 102, 'DBA', CURRENT_TIMESTAMP);
INSERT INTO project_assignments VALUES (9003, 1002, 103, 'Marketing Lead', CURRENT_TIMESTAMP);

INSERT INTO task_comments VALUES (7001, 5001, 'Infrastructure setup started', 101, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (7002, 5001, 'Waiting for security approval', 102, CURRENT_TIMESTAMP);
INSERT INTO task_comments VALUES (7003, 5002, 'Schema migration script is ready', 102, CURRENT_TIMESTAMP);

ALTER TABLE employees ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN priority_level INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN assigned_to INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(10, 2);
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN workload_percentage INTEGER;

UPDATE projects SET priority_level = 1 WHERE project_id = 1001;
UPDATE projects SET priority_level = 2 WHERE project_id = 1002;
UPDATE departments SET internal_code = 'ENG' WHERE department_id = 1;
UPDATE departments SET internal_code = 'MKT' WHERE department_id = 2;
UPDATE departments SET internal_code = 'HR' WHERE department_id = 3;
UPDATE project_tasks SET estimated_hours = 40.00 WHERE task_id = 5001;
UPDATE project_tasks SET estimated_hours = 120.50 WHERE task_id = 5002;
UPDATE project_tasks SET estimated_hours = 20.00 WHERE task_id = 5003;

ALTER TABLE employees RENAME COLUMN hire_date TO joined_at;
ALTER TABLE project_tasks RENAME COLUMN title TO task_name;
ALTER TABLE projects RENAME COLUMN status TO state;

CREATE TABLE audit_logs (
    log_id INTEGER PRIMARY KEY,
    entity_table VARCHAR(50),
    entity_id INTEGER,
    action VARCHAR(20),
    performed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE audit_logs ADD COLUMN username VARCHAR(50);
ALTER TABLE audit_logs ADD COLUMN ip_address VARCHAR(45);

INSERT INTO audit_logs VALUES (1, 'projects', 1001, 'UPDATE', CURRENT_TIMESTAMP, 'admin', '127.0.0.1');
INSERT INTO audit_logs VALUES (2, 'employees', 101, 'INSERT', CURRENT_TIMESTAMP, 'admin', '127.0.0.1');

ALTER TABLE departments ALTER COLUMN name SET DATA TYPE VARCHAR(150);
ALTER TABLE projects ALTER COLUMN state SET DATA TYPE VARCHAR(50);
ALTER TABLE employees ALTER COLUMN email SET DATA TYPE VARCHAR(150);

CREATE TABLE system_settings (
    setting_key VARCHAR(50) PRIMARY KEY,
    setting_value VARCHAR(255),
    updated_at TIMESTAMP
);

INSERT INTO system_settings VALUES ('maintenance_mode', 'false', CURRENT_TIMESTAMP);
INSERT INTO system_settings VALUES ('max_connections', '100', CURRENT_TIMESTAMP);

CREATE TABLE feature_flags (
    flag_name VARCHAR(50) PRIMARY KEY,
    enabled BOOLEAN DEFAULT FALSE
);

INSERT INTO feature_flags VALUES ('beta_dashboard', TRUE);
INSERT INTO feature_flags VALUES ('dark_mode', FALSE);

CREATE TABLE email_templates (
    template_id INTEGER PRIMARY KEY,
    subject VARCHAR(200),
    body TEXT
);

INSERT INTO email_templates VALUES (1, 'Welcome', 'Welcome to the system!');
INSERT INTO email_templates VALUES (2, 'Task Update', 'You have a new task update.');

ALTER TABLE email_templates ADD COLUMN created_by_user VARCHAR(50);
ALTER TABLE email_templates ADD COLUMN category VARCHAR(50);

CREATE TABLE api_keys (
    key_id INTEGER PRIMARY KEY,
    api_key VARCHAR(255),
    expires_at TIMESTAMP,
    revoked BOOLEAN DEFAULT FALSE
);

INSERT INTO api_keys VALUES (1, 'secret-key-123', '2025-01-01 00:00:00', FALSE);

CREATE TABLE server_logs (
    log_id INTEGER PRIMARY KEY,
    severity VARCHAR(10),
    message TEXT
);

INSERT INTO server_logs VALUES (1, 'INFO', 'System started successfully');
INSERT INTO server_logs VALUES (2, 'WARN', 'High memory usage');

ALTER TABLE server_logs ADD COLUMN process_id INTEGER;
ALTER TABLE server_logs ADD COLUMN thread_id INTEGER;

CREATE TABLE app_versions (
    version_id INTEGER PRIMARY KEY,
    version_string VARCHAR(20),
    release_date DATE
);

INSERT INTO app_versions VALUES (1, '1.0.0', '2023-01-01');
INSERT INTO app_versions VALUES (2, '1.1.0', '2023-06-01');

ALTER TABLE app_versions ADD COLUMN description TEXT;

CREATE TABLE support_tickets (
    ticket_id INTEGER PRIMARY KEY,
    subject VARCHAR(255),
    status VARCHAR(20)
);

INSERT INTO support_tickets VALUES (1, 'Login issue', 'OPEN');

ALTER TABLE support_tickets ADD COLUMN priority VARCHAR(10);
ALTER TABLE support_tickets ADD COLUMN requester_id INTEGER;

CREATE TABLE help_articles (
    article_id INTEGER PRIMARY KEY,
    title VARCHAR(255),
    content TEXT
);

INSERT INTO help_articles VALUES (1, 'How to login', 'Click the login button...');

ALTER TABLE help_articles ADD COLUMN views INTEGER DEFAULT 0;
ALTER TABLE help_articles ADD COLUMN author_id INTEGER;

CREATE TABLE feedback_forms (
    form_id INTEGER PRIMARY KEY,
    user_id INTEGER,
    rating INTEGER
);

INSERT INTO feedback_forms VALUES (1, 101, 5);

ALTER TABLE feedback_forms ADD COLUMN comments TEXT;
ALTER TABLE feedback_forms ADD COLUMN submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

CREATE TABLE user_sessions (
    session_id VARCHAR(255) PRIMARY KEY,
    user_id INTEGER,
    login_time TIMESTAMP
);

INSERT INTO user_sessions VALUES ('sess-001', 101, CURRENT_TIMESTAMP);

ALTER TABLE user_sessions ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE user_sessions ADD COLUMN browser_info TEXT;

CREATE TABLE report_schedules (
    schedule_id INTEGER PRIMARY KEY,
    report_name VARCHAR(100),
    cron_expression VARCHAR(50)
);

INSERT INTO report_schedules VALUES (1, 'Weekly Sales', '0 0 * * 0');

ALTER TABLE report_schedules ADD COLUMN last_run TIMESTAMP;
ALTER TABLE report_schedules ADD COLUMN recipient_email VARCHAR(100)