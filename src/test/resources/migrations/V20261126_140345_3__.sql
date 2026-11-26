DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(200) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    priority INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    status VARCHAR(20),
    due_date TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO project_manager_user;

GRANT SELECT ON TABLE users TO data_analyst_user;
GRANT SELECT ON TABLE departments TO data_analyst_user;
GRANT SELECT ON TABLE projects TO data_analyst_user;
GRANT SELECT ON TABLE project_members TO data_analyst_user;
GRANT SELECT ON TABLE project_tasks TO data_analyst_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN office_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN status_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN team_size INTEGER;
ALTER TABLE projects ADD COLUMN complexity_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN difficulty_rating INTEGER;

INSERT INTO departments (dept_name, budget, location, manager_id, description, office_code) VALUES ('Engineering', 500000.00, 'New York', 1, 'Core technical development team', 'ENG-001');
INSERT INTO departments (dept_name, budget, location, manager_id, description, office_code) VALUES ('Marketing', 250000.00, 'London', 2, 'Advertising and outreach', 'MKT-001');
INSERT INTO departments (dept_name, budget, location, manager_id, description, office_code) VALUES ('Finance', 750000.00, 'Tokyo', 3, 'Corporate financial operations', 'FIN-001');
INSERT INTO departments (dept_name, budget, location, manager_id, description, office_code) VALUES ('HR', 150000.00, 'Berlin', 4, 'Human resources and recruiting', 'HR-001');
INSERT INTO departments (dept_name, budget, location, manager_id, description, office_code) VALUES ('Logistics', 300000.00, 'Paris', 5, 'Supply chain management', 'LOG-001');

INSERT INTO users (username, email, phone_number, last_login, preferences) VALUES ('alice_dev', 'alice@example.com', '555-0101', CURRENT_TIMESTAMP, 'dark_mode');
INSERT INTO users (username, email, phone_number, last_login, preferences) VALUES ('bob_mkt', 'bob@example.com', '555-0102', CURRENT_TIMESTAMP, 'light_mode');
INSERT INTO users (username, email, phone_number, last_login, preferences) VALUES ('charlie_fin', 'charlie@example.com', '555-0103', CURRENT_TIMESTAMP, 'dark_mode');

INSERT INTO projects (dept_id, project_name, start_date, end_date, priority, status_code, team_size, complexity_level) VALUES (1, 'System Upgrade', '2023-01-01', '2023-12-31', 1, 'ACTIVE', 10, 5);
INSERT INTO projects (dept_id, project_name, start_date, end_date, priority, status_code, team_size, complexity_level) VALUES (2, 'Spring Campaign', '2023-03-01', '2023-06-01', 2, 'PLANNING', 5, 3);

INSERT INTO project_tasks (project_id, task_description, assigned_to, status, due_date, estimated_hours, actual_hours, difficulty_rating) VALUES (1, 'Refactor legacy code', 1, 'IN_PROGRESS', '2023-05-20 17:00:00', 40, 20, 5);
INSERT INTO project_tasks (project_id, task_description, assigned_to, status, due_date, estimated_hours, actual_hours, difficulty_rating) VALUES (1, 'Unit testing', 1, 'OPEN', '2023-05-25 17:00:00', 20, 0, 3);
INSERT INTO project_tasks (project_id, task_description, assigned_to, status, due_date, estimated_hours, actual_hours, difficulty_rating) VALUES (2, 'Design landing page', 2, 'OPEN', '2023-04-15 17:00:00', 15, 0, 2);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER,
    log_entry TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE project_logs ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE project_logs ADD COLUMN author_id INTEGER;

INSERT INTO project_logs (project_id, log_entry, severity_level, author_id) VALUES (1, 'Database migration completed', 'LOW', 1);
INSERT INTO project_logs (project_id, log_entry, severity_level, author_id) VALUES (1, 'System downtime scheduled', 'HIGH', 1);

CREATE TABLE audit_trail (
    audit_id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    operation VARCHAR(20),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_trail (table_name, operation, performed_by) VALUES ('projects', 'UPDATE', 'admin');
INSERT INTO audit_trail (table_name, operation, performed_by) VALUES ('project_tasks', 'INSERT', 'admin');
INSERT INTO audit_trail (table_name, operation, performed_by) VALUES ('users', 'INSERT', 'admin');

CREATE TABLE system_config (
    config_key VARCHAR(50) PRIMARY KEY,
    config_value VARCHAR(255)
);

INSERT INTO system_config VALUES ('maintenance_mode', 'false');
INSERT INTO system_config VALUES ('max_connections', '100');
INSERT INTO system_config VALUES ('default_timezone', 'UTC');

CREATE TABLE feature_toggles (
    feature_name VARCHAR(100) PRIMARY KEY,
    enabled BOOLEAN DEFAULT FALSE
);

INSERT INTO feature_toggles VALUES ('new_dashboard', TRUE);
INSERT INTO feature_toggles VALUES ('beta_api', FALSE);

CREATE TABLE backup_history (
    backup_id SERIAL PRIMARY KEY,
    backup_date TIMESTAMP,
    size_mb INTEGER,
    status VARCHAR(20)
);

INSERT INTO backup_history (backup_date, size_mb, status) VALUES (CURRENT_TIMESTAMP, 1024, 'SUCCESS');
INSERT INTO backup_history (backup_date, size_mb, status) VALUES (CURRENT_TIMESTAMP - INTERVAL '1 day', 1020, 'SUCCESS');