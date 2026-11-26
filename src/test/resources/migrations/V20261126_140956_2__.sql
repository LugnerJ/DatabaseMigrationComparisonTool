DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(12, 2) DEFAULT 0.00,
    phone_number VARCHAR(50),
    department VARCHAR(100),
    last_login TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_admin BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users(user_id),
    title VARCHAR(500),
    task_description TEXT,
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    status VARCHAR(50),
    task_type VARCHAR(100),
    is_completed BOOLEAN DEFAULT FALSE
);
INSERT INTO users (username, email, phone_number, department) VALUES ('admin_user', 'admin@corp.com', '123456789', 'IT');
INSERT INTO users (username, email, phone_number, department) VALUES ('dev_user', 'dev@corp.com', '987654321', 'Development');
INSERT INTO projects (project_name, budget, status, description) VALUES ('Infrastructure Upgrade', 50000.00, 'In Progress', 'Upgrade internal network and hardware');
INSERT INTO projects (project_name, budget, status, description) VALUES ('Customer Portal', 125000.00, 'Planned', 'New web interface for client access');
INSERT INTO project_members (project_id, user_id, role, is_admin) VALUES (1, 1, 'Manager', TRUE);
INSERT INTO project_members (project_id, user_id, role, is_admin) VALUES (1, 2, 'Developer', FALSE);
INSERT INTO project_tasks (project_id, assignee_id, title, status, estimated_hours) VALUES (1, 2, 'Configure Switches', 'In Progress', 20);
INSERT INTO project_tasks (project_id, assignee_id, title, status, estimated_hours) VALUES (1, 2, 'Update Firewalls', 'Pending', 15);
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_user;
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE users ADD COLUMN subscription_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE users RENAME COLUMN account_balance TO ledger_balance;
ALTER TABLE project_tasks RENAME COLUMN actual_hours TO logged_hours;
INSERT INTO users (username, email, phone_number, department) VALUES ('tester_user', 'test@corp.com', '555123456', 'QA');
INSERT INTO projects (project_name, budget, status, description) VALUES ('Legacy Migration', 75000.00, 'Design', 'Move data from old mainframe');
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (2, 'Design Database Schema', 'Completed', 40);
INSERT INTO project_tasks (project_id, title, status, estimated_hours) VALUES (3, 'Review Requirements', 'Pending', 10);
UPDATE users SET subscription_level = 'Gold' WHERE username = 'admin_user';
UPDATE projects SET is_public = TRUE WHERE status = 'Planned';
UPDATE project_tasks SET priority_level = 1 WHERE title = 'Configure Switches';
UPDATE project_tasks SET priority_level = 2 WHERE title = 'Update Firewalls';
ALTER TABLE users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE projects ADD COLUMN kpi_goal NUMERIC(10, 2);
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN last_updated_by INTEGER;
INSERT INTO users (username, email) VALUES ('guest', 'guest@external.com');
UPDATE users SET login_attempts = 0;
UPDATE project_tasks SET is_archived = FALSE;
UPDATE projects SET kpi_goal = 100.00;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_members ALTER COLUMN role SET NOT NULL;