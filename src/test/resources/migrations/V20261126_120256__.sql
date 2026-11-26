DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS organizational_departments;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS application_service;
DROP USER IF EXISTS reporting_user;

CREATE TABLE organizational_departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES organizational_departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    account_created_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    lead_user_id INTEGER REFERENCES users_profiles(user_id),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INTEGER,
    assigned_user_id INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(100)
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    log_severity VARCHAR(20),
    log_message TEXT,
    recorded_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_service WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_service;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO reporting_user;

INSERT INTO organizational_departments (department_id, name, budget_limit) VALUES (1, 'Engineering', 500000.00);
INSERT INTO organizational_departments (department_id, name, budget_limit) VALUES (2, 'Marketing', 250000.00);
INSERT INTO organizational_departments (department_id, name, budget_limit) VALUES (3, 'HR', 100000.00);
INSERT INTO organizational_departments (department_id, name, budget_limit) VALUES (4, 'Sales', 300000.00);
INSERT INTO organizational_departments (department_id, name, budget_limit) VALUES (5, 'Research', 750000.00);

INSERT INTO users_profiles (user_id, username, email, department_id) VALUES (101, 'jsmith', 'jsmith@company.com', 1);
INSERT INTO users_profiles (user_id, username, email, department_id) VALUES (102, 'alopez', 'alopez@company.com', 1);
INSERT INTO users_profiles (user_id, username, email, department_id) VALUES (103, 'bwayne', 'bwayne@company.com', 2);
INSERT INTO users_profiles (user_id, username, email, department_id) VALUES (104, 'ckent', 'ckent@company.com', 4);
INSERT INTO users_profiles (user_id, username, email, department_id) VALUES (105, 'dprince', 'dprince@company.com', 5);

INSERT INTO projects (project_id, project_name, lead_user_id, start_date, end_date, status) VALUES (1, 'Cloud Migration', 101, '2024-01-01', '2024-12-31', 'IN_PROGRESS');
INSERT INTO projects (project_id, project_name, lead_user_id, start_date, end_date, status) VALUES (2, 'Brand Refresh', 103, '2024-03-01', '2024-09-01', 'PLANNING');
INSERT INTO projects (project_id, project_name, lead_user_id, start_date, end_date, status) VALUES (3, 'Q4 Sales Drive', 104, '2024-10-01', '2024-12-31', 'NOT_STARTED');

INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, assigned_user_id, due_date) VALUES (1, 1, 'Setup DB Cluster', 1, 101, '2024-02-01 10:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, assigned_user_id, due_date) VALUES (2, 1, 'Integrate Auth', 2, 102, '2024-03-15 14:00:00');
INSERT INTO project_tasks (task_id, project_id, task_description, priority_level, assigned_user_id, due_date) VALUES (3, 2, 'Design Logos', 3, 103, '2024-04-20 09:00:00');

INSERT INTO system_logs (log_severity, log_message) VALUES ('INFO', 'Application started');
INSERT INTO system_logs (log_severity, log_message) VALUES ('INFO', 'Departments initialized');
INSERT INTO system_logs (log_severity, log_message) VALUES ('INFO', 'Users profiles initialized');
INSERT INTO system_logs (log_severity, log_message) VALUES ('INFO', 'Projects created');
INSERT INTO system_logs (log_severity, log_message) VALUES ('WARN', 'High CPU usage detected on server');
INSERT INTO system_logs (log_severity, log_message) VALUES ('INFO', 'Permissions updated');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN description VARCHAR(1000);
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users_profiles ADD COLUMN office_location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours NUMERIC(6, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours NUMERIC(6, 2);
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE system_logs ADD COLUMN module_name VARCHAR(50);
ALTER TABLE system_logs ADD COLUMN request_id VARCHAR(50);

INSERT INTO system_logs (log_severity, log_message, module_name, request_id) VALUES ('DEBUG', 'Migration successful', 'DB_MGR', 'REQ-0001');
INSERT INTO system_logs (log_severity, log_message, module_name, request_id) VALUES ('DEBUG', 'Table altered', 'DB_MGR', 'REQ-0002');
INSERT INTO system_logs (log_severity, log_message, module_name, request_id) VALUES ('DEBUG', 'Schema finalized', 'DB_MGR', 'REQ-0003');
INSERT INTO system_logs (log_severity, log_message, module_name, request_id) VALUES ('DEBUG', 'Users configured', 'DB_MGR', 'REQ-0004');
INSERT INTO system_logs (log_severity, log_message, module_name, request_id) VALUES ('DEBUG', 'Cleanup done', 'DB_MGR', 'REQ-0005');
INSERT INTO system_logs (log_severity, log_message, module_name, request_id) VALUES ('DEBUG', 'Validation complete', 'DB_MGR', 'REQ-0006');
INSERT INTO system_logs (log_severity, log_message, module_name, request_id) VALUES ('DEBUG', 'End of script', 'DB_MGR', 'REQ-0007');