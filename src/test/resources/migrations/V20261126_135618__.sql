DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_ro;
DROP USER IF EXISTS app_user_rw;

CREATE USER app_user_ro WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_rw WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    failed_login_attempts INTEGER DEFAULT 0,
    department VARCHAR(100),
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    project_lead_id INTEGER REFERENCES users(user_id),
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority VARCHAR(20),
    status VARCHAR(20) DEFAULT 'open'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_flagged BOOLEAN DEFAULT FALSE
);

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_ro;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_rw;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_rw;

INSERT INTO users (username, email, department, job_title) VALUES ('admin', 'admin@corp.com', 'IT', 'Administrator');
INSERT INTO users (username, email, department, job_title) VALUES ('alice', 'alice@corp.com', 'Engineering', 'Developer');
INSERT INTO users (username, email, department, job_title) VALUES ('bob', 'bob@corp.com', 'Product', 'Manager');

INSERT INTO projects (project_name, budget, project_lead_id, status) VALUES ('Cloud Migration', 50000.00, 1, 'active');
INSERT INTO projects (project_name, budget, project_lead_id, status) VALUES ('UI Refresh', 20000.00, 2, 'planned');

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, status) VALUES (1, 'Setup Terraform', 2, 40, 'in-progress');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, status) VALUES (1, 'Configure Networking', 2, 20, 'open');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Ensure security groups are locked down.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Will implement minimum access policies.');

INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Owner');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead Developer');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_projects_status ON projects(status);
CREATE INDEX idx_tasks_project_id ON project_tasks(project_id);
CREATE INDEX idx_tasks_assigned_to ON project_tasks(assigned_to);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    project_id INTEGER REFERENCES projects(project_id),
    allocated_percentage INTEGER DEFAULT 100,
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

CREATE INDEX idx_project_assignments_user_id ON project_assignments(user_id);
CREATE INDEX idx_project_assignments_project_id ON project_assignments(project_id);

UPDATE users SET department = 'Management' WHERE username = 'admin';
UPDATE project_tasks SET status = 'completed' WHERE task_id = 1;

GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO app_user_rw;

INSERT INTO project_assignments (user_id, project_id, allocated_percentage, notes) VALUES (2, 1, 100, 'Full time migration');
INSERT INTO project_assignments (user_id, project_id, allocated_percentage, notes) VALUES (3, 2, 50, 'Part time support');

CREATE TABLE audit_log (
    log_id SERIAL PRIMARY KEY,
    event_name VARCHAR(100),
    table_name VARCHAR(100),
    occurred_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    db_user VARCHAR(100)
);

INSERT INTO audit_log (event_name, table_name) VALUES ('MIGRATION_COMPLETE', 'ALL');

ANALYZE users;
ANALYZE projects;
ANALYZE project_tasks;
ANALYZE project_members;
ANALYZE project_assignments;
ANALYZE task_comments;
ANALYZE audit_log;