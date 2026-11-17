DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    head_user_id INTEGER REFERENCES users(user_id),
    budget_code VARCHAR(50),
    location_code INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_assignment VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    severity_rank INTEGER
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON users, departments, projects, project_members, project_tasks TO app_user;

INSERT INTO users (username, email, first_name, last_name) VALUES ('admin_user', 'admin@corp.com', 'System', 'Admin');
INSERT INTO departments (dept_name, head_user_id) VALUES ('Engineering', 1);

INSERT INTO projects (project_name, dept_id, status) VALUES ('Cloud Migration', 1, 'active');
INSERT INTO project_tasks (project_id, task_description, severity_rank) VALUES (1, 'Configure Database Cluster', 10);
INSERT INTO project_tasks (project_id, task_description, severity_rank) VALUES (1, 'Optimize Query Performance', 9);
INSERT INTO project_tasks (project_id, task_description, severity_rank) VALUES (1, 'Load Balancing Setup', 8);

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);

INSERT INTO users (username, email, first_name, last_name) VALUES ('dev_lead', 'lead@corp.com', 'John', 'Doe');
INSERT INTO users (username, email, first_name, last_name) VALUES ('dev_junior', 'junior@corp.com', 'Jane', 'Smith');

INSERT INTO project_members (project_id, user_id, role_assignment) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role_assignment) VALUES (1, 3, 'Contributor');

UPDATE projects SET progress_percentage = 15 WHERE project_name = 'Cloud Migration';

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    changed_by VARCHAR(255),
    change_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audit_log (action_type, changed_by) VALUES ('SYSTEM_INIT', 'admin_user');
INSERT INTO audit_log (action_type, changed_by) VALUES ('USER_CREATION', 'admin_user');
INSERT INTO audit_log (action_type, changed_by) VALUES ('PROJECT_CREATION', 'admin_user');

ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12,2);
ALTER TABLE departments ADD COLUMN description_text TEXT;

INSERT INTO departments (dept_name, internal_code) VALUES ('DevOps', 'DVO-001');
INSERT INTO departments (dept_name, internal_code) VALUES ('QA', 'QAA-002');

ALTER TABLE users ADD COLUMN office_building VARCHAR(50);
ALTER TABLE users ADD COLUMN floor_number INTEGER;

UPDATE users SET office_building = 'Tower A', floor_number = 10 WHERE username = 'admin_user';

INSERT INTO project_tasks (project_id, task_description, severity_rank) VALUES (1, 'Define Backup Policy', 7);
INSERT INTO project_tasks (project_id, task_description, severity_rank) VALUES (1, 'Security Audit', 10);
INSERT INTO project_tasks (project_id, task_description, severity_rank) VALUES (1, 'Performance Baseline', 5);

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO audit_log (action_type, changed_by) VALUES ('TABLE_ALTERATION', 'admin_user');
INSERT INTO audit_log (action_type, changed_by) VALUES ('PERMISSION_UPDATE', 'admin_user');

ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);

INSERT INTO projects (project_name, dept_id, status, cloud_provider) VALUES ('Legacy Sunset', 1, 'planned', 'AWS');

ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

UPDATE project_tasks SET estimated_hours = 40 WHERE task_description = 'Configure Database Cluster';
UPDATE project_tasks SET estimated_hours = 20 WHERE task_description = 'Optimize Query Performance';

INSERT INTO audit_log (action_type, changed_by) VALUES ('DATABASE_OPTIMIZATION', 'admin_user');

ALTER TABLE users ADD COLUMN slack_handle VARCHAR(50);

ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;

UPDATE projects SET is_confidential = TRUE WHERE project_name = 'Cloud Migration';

INSERT INTO audit_log (action_type, changed_by) VALUES ('SCHEMA_FINALIZATION', 'admin_user')