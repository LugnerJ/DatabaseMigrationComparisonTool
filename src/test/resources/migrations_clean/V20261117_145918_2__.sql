DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_editor;

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_editor WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'member'
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE project_tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    deadline TIMESTAMP
);

CREATE TABLE project_members (
    member_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin;
GRANT SELECT, INSERT, UPDATE ON TABLE projects, project_tasks, project_members TO app_editor;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO users (user_id, username, email, dept_id, is_active, role) VALUES (1, 'alice_eng', 'alice@company.com', 1, TRUE, 'lead');
INSERT INTO users (user_id, username, email, dept_id, is_active, role) VALUES (2, 'bob_mkt', 'bob@company.com', 2, TRUE, 'staff');
INSERT INTO projects (project_id, title, description, start_date, manager_id) VALUES (101, 'Cloud Migration', 'Migrate infrastructure to cloud', '2023-01-01', 1);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, status, deadline) VALUES (1, 101, 'Audit Inventory', 1, 'In Progress', '2023-12-31 23:59:59');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, status, deadline) VALUES (2, 101, 'Setup VPC', 1, 'Pending', '2023-12-31 23:59:59');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, status, deadline) VALUES (3, 101, 'Migrate DB', 2, 'Pending', '2023-12-31 23:59:59');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, status, deadline) VALUES (4, 101, 'Run Tests', 3, 'Pending', '2023-12-31 23:59:59');
INSERT INTO project_tasks (task_id, project_id, task_name, priority, status, deadline) VALUES (5, 101, 'Cutover', 1, 'Pending', '2023-12-31 23:59:59');
INSERT INTO project_members (member_id, project_id, user_id, assigned_role) VALUES (1, 101, 1, 'Project Lead');
INSERT INTO project_members (member_id, project_id, user_id, assigned_role) VALUES (2, 101, 2, 'Contributor');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN login_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN assigned_user_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER REFERENCES project_tasks(task_id);

INSERT INTO users (user_id, username, email, dept_id, is_active, role) VALUES (3, 'charlie_ops', 'charlie@company.com', 1, TRUE, 'staff');
INSERT INTO users (user_id, username, email, dept_id, is_active, role) VALUES (4, 'dave_hr', 'dave@company.com', 2, TRUE, 'admin');
INSERT INTO users (user_id, username, email, dept_id, is_active, role) VALUES (5, 'eve_dev', 'eve@company.com', 1, TRUE, 'staff');
INSERT INTO projects (project_id, title, description, manager_id, progress_percentage, confidential, budget_estimate) VALUES (102, 'HR Portal', 'New employee portal', 4, 10, FALSE, 100000.00);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, status, estimated_hours) VALUES (6, 102, 'Requirement Gathering', 1, 'Done', 40);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, status, estimated_hours) VALUES (7, 102, 'Design UI', 2, 'In Progress', 80);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, status, estimated_hours) VALUES (8, 102, 'Write Backend', 1, 'Pending', 120);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, status, estimated_hours) VALUES (9, 102, 'Security Review', 1, 'Pending', 20);
INSERT INTO project_tasks (task_id, project_id, task_name, priority, status, estimated_hours) VALUES (10, 102, 'Final Deployment', 1, 'Pending', 10);
INSERT INTO project_members (member_id, project_id, user_id, assigned_role) VALUES (3, 102, 3, 'Backend Dev');
INSERT INTO project_members (member_id, project_id, user_id, assigned_role) VALUES (4, 102, 5, 'Frontend Dev');