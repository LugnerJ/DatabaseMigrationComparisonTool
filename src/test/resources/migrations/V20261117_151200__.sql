DROP TABLE IF EXISTS project_logs;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_manager;
DROP USER IF EXISTS app_service_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2)
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER DEFAULT 1
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_logs (
    log_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    log_entry TEXT,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER migration_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_service_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO app_service_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_service_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO migration_manager;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 150000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 300000.00);
INSERT INTO departments (name, budget) VALUES ('Support', 100000.00);

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@corp.com');
INSERT INTO users (username, email) VALUES ('dev_two', 'dev2@corp.com');
INSERT INTO users (username, email) VALUES ('mkt_lead', 'lead@corp.com');
INSERT INTO users (username, email) VALUES ('hr_mgr', 'hr@corp.com');

INSERT INTO projects (title, status) VALUES ('Database Migration', 'active');
INSERT INTO projects (title, status) VALUES ('Cloud Infra', 'planned');
INSERT INTO projects (title, status) VALUES ('Q3 Marketing', 'active');
INSERT INTO projects (title, status) VALUES ('Staff Training', 'active');
INSERT INTO projects (title, status) VALUES ('Audit', 'planned');

INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Setup Tables', 'Define schema for core entities');
INSERT INTO project_tasks (project_id, title, description) VALUES (1, 'Define Roles', 'Setup access controls');
INSERT INTO project_tasks (project_id, title, description) VALUES (2, 'Setup VPC', 'Network architecture');
INSERT INTO project_tasks (project_id, title, description) VALUES (3, 'Ad Campaign', 'Social media ads');
INSERT INTO project_tasks (project_id, title, description) VALUES (4, 'Compliance', 'Safety training');

INSERT INTO project_logs (project_id, log_entry) VALUES (1, 'Initial migration script executed');
INSERT INTO project_logs (project_id, log_entry) VALUES (1, 'Roles assigned');
INSERT INTO project_logs (project_id, log_entry) VALUES (2, 'VPC initiated');
INSERT INTO project_logs (project_id, log_entry) VALUES (3, 'Ad assets uploaded');
INSERT INTO project_logs (project_id, log_entry) VALUES (4, 'Training schedule posted');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_logs ADD COLUMN author_id INTEGER;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_logs ADD COLUMN log_level VARCHAR(20);
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN office_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_logs ADD COLUMN severity_code INTEGER;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_count INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_rating INTEGER;
ALTER TABLE project_logs ADD COLUMN is_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN compliance_req TEXT;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_logs ADD COLUMN source_ip VARCHAR(45);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN team_size INTEGER;
ALTER TABLE departments ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_logs ADD COLUMN error_code VARCHAR(20)