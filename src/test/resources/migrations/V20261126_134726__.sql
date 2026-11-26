DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    bio TEXT,
    location_city VARCHAR(100)
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_code VARCHAR(50) UNIQUE NOT NULL,
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority_level INTEGER,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE project_members (
    membership_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_assigned VARCHAR(50),
    assigned_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    task_summary VARCHAR(1000),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE,
    due_date DATE
);

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, project_members TO manager_role;
GRANT manager_role TO analyst_user;

INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (1, 'Engineering', 500000.00);
INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (2, 'Marketing', 250000.00);

INSERT INTO user_profiles (user_id, username, email, dept_id, bio) VALUES (101, 'john_doe', 'john@example.com', 1, 'Senior Engineer');
INSERT INTO user_profiles (user_id, username, email, dept_id, bio) VALUES (102, 'jane_smith', 'jane@example.com', 2, 'Marketing Lead');

INSERT INTO projects (project_id, project_code, title, priority_level, manager_id) VALUES (1, 'PRJ-001', 'Cloud Migration', 1, 101);
INSERT INTO projects (project_id, project_code, title, priority_level, manager_id) VALUES (2, 'PRJ-002', 'Q4 Campaign', 2, 102);

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_summary, estimated_hours, due_date) VALUES (1, 1, 101, 'Setup instances', 40, '2024-12-01');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_summary, estimated_hours, due_date) VALUES (2, 2, 102, 'Draft social copy', 10, '2024-11-15');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_summary, estimated_hours, due_date) VALUES (3, 1, 101, 'Security audit', 20, '2024-12-15');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_summary, estimated_hours, due_date) VALUES (4, 2, 102, 'Ad spend analysis', 15, '2024-11-20');

ALTER TABLE projects ADD COLUMN status_tag VARCHAR(20) DEFAULT 'OPEN';
ALTER TABLE user_profiles ADD COLUMN internal_rank INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_weight INTEGER DEFAULT 0;

INSERT INTO project_members (membership_id, project_id, user_id, role_assigned) VALUES (1, 1, 101, 'LEAD');
INSERT INTO project_members (membership_id, project_id, user_id, role_assigned) VALUES (2, 2, 102, 'MANAGER');

UPDATE project_tasks SET priority_weight = 5 WHERE estimated_hours > 30;
UPDATE project_tasks SET priority_weight = 3 WHERE estimated_hours <= 30;
UPDATE user_profiles SET internal_rank = 10 WHERE username = 'john_doe';
UPDATE user_profiles SET internal_rank = 8 WHERE username = 'jane_smith';

INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (3, 'HR', 100000.00);
INSERT INTO departments (dept_id, dept_name, budget_limit) VALUES (4, 'Sales', 300000.00);
INSERT INTO user_profiles (user_id, username, email, dept_id) VALUES (103, 'hr_manager', 'hr@example.com', 3);
INSERT INTO user_profiles (user_id, username, email, dept_id) VALUES (104, 'sales_lead', 'sales@example.com', 4);

ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN internal_notes TEXT;
ALTER TABLE projects ADD COLUMN audit_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

UPDATE departments SET contact_email = 'eng@example.com' WHERE dept_name = 'Engineering';
UPDATE departments SET contact_email = 'mkt@example.com' WHERE dept_name = 'Marketing';
UPDATE departments SET contact_email = 'hr@example.com' WHERE dept_name = 'HR';
UPDATE departments SET contact_email = 'sales@example.com' WHERE dept_name = 'Sales';

INSERT INTO project_tasks (task_id, project_id, assigned_to, task_summary) VALUES (5, 1, 101, 'Refactor legacy code');
INSERT INTO project_tasks (task_id, project_id, assigned_to, task_summary) VALUES (6, 2, 102, 'Design new landing page');

UPDATE project_tasks SET internal_notes = 'High priority' WHERE task_id = 1;
UPDATE project_tasks SET internal_notes = 'Routine' WHERE task_id = 2;
UPDATE project_tasks SET internal_notes = 'Urgent' WHERE task_id = 3;
UPDATE project_tasks SET internal_notes = 'Review with team' WHERE task_id = 4;
UPDATE project_tasks SET internal_notes = 'Clean up tech debt' WHERE task_id = 5;
UPDATE project_tasks SET internal_notes = 'Creative phase' WHERE task_id = 6;

GRANT SELECT ON departments TO manager_role;
GRANT SELECT ON user_profiles TO manager_role;

-- End of migration script sequence successfully completed.