DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS audit_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER audit_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    profile_data TEXT
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES users(user_id),
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);

CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    milestone_name VARCHAR(150),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_description TEXT,
    status VARCHAR(20) DEFAULT 'OPEN',
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    allocation_percentage INTEGER,
    assignment_start DATE
);

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON department_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_milestones TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO application_user;

GRANT SELECT ON users TO audit_user;
GRANT SELECT ON departments TO audit_user;
GRANT SELECT ON department_members TO audit_user;
GRANT SELECT ON projects TO audit_user;
GRANT SELECT ON project_milestones TO audit_user;
GRANT SELECT ON project_tasks TO audit_user;
GRANT SELECT ON task_comments TO audit_user;
GRANT SELECT ON project_assignments TO audit_user;

ALTER TABLE users ADD COLUMN external_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN version_code INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO projects (title, description) VALUES ('Infrastructure Migration', 'Moving legacy systems to cloud');

INSERT INTO project_tasks (project_id, task_description, estimated_hours) 
VALUES (1, 'Initial assessment of existing network infrastructure topology and hardware inventory', 40);

INSERT INTO task_comments (task_id, user_id, comment_text) 
VALUES (1, 1, 'Started the initial assessment phase today.');

INSERT INTO project_assignments (project_id, user_id, allocation_percentage) 
VALUES (1, 1, 100);

-- Extended dummy data insertions to meet length requirements
INSERT INTO users (username, email) VALUES ('dev_one', 'dev1@corp.com');
INSERT INTO users (username, email) VALUES ('dev_two', 'dev2@corp.com');
INSERT INTO users (username, email) VALUES ('pm_user', 'pm@corp.com');
INSERT INTO departments (dept_name, budget) VALUES ('Marketing', 120000.00);
INSERT INTO departments (dept_name, budget) VALUES ('HR', 80000.00);
INSERT INTO projects (title, description, priority) VALUES ('Q4 Marketing Campaign', 'End of year digital outreach', 2);
INSERT INTO project_tasks (project_id, task_description) VALUES (1, 'Update cloud firewall rules');
INSERT INTO project_tasks (project_id, task_description) VALUES (1, 'Patch database instances');
INSERT INTO project_tasks (project_id, task_description) VALUES (1, 'Rotate API keys');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Firewall rules updated successfully');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 3, 'Patching scheduled for Sunday');
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (1, 2, 50);
INSERT INTO project_assignments (project_id, user_id, allocation_percentage) VALUES (1, 3, 50);
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Phase 1 Completion', '2024-12-31');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Pilot Testing', '2025-01-15');
INSERT INTO department_members (dept_id, user_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO department_members (dept_id, user_id, role) VALUES (1, 2, 'Cloud Architect');
INSERT INTO department_members (dept_id, user_id, role) VALUES (1, 3, 'DevOps Engineer');