DROP TABLE IF EXISTS project_memberships;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS reporting_user;

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    user_metadata TEXT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    owner_id INTEGER REFERENCES users(user_id),
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_user_id INTEGER REFERENCES users(user_id),
    task_name VARCHAR(500) NOT NULL,
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE project_memberships (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;

GRANT SELECT, INSERT, UPDATE, DELETE ON users TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_memberships TO application_user;
GRANT SELECT ON users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_memberships TO reporting_user;

INSERT INTO users (username, email, department) VALUES ('admin_user', 'admin@example.com', 'IT');
INSERT INTO users (username, email, department) VALUES ('dev_one', 'dev1@example.com', 'Engineering');
INSERT INTO users (username, email, department) VALUES ('dev_two', 'dev2@example.com', 'Engineering');

INSERT INTO projects (owner_id, project_name, status, budget) VALUES (1, 'Infrastructure Upgrade', 'active', 50000.00);
INSERT INTO projects (owner_id, project_name, status, budget) VALUES (1, 'Database Migration', 'active', 25000.00);

INSERT INTO project_tasks (project_id, assigned_user_id, task_name, priority) VALUES (1, 2, 'Server Setup', 1);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, priority) VALUES (1, 3, 'Network Config', 2);
INSERT INTO project_tasks (project_id, assigned_user_id, task_name, priority) VALUES (2, 2, 'Data Cleaning', 1);

INSERT INTO project_memberships (project_id, user_id, role_name) VALUES (1, 2, 'Lead Developer');
INSERT INTO project_memberships (project_id, user_id, role_name) VALUES (1, 3, 'Backend Engineer');

INSERT INTO users (username, email, department) VALUES ('user_4', 'u4@test.com', 'Sales');
INSERT INTO users (username, email, department) VALUES ('user_5', 'u5@test.com', 'Sales');
INSERT INTO users (username, email, department) VALUES ('user_6', 'u6@test.com', 'Marketing');
INSERT INTO users (username, email, department) VALUES ('user_7', 'u7@test.com', 'Marketing');
INSERT INTO users (username, email, department) VALUES ('user_8', 'u8@test.com', 'HR');

INSERT INTO projects (owner_id, project_name, status) VALUES (2, 'Marketing Campaign A', 'planned');
INSERT INTO projects (owner_id, project_name, status) VALUES (3, 'Sales Outreach', 'active');

INSERT INTO project_tasks (project_id, assigned_user_id, task_name) VALUES (3, 6, 'Ad Copywriting');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name) VALUES (3, 7, 'Email Blast');
INSERT INTO project_tasks (project_id, assigned_user_id, task_name) VALUES (4, 4, 'Lead Qualification');

INSERT INTO project_memberships (project_id, user_id, role_name) VALUES (2, 3, 'Lead');
INSERT INTO project_memberships (project_id, user_id, role_name) VALUES (3, 6, 'Lead');
INSERT INTO project_memberships (project_id, user_id, role_name) VALUES (4, 4, 'Owner');

UPDATE users SET account_balance = 1000.00 WHERE username = 'dev_one';
UPDATE projects SET progress_percentage = 25 WHERE project_name = 'Infrastructure Upgrade';

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(255),
    performed_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100)
);

INSERT INTO audit_logs (event_name, affected_table) VALUES ('INITIALIZATION', 'users');
INSERT INTO audit_logs (event_name, affected_table) VALUES ('INITIALIZATION', 'projects');
INSERT INTO audit_logs (event_name, affected_table) VALUES ('INITIALIZATION', 'tasks');

ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN description TEXT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);

CREATE TABLE system_settings (
    key VARCHAR(50) PRIMARY KEY,
    value VARCHAR(255)
);

INSERT INTO system_settings (key, value) VALUES ('maintenance_mode', 'false');
INSERT INTO system_settings (key, value) VALUES ('version', '1.0.0');

GRANT ALL PRIVILEGES ON TABLE audit_logs TO application_user;
GRANT SELECT ON TABLE audit_logs TO reporting_user;

CREATE TABLE category_list (
    cat_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100)
);

INSERT INTO category_list (category_name) VALUES ('General');
INSERT INTO category_list (category_name) VALUES ('Emergency');
INSERT INTO category_list (category_name) VALUES ('Internal');

ALTER TABLE projects ADD COLUMN category_id INTEGER REFERENCES category_list(cat_id);

CREATE TABLE comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT
);

INSERT INTO comments (task_id, user_id, content) VALUES (1, 2, 'Started working on this.');
INSERT INTO comments (task_id, user_id, content) VALUES (3, 2, 'Cleaning data now.');

ALTER TABLE users ADD COLUMN middle_name VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;