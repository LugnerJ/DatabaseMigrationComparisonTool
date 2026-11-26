DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS users_registry;
DROP TABLE IF EXISTS department_groups;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS service_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget_allocation NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE department_groups (
    group_id INTEGER PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    group_name VARCHAR(255) NOT NULL,
    priority_level INTEGER
);

CREATE TABLE users_registry (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email_address VARCHAR(255),
    account_status VARCHAR(50),
    registration_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE users_metadata (
    meta_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES users_registry(user_id),
    last_login_ip VARCHAR(45),
    preferences_theme VARCHAR(50),
    is_admin BOOLEAN DEFAULT FALSE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    owner_id INTEGER REFERENCES users_registry(user_id),
    title VARCHAR(500) NOT NULL,
    start_date DATE,
    end_date DATE,
    estimated_hours INTEGER
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_registry(user_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users_registry(user_id),
    task_description TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER
);

CREATE ROLE analyst_role;
CREATE ROLE service_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON department_groups TO analyst_role;
GRANT SELECT ON projects TO analyst_role;
GRANT SELECT ON project_tasks TO analyst_role;

GRANT SELECT, INSERT, UPDATE ON projects TO service_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO service_user;

INSERT INTO departments VALUES (1, 'Engineering', 'Building A', 500000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (2, 'Research', 'Building B', 750000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (3, 'Human Resources', 'Building C', 100000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (4, 'Sales', 'Building D', 300000.00, CURRENT_TIMESTAMP);
INSERT INTO departments VALUES (5, 'Marketing', 'Building E', 250000.00, CURRENT_TIMESTAMP);

INSERT INTO department_groups VALUES (1, 1, 'Backend Core', 1);
INSERT INTO department_groups VALUES (2, 1, 'Frontend UI', 2);
INSERT INTO department_groups VALUES (3, 2, 'AI Labs', 1);
INSERT INTO department_groups VALUES (4, 3, 'Recruitment', 3);
INSERT INTO department_groups VALUES (5, 4, 'Direct Sales', 2);

INSERT INTO users_registry VALUES (101, 'john_doe', 'john@company.com', 'active', '2023-01-01');
INSERT INTO users_registry VALUES (102, 'jane_smith', 'jane@company.com', 'active', '2023-01-02');
INSERT INTO users_registry VALUES (103, 'alice_wonder', 'alice@company.com', 'pending', '2023-01-05');
INSERT INTO users_registry VALUES (104, 'bob_builder', 'bob@company.com', 'active', '2023-02-01');
INSERT INTO users_registry VALUES (105, 'charlie_dev', 'charlie@company.com', 'active', '2023-03-15');

INSERT INTO users_metadata VALUES (1, 101, '192.168.1.1', 'dark', TRUE);
INSERT INTO users_metadata VALUES (2, 102, '192.168.1.2', 'light', FALSE);
INSERT INTO users_metadata VALUES (3, 103, '192.168.1.3', 'dark', FALSE);
INSERT INTO users_metadata VALUES (4, 104, '192.168.1.4', 'high-contrast', FALSE);
INSERT INTO users_metadata VALUES (5, 105, '192.168.1.5', 'light', FALSE);

INSERT INTO projects VALUES (1001, 101, 'Kernel Refactor', '2023-04-01', '2023-12-31', 1200);
INSERT INTO projects VALUES (1002, 101, 'Database Migration', '2023-05-01', '2023-08-01', 600);
INSERT INTO projects VALUES (1003, 102, 'Marketing Campaign Q3', '2023-07-01', '2023-09-30', 300);
INSERT INTO projects VALUES (1004, 104, 'Office Expansion', '2023-06-01', '2023-11-01', 450);
INSERT INTO projects VALUES (1005, 105, 'Bug Hunt Event', '2023-09-01', '2023-09-15', 80);

INSERT INTO project_members VALUES (1, 1001, 101, 'Lead Architect');
INSERT INTO project_members VALUES (2, 1001, 105, 'Developer');
INSERT INTO project_members VALUES (3, 1002, 101, 'DBA');
INSERT INTO project_members VALUES (4, 1003, 102, 'Marketing Lead');
INSERT INTO project_members VALUES (5, 1004, 104, 'Site Manager');

INSERT INTO project_tasks VALUES (1, 1001, 105, 'Setup Development Environment', TRUE, 1);
INSERT INTO project_tasks VALUES (2, 1001, 105, 'Update Linux Kernel Version', FALSE, 5);
INSERT INTO project_tasks VALUES (3, 1002, 101, 'Schema Normalization', FALSE, 4);
INSERT INTO project_tasks VALUES (4, 1003, 102, 'Create Social Media Assets', TRUE, 2);
INSERT INTO project_tasks VALUES (5, 1004, 104, 'Inspect Floor Plans', FALSE, 3);
INSERT INTO project_tasks VALUES (6, 1001, 101, 'Code Review', FALSE, 2);
INSERT INTO project_tasks VALUES (7, 1005, 105, 'Triage Reported Bugs', FALSE, 4);
INSERT INTO project_tasks VALUES (8, 1002, 101, 'Run Indexing Scripts', FALSE, 3);
INSERT INTO project_tasks VALUES (9, 1004, 104, 'Final Contractor Selection', FALSE, 5);
INSERT INTO project_tasks VALUES (10, 1003, 102, 'Schedule Ad Slots', FALSE, 2);

ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE users_registry ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER DEFAULT 1;
ALTER TABLE project_members ADD COLUMN join_date DATE DEFAULT CURRENT_DATE;

UPDATE projects SET status = 'active' WHERE project_id = 1001;
UPDATE projects SET status = 'in_progress' WHERE project_id = 1002;
UPDATE users_registry SET contact_number = '555-0101' WHERE user_id = 101;
UPDATE users_registry SET contact_number = '555-0102' WHERE user_id = 102;
UPDATE users_registry SET contact_number = '555-0103' WHERE user_id = 103;
UPDATE users_registry SET contact_number = '555-0104' WHERE user_id = 104;
UPDATE users_registry SET contact_number = '555-0105' WHERE user_id = 105;
UPDATE departments SET contact_email = 'eng@company.com' WHERE dept_id = 1;
UPDATE departments SET contact_email = 'res@company.com' WHERE dept_id = 2;
UPDATE departments SET contact_email = 'hr@company.com' WHERE dept_id = 3;
UPDATE departments SET contact_email = 'sales@company.com' WHERE dept_id = 4;
UPDATE departments SET contact_email = 'mkt@company.com' WHERE dept_id = 5;

UPDATE project_tasks SET priority_rank = 1 WHERE task_id = 1;
UPDATE project_tasks SET priority_rank = 3 WHERE task_id = 2;
UPDATE project_tasks SET priority_rank = 2 WHERE task_id = 3;
UPDATE project_tasks SET priority_rank = 1 WHERE task_id = 4;
UPDATE project_tasks SET priority_rank = 2 WHERE task_id = 5;
UPDATE project_tasks SET priority_rank = 3 WHERE task_id = 6;
UPDATE project_tasks SET priority_rank = 1 WHERE task_id = 7;
UPDATE project_tasks SET priority_rank = 2 WHERE task_id = 8;
UPDATE project_tasks SET priority_rank = 3 WHERE task_id = 9;
UPDATE project_tasks SET priority_rank = 1 WHERE task_id = 10;