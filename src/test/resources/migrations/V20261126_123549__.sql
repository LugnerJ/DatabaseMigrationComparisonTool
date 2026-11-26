DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app;
DROP USER IF EXISTS reporting_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE user_profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE,
    is_admin BOOLEAN DEFAULT FALSE,
    salary_grade INTEGER DEFAULT 1,
    hire_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    owner_id INTEGER REFERENCES user_profiles(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES user_profiles(id),
    role VARCHAR(50),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, user_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES user_profiles(id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER DEFAULT 0
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    log_event VARCHAR(255),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    payload_info TEXT
);

CREATE USER service_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE user_profiles TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO service_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO service_app;
GRANT SELECT, INSERT ON TABLE audit_logs TO service_app;

GRANT SELECT ON TABLE departments TO reporting_user;
GRANT SELECT ON TABLE user_profiles TO reporting_user;
GRANT SELECT ON TABLE projects TO reporting_user;
GRANT SELECT ON TABLE project_tasks TO reporting_user;

ALTER TABLE departments ADD COLUMN IF NOT EXISTS metadata TEXT;
ALTER TABLE user_profiles ADD COLUMN IF NOT EXISTS phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN IF NOT EXISTS tags TEXT[];
ALTER TABLE project_tasks ADD COLUMN IF NOT EXISTS notes TEXT;
ALTER TABLE audit_logs ADD COLUMN IF NOT EXISTS severity_level VARCHAR(20);

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Sales', 'SLS');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');

INSERT INTO user_profiles (username, email, department_id) VALUES ('admin_user', 'admin@corp.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('dev_one', 'dev1@corp.com', 1);
INSERT INTO user_profiles (username, email, department_id) VALUES ('hr_lead', 'hr@corp.com', 2);

INSERT INTO projects (title, owner_id, budget, status) VALUES ('Database Migration', 1, 50000.00, 'active');
INSERT INTO projects (title, owner_id, budget, status) VALUES ('Cloud Infrastructure', 1, 120000.00, 'active');

INSERT INTO project_tasks (project_id, task_name, assigned_to, complexity_score) VALUES (1, 'Schema Design', 2, 8);
INSERT INTO project_tasks (project_id, task_name, assigned_to, complexity_score) VALUES (1, 'Data Migration', 2, 9);

INSERT INTO audit_logs (log_event, performed_by, severity_level) VALUES ('User Created', 'admin_user', 'INFO');
INSERT INTO audit_logs (log_event, performed_by, severity_level) VALUES ('Project Started', 'admin_user', 'WARNING');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 2, 'Lead');

UPDATE user_profiles SET bio = 'Senior Systems Architect' WHERE username = 'dev_one';
UPDATE projects SET tags = ARRAY['urgent', 'internal'] WHERE title = 'Database Migration';
UPDATE project_tasks SET notes = 'Review all constraints' WHERE task_name = 'Schema Design';
UPDATE audit_logs SET payload_info = 'Transaction ID: 5543' WHERE log_event = 'User Created';
UPDATE departments SET metadata = 'Handles all technical stack' WHERE code = 'ENG';

ALTER TABLE user_profiles ALTER COLUMN hire_date SET DEFAULT CURRENT_DATE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'planned';
ALTER TABLE project_tasks ALTER COLUMN is_completed SET DEFAULT FALSE;
ALTER TABLE audit_logs ALTER COLUMN severity_level SET DEFAULT 'INFO';
ALTER TABLE departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;

INSERT INTO audit_logs (log_event, performed_by, severity_level) SELECT 'Mass Insertion', 'system', 'INFO' FROM projects;
INSERT INTO audit_logs (log_event, performed_by, severity_level) SELECT 'Department Scan', 'system', 'DEBUG' FROM departments;

COMMIT;