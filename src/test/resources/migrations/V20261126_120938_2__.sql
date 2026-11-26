DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS system_logs;
DROP USER IF EXISTS app_user_manager;
DROP USER IF EXISTS app_user_analyst;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    dept_code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20) DEFAULT 'active',
    last_login TIMESTAMP,
    bio TEXT,
    preferences TEXT,
    phone_number VARCHAR(20),
    hired_date DATE,
    salary_grade INTEGER,
    is_admin BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    manager_id INTEGER REFERENCES users_profiles(user_id),
    is_active BOOLEAN DEFAULT TRUE,
    description TEXT,
    priority_level INTEGER,
    tag_list TEXT,
    location_code VARCHAR(10),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    status VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    complexity_score INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    comment_body TEXT,
    is_flagged BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE system_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(100),
    log_message TEXT,
    severity_level INTEGER,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    target_table VARCHAR(100),
    target_id INTEGER
);

CREATE USER app_user_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON users_profiles TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_user_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_user_manager;
GRANT INSERT ON system_logs TO app_user_manager;

GRANT SELECT ON departments TO app_user_analyst;
GRANT SELECT ON users_profiles TO app_user_analyst;
GRANT SELECT ON projects TO app_user_analyst;
GRANT SELECT ON project_members TO app_user_analyst;
GRANT SELECT ON project_tasks TO app_user_analyst;
GRANT SELECT ON task_comments TO app_user_analyst;
GRANT SELECT ON system_logs TO app_user_analyst;

ALTER TABLE departments ADD COLUMN internal_note TEXT;
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN milestone_date TIMESTAMP;
ALTER TABLE projects ADD COLUMN currency_type VARCHAR(5);
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN reaction_code VARCHAR(10);
ALTER TABLE system_logs ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE users_profiles ADD COLUMN region_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15,2);

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (dept_name, dept_code) VALUES ('Finance', 'FIN');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (dept_name, dept_code) VALUES ('Sales', 'SAL');

INSERT INTO users_profiles (username, email, dept_id) VALUES ('admin_user', 'admin@corp.com', 1);
INSERT INTO users_profiles (username, email, dept_id) VALUES ('analyst_user', 'analyst@corp.com', 3);

INSERT INTO projects (project_name, budget) VALUES ('Cloud Migration', 500000.00);
INSERT INTO projects (project_name, budget) VALUES ('HR Portal Upgrade', 150000.00);

INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Setup Load Balancer', 'in-progress');
INSERT INTO project_tasks (project_id, title, status) VALUES (1, 'Database Sharding', 'todo');

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Starting the infrastructure setup.');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 1, 'Waiting for security audit approval.');

INSERT INTO system_logs (event_type, log_message, severity_level) VALUES ('AUTH', 'Manager logged in', 1);
INSERT INTO system_logs (event_type, log_message, severity_level) VALUES ('DATA', 'Project updated', 2);
INSERT INTO system_logs (event_type, log_message, severity_level) VALUES ('DATA', 'Task created', 1);
INSERT INTO system_logs (event_type, log_message, severity_level) VALUES ('SECURITY', 'Failed login attempt', 3);
INSERT INTO system_logs (event_type, log_message, severity_level) VALUES ('SYSTEM', 'Service restarted', 1);