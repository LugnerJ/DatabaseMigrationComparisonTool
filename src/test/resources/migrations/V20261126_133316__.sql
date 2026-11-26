DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_admin;
DROP USER IF EXISTS project_editor;

CREATE USER project_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    full_name VARCHAR(500),
    bio TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER,
    budget NUMERIC(15, 2),
    location_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_assignment VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_admin;
GRANT SELECT, UPDATE ON users, projects, project_tasks TO project_editor;

INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@corp.com', 'System Admin');
INSERT INTO departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (dept_name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (dept_name, budget) VALUES ('HR', 100000.00);
INSERT INTO departments (dept_name, budget) VALUES ('Sales', 300000.00);
INSERT INTO projects (dept_id, project_name, status) VALUES (1, 'Cloud Migration', 'In Progress');
INSERT INTO projects (dept_id, project_name, status) VALUES (1, 'Security Audit', 'Planned');
INSERT INTO projects (dept_id, project_name, status) VALUES (2, 'Brand Refresh', 'On Hold');
INSERT INTO projects (dept_id, project_name, status) VALUES (2, 'Q4 Campaign', 'Active');
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Refactor Database', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Optimize Queries', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Write Documentation', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Vulnerability Scan', 30);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Penetration Test', 50);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Logo Update', 25);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (3, 'Website Skin', 60);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (4, 'Lead Generation', 100);

ALTER TABLE users ADD COLUMN department_id INTEGER;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_address TEXT;
ALTER TABLE users ADD COLUMN employment_type VARCHAR(50);
ALTER TABLE users ADD COLUMN vacation_days INTEGER DEFAULT 20;
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE users ADD COLUMN security_clearance VARCHAR(50);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE users ADD COLUMN profile_picture_url TEXT;

ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN documentation_url TEXT;
ALTER TABLE projects ADD COLUMN repository_link TEXT;
ALTER TABLE projects ADD COLUMN jira_board_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN slack_channel VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_allocation NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN risk_score INTEGER;
ALTER TABLE projects ADD COLUMN external_partner_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_frequency VARCHAR(50);
ALTER TABLE projects ADD COLUMN maintenance_window VARCHAR(100);

ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN environment VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN qa_status VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN attachment_path TEXT;
ALTER TABLE project_tasks ADD COLUMN color_code VARCHAR(7);

UPDATE users SET vacation_days = 25 WHERE employment_type = 'Full-Time';
UPDATE projects SET risk_score = 5 WHERE status = 'In Progress';
UPDATE project_tasks SET severity_score = 1 WHERE is_completed = TRUE;
UPDATE departments SET location_code = 'US-NY' WHERE dept_name = 'Engineering';
UPDATE departments SET location_code = 'US-CA' WHERE dept_name = 'Marketing';
UPDATE departments SET location_code = 'UK-LDN' WHERE dept_name = 'HR';
UPDATE departments SET location_code = 'DE-BER' WHERE dept_name = 'Sales';

INSERT INTO users (username, email, full_name, vacation_days) VALUES ('dev_user_1', 'dev1@corp.com', 'Developer One', 15);
INSERT INTO users (username, email, full_name, vacation_days) VALUES ('dev_user_2', 'dev2@corp.com', 'Developer Two', 15);
INSERT INTO project_members (project_id, user_id, role_assignment) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_assignment) VALUES (1, 2, 'Contributor');
INSERT INTO project_members (project_id, user_id, role_assignment) VALUES (2, 3, 'Contributor');