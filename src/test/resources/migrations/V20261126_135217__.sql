DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS intern_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(50),
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE team_members (
    member_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    role_level INTEGER,
    joined_date DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    deadline DATE,
    priority INTEGER,
    status VARCHAR(20),
    description TEXT
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255),
    estimated_hours INTEGER,
    completed_at TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_body TEXT,
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER intern_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON users TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT ON tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON tasks TO intern_user;

INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'Design', 200000.00, 'Building B');
INSERT INTO departments (department_id, name, budget, location) VALUES (3, 'HR', 150000.00, 'Building C');
INSERT INTO departments (department_id, name, budget, location) VALUES (4, 'Sales', 300000.00, 'Building D');
INSERT INTO departments (department_id, name, budget, location) VALUES (5, 'Marketing', 250000.00, 'Building E');

INSERT INTO users (user_id, username, email, department_id, bio) VALUES (1, 'admin_user', 'admin@corp.com', 1, 'Chief Technical Officer');
INSERT INTO users (user_id, username, email, department_id, bio) VALUES (2, 'dev_lead', 'lead@corp.com', 1, 'Senior Developer');
INSERT INTO users (user_id, username, email, department_id, bio) VALUES (3, 'designer_one', 'design@corp.com', 2, 'Lead UI/UX Designer');
INSERT INTO users (user_id, username, email, department_id, bio) VALUES (4, 'hr_manager', 'hr@corp.com', 3, 'HR Operations');
INSERT INTO users (user_id, username, email, department_id, bio) VALUES (5, 'intern_doe', 'intern@corp.com', 3, 'Summer Intern');

INSERT INTO projects (project_id, project_name, start_date, deadline, priority, status) VALUES (1, 'Database Migration', '2023-01-01', '2023-12-31', 1, 'Active');
INSERT INTO projects (project_id, project_name, start_date, deadline, priority, status) VALUES (2, 'UI Refactoring', '2023-02-01', '2023-11-01', 2, 'Planned');
INSERT INTO projects (project_id, project_name, start_date, deadline, priority, status) VALUES (3, 'Employee Portal', '2023-03-01', '2023-09-01', 3, 'Active');

INSERT INTO tasks (task_id, project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 2, 'Setup Schema', 40);
INSERT INTO tasks (task_id, project_id, assigned_to, title, estimated_hours) VALUES (2, 1, 2, 'Write Migrations', 80);
INSERT INTO tasks (task_id, project_id, assigned_to, title, estimated_hours) VALUES (3, 2, 3, 'Create Style Guide', 20);
INSERT INTO tasks (task_id, project_id, assigned_to, title, estimated_hours) VALUES (4, 3, 5, 'Documentation Update', 10);

INSERT INTO task_comments (comment_id, task_id, user_id, comment_body) VALUES (1, 1, 1, 'Please ensure standard naming conventions.');
INSERT INTO task_comments (comment_id, task_id, user_id, comment_body) VALUES (2, 1, 2, 'Schema is ready for review.');
INSERT INTO task_comments (comment_id, task_id, user_id, comment_body) VALUES (3, 3, 3, 'Style guide is 50 percent complete.');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE users ADD COLUMN office_room VARCHAR(10);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN sponsor_id INTEGER;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN objective TEXT;
ALTER TABLE users ADD COLUMN social_security_hash VARCHAR(64);
ALTER TABLE users ADD COLUMN preference_theme VARCHAR(10);
ALTER TABLE users ADD COLUMN notification_email BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN remote_work_eligibility BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN testing_required BOOLEAN DEFAULT TRUE;
ALTER TABLE tasks ADD COLUMN time_spent_total INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN architecture_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN parent_department_id INTEGER;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN access_code VARCHAR(5);
ALTER TABLE team_members ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE team_members ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE team_members ADD COLUMN vacation_days_accrued INTEGER;
ALTER TABLE team_members ADD COLUMN mentor_id INTEGER;
ALTER TABLE team_members ADD COLUMN last_performance_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN is_deleted BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN role_description VARCHAR(255);
ALTER TABLE project_assignments ADD COLUMN billable_hours BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN approval_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN manager_approved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN project_lead_id INTEGER;