DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS task_assignments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS app_user;

CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    profile_data VARCHAR(1024),
    department VARCHAR(100),
    employment_type VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    created_by INTEGER REFERENCES users(user_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    priority INTEGER,
    estimated_hours INTEGER,
    status VARCHAR(50),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role VARCHAR(100)
);

CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    permission_level VARCHAR(50)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user;

INSERT INTO users (username, email, department, employment_type) VALUES ('admin_user', 'admin@example.com', 'IT', 'Full-time');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Alpha', 50000.00, 'In Progress');
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'Initial Database Setup', 1, 'Completed');
INSERT INTO task_assignments (task_id, user_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_memberships (project_id, user_id, permission_level) VALUES (1, 1, 'Admin');

INSERT INTO users (username, email, department, employment_type) VALUES ('dev_one', 'dev1@example.com', 'Dev', 'Full-time');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Beta', 75000.00, 'Planned');
INSERT INTO tasks (project_id, title, priority, status) VALUES (2, 'Module A Refactoring', 2, 'Pending');
INSERT INTO task_assignments (task_id, user_id, role) VALUES (2, 2, 'Developer');
INSERT INTO project_memberships (project_id, user_id, permission_level) VALUES (2, 2, 'Member');

INSERT INTO users (username, email, department, employment_type) VALUES ('manager_one', 'mgr1@example.com', 'Management', 'Full-time');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Gamma', 120000.00, 'On Hold');
INSERT INTO tasks (project_id, title, priority, status) VALUES (3, 'Architecture Review', 1, 'Open');
INSERT INTO task_assignments (task_id, user_id, role) VALUES (3, 3, 'Manager');
INSERT INTO project_memberships (project_id, user_id, permission_level) VALUES (3, 3, 'Admin');

INSERT INTO users (username, email, department, employment_type) VALUES ('tester_one', 'test1@example.com', 'QA', 'Contract');
INSERT INTO tasks (project_id, title, priority, status) VALUES (1, 'System Integration Testing', 3, 'Pending');
INSERT INTO task_assignments (task_id, user_id, role) VALUES (4, 4, 'QA Engineer');

INSERT INTO users (username, email, department, employment_type) VALUES ('analyst_one', 'ana1@example.com', 'Analytics', 'Full-time');
INSERT INTO projects (project_name, budget, status) VALUES ('Migration Delta', 45000.00, 'Active');
INSERT INTO tasks (project_id, title, priority, status) VALUES (4, 'Report Generation', 2, 'In Progress');
INSERT INTO task_assignments (task_id, user_id, role) VALUES (5, 5, 'Data Analyst');
INSERT INTO project_memberships (project_id, user_id, permission_level) VALUES (4, 5, 'Viewer');

INSERT INTO users (username, email, department, employment_type) VALUES ('support_one', 'sup1@example.com', 'Support', 'Full-time');
INSERT INTO tasks (project_id, title, priority, status) VALUES (4, 'Documentation Update', 4, 'Pending');
INSERT INTO task_assignments (task_id, user_id, role) VALUES (6, 6, 'Support Specialist');

ALTER TABLE users ALTER COLUMN username TYPE VARCHAR(300);
ALTER TABLE users ALTER COLUMN email TYPE VARCHAR(300);
ALTER TABLE projects ALTER COLUMN project_name TYPE VARCHAR(300);
ALTER TABLE tasks ALTER COLUMN title TYPE VARCHAR(600);
ALTER TABLE task_assignments ALTER COLUMN role TYPE VARCHAR(150);
ALTER TABLE project_memberships ALTER COLUMN permission_level TYPE VARCHAR(100);

-- Finalizing database state for consistency
UPDATE projects SET status = 'Archived' WHERE status = 'On Hold';
UPDATE tasks SET priority = 5 WHERE priority > 5 OR priority < 1;
UPDATE users SET is_active = FALSE WHERE email LIKE '%@example.org%';

-- End of migration file