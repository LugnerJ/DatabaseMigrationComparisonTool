DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS application_users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS report_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE application_users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    status VARCHAR(20),
    last_login TIMESTAMP,
    internal_rating INTEGER DEFAULT 0
);

CREATE TABLE user_profiles (
    profile_id INTEGER PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES application_users(user_id),
    bio TEXT,
    skills TEXT[],
    date_of_birth DATE,
    emergency_contact VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES application_users(user_id),
    priority_level INTEGER DEFAULT 1,
    project_code VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    estimated_hours INTEGER,
    deadline TIMESTAMP,
    assigned_to INTEGER REFERENCES application_users(user_id),
    status VARCHAR(20) DEFAULT 'PENDING'
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    comment_body TEXT,
    author_id INTEGER REFERENCES application_users(user_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES application_users(user_id),
    role_name VARCHAR(50),
    assigned_date DATE
);

CREATE ROLE analyst_role;
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON application_users TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;
GRANT SELECT ON task_comments TO analyst_role;
GRANT SELECT ON project_assignments TO analyst_role;
GRANT analyst_role TO report_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE application_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE application_users ADD COLUMN address TEXT;
ALTER TABLE user_profiles ADD COLUMN preferred_theme VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN notification_pref BOOLEAN;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN resolution_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN is_lead BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP, TRUE, 'ENG01', 101);
INSERT INTO departments VALUES (2, 'Marketing', 'Building B', 250000.00, CURRENT_TIMESTAMP, TRUE, 'MKT01', 102);

INSERT INTO application_users VALUES (101, 'jsmith', 'jsmith@corp.com', 1, 'ACTIVE', CURRENT_TIMESTAMP, 5, '555-0101', '123 Main St');
INSERT INTO application_users VALUES (102, 'dlee', 'dlee@corp.com', 2, 'ACTIVE', CURRENT_TIMESTAMP, 4, '555-0102', '456 Oak St');

INSERT INTO user_profiles VALUES (1, 101, 'Senior Engineer', ARRAY['Java', 'SQL'], '1990-01-01', 'Mom', 'Dark', TRUE);
INSERT INTO user_profiles VALUES (2, 102, 'Marketing Lead', ARRAY['SEO', 'Content'], '1992-05-15', 'Dad', 'Light', TRUE);

INSERT INTO projects VALUES (501, 'Alpha', '2023-01-01', '2024-01-01', 101, 1, 'P-001', 50, 100000.00);
INSERT INTO projects VALUES (502, 'Beta', '2023-02-01', '2024-02-01', 102, 2, 'P-002', 20, 50000.00);

INSERT INTO project_tasks VALUES (1001, 501, 'Database Migration', 40, '2023-12-31', 101, 'IN_PROGRESS', 1, CURRENT_TIMESTAMP);
INSERT INTO project_tasks VALUES (1002, 502, 'Ad Campaign', 20, '2023-11-30', 102, 'DONE', 2, CURRENT_TIMESTAMP);

INSERT INTO task_comments VALUES (5001, 1001, 'Starting migration', 101, CURRENT_TIMESTAMP, TRUE, '/docs/mig.pdf');
INSERT INTO task_comments VALUES (5002, 1002, 'Campaign launched', 102, CURRENT_TIMESTAMP, TRUE, '/docs/camp.pdf');

INSERT INTO project_assignments VALUES (9001, 501, 101, 'Lead Dev', '2023-01-01', TRUE, 150.00);
INSERT INTO project_assignments VALUES (9002, 502, 102, 'Manager', '2023-02-01', FALSE, 120.00);

ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE application_users ADD COLUMN hire_date DATE;
ALTER TABLE user_profiles ADD COLUMN social_handle VARCHAR(100);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(200);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE task_comments ADD COLUMN importance_level VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);

UPDATE departments SET region = 'North' WHERE dept_id = 1;
UPDATE departments SET region = 'South' WHERE dept_id = 2;
UPDATE application_users SET hire_date = '2020-01-01' WHERE user_id = 101;
UPDATE application_users SET hire_date = '2021-06-01' WHERE user_id = 102;
UPDATE user_profiles SET social_handle = '@jsmith' WHERE profile_id = 1;
UPDATE user_profiles SET social_handle = '@dlee' WHERE profile_id = 2;
UPDATE projects SET client_name = 'Acme Corp' WHERE project_id = 501;
UPDATE projects SET client_name = 'Globex' WHERE project_id = 502;
UPDATE project_tasks SET difficulty_score = 5 WHERE task_id = 1001;
UPDATE project_tasks SET difficulty_score = 3 WHERE task_id = 1002;
UPDATE task_comments SET importance_level = 'High' WHERE comment_id = 5001;
UPDATE task_comments SET importance_level = 'Medium' WHERE comment_id = 5002;
UPDATE project_assignments SET contract_type = 'Full-Time' WHERE assignment_id = 9001;
UPDATE project_assignments SET contract_type = 'Contractor' WHERE assignment_id = 9002;

GRANT USAGE ON SCHEMA public TO analyst_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT USAGE ON SCHEMA public TO report_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM PUBLIC;

ALTER TABLE departments RENAME COLUMN office_location TO physical_address;
ALTER TABLE application_users RENAME COLUMN internal_rating TO performance_score;
ALTER TABLE user_profiles RENAME COLUMN preferred_theme TO ui_theme;
ALTER TABLE projects RENAME COLUMN priority_level TO urgency_score;
ALTER TABLE project_tasks RENAME COLUMN status TO workflow_stage;
ALTER TABLE task_comments RENAME COLUMN comment_body TO content;
ALTER TABLE project_assignments RENAME COLUMN role_name TO job_title;

-- Final Verification check on schema objects
SELECT count(*) FROM departments;
SELECT count(*) FROM application_users;
SELECT count(*) FROM user_profiles;
SELECT count(*) FROM projects;
SELECT count(*) FROM project_tasks;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM project_assignments;