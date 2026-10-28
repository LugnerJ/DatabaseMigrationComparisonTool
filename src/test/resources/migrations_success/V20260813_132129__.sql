DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS admin_user;
DROP USER IF EXISTS worker_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    dept_code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_members (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    due_date TIMESTAMP
);

INSERT INTO departments (dept_name, dept_code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (dept_name, dept_code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (dept_name, dept_code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (dept_name, dept_code) VALUES ('Finance', 'FIN');
INSERT INTO departments (dept_name, dept_code) VALUES ('Sales', 'SLS');
INSERT INTO departments (dept_name, dept_code) VALUES ('Product', 'PRD');
INSERT INTO departments (dept_name, dept_code) VALUES ('Operations', 'OPS');
INSERT INTO departments (dept_name, dept_code) VALUES ('Legal', 'LEG');

INSERT INTO user_profiles (username, email, dept_id) VALUES ('alice_eng', 'alice@company.com', 1);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('bob_mkt', 'bob@company.com', 2);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('charlie_hr', 'charlie@company.com', 3);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('david_fin', 'david@company.com', 4);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('eve_sales', 'eve@company.com', 5);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('frank_prd', 'frank@company.com', 6);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('grace_ops', 'grace@company.com', 7);
INSERT INTO user_profiles (username, email, dept_id) VALUES ('heidi_leg', 'heidi@company.com', 8);

INSERT INTO projects (project_name, budget, status) VALUES ('Cloud Migration', 500000.00, 'in-progress');
INSERT INTO projects (project_name, budget, status) VALUES ('Brand Refresh', 120000.00, 'planned');
INSERT INTO projects (project_name, budget, status) VALUES ('HR Portal Update', 85000.00, 'completed');
INSERT INTO projects (project_name, budget, status) VALUES ('Annual Audit', 45000.00, 'on-hold');
INSERT INTO projects (project_name, budget, status) VALUES ('Sales CRM Integration', 210000.00, 'in-progress');

INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Refactor DB schema', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (1, 'Migrate S3 buckets', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (2, 'Design new logo', 3);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (3, 'Patch payroll API', 5);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (5, 'Sync client contacts', 4);
INSERT INTO project_tasks (project_id, task_name, priority) VALUES (5, 'Setup dashboards', 2);

CREATE USER admin_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER worker_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO admin_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO admin_user;

GRANT SELECT ON departments TO worker_user;
GRANT SELECT, UPDATE ON project_tasks TO worker_user;
GRANT SELECT ON projects TO worker_user;

ALTER TABLE projects ADD COLUMN complexity_score INTEGER;
ALTER TABLE projects ADD COLUMN last_reviewed_by VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN manager_id INTEGER;
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;

UPDATE projects SET complexity_score = 10 WHERE status = 'in-progress';
UPDATE projects SET complexity_score = 5 WHERE status = 'planned';
UPDATE user_profiles SET internal_rank = 2 WHERE username = 'alice_eng';

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    action_type VARCHAR(50),
    changed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    actor_id INTEGER
);

INSERT INTO audit_log (action_type, actor_id) VALUES ('INITIAL_MIGRATION', 1);
INSERT INTO audit_log (action_type, actor_id) VALUES ('USER_CREATION', 2);
INSERT INTO audit_log (action_type, actor_id) VALUES ('PROJECT_ASSIGNMENT', 3);
INSERT INTO audit_log (action_type, actor_id) VALUES ('DEPARTMENT_SYNC', 4);
INSERT INTO audit_log (action_type, actor_id) VALUES ('SYSTEM_REBOOT', 5);
INSERT INTO audit_log (action_type, actor_id) VALUES ('SCHEMA_UPGRADE', 6);
INSERT INTO audit_log (action_type, actor_id) VALUES ('PERMISSION_RESET', 7);
INSERT INTO audit_log (action_type, actor_id) VALUES ('TASK_PRIORITY_UPDATE', 8);

SELECT * FROM departments;
SELECT * FROM user_profiles;
SELECT * FROM projects;
SELECT * FROM project_tasks;
SELECT * FROM audit_log;