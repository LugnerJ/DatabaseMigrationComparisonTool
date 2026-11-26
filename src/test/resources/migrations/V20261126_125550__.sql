DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS application_user;
DROP USER IF EXISTS read_only_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    access_level VARCHAR(50) DEFAULT 'viewer'
);

CREATE TABLE audit_logs (
    id SERIAL PRIMARY KEY,
    action_name VARCHAR(255),
    performed_by VARCHAR(255),
    table_name VARCHAR(100),
    occurred_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO application_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_user;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Research', 'RND');

INSERT INTO users (username, email, department_id) VALUES ('alice_dev', 'alice@company.com', 1);
INSERT INTO users (username, email, department_id) VALUES ('bob_mark', 'bob@company.com', 2);
INSERT INTO users (username, email, department_id) VALUES ('charlie_fin', 'charlie@company.com', 3);
INSERT INTO users (username, email, department_id) VALUES ('diana_hr', 'diana@company.com', 4);
INSERT INTO users (username, email, department_id) VALUES ('evan_rnd', 'evan@company.com', 5);

INSERT INTO projects (title, description, budget) VALUES ('Cloud Migration', 'Moving infra to AWS', 50000.00);
INSERT INTO projects (title, description, budget) VALUES ('New Product Launch', 'Market research for product X', 25000.00);
INSERT INTO projects (title, description, budget) VALUES ('Budget Audit', 'Q4 financial reporting', 10000.00);
INSERT INTO projects (title, description, budget) VALUES ('Employee Portal', 'Internal tool updates', 15000.00);
INSERT INTO projects (title, description, budget) VALUES ('Deep Learning RND', 'Experimental AI analysis', 75000.00);

INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (1, 1, 'Setup VPC', 5);
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (1, 1, 'Deploy DB', 4);
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (2, 2, 'Design Banners', 3);
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (3, 3, 'Collect Receipts', 2);
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (4, 4, 'Update Policy', 1);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'VPC configured successfully');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'Database schema applied');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 2, 'First drafts sent to printer');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 3, 'Audit incomplete - missing records');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 4, 'Compliance check pending');

INSERT INTO project_assignments (project_id, user_id, access_level) VALUES (1, 1, 'admin');
INSERT INTO project_assignments (project_id, user_id, access_level) VALUES (2, 2, 'admin');
INSERT INTO project_assignments (project_id, user_id, access_level) VALUES (3, 3, 'admin');
INSERT INTO project_assignments (project_id, user_id, access_level) VALUES (4, 4, 'admin');
INSERT INTO project_assignments (project_id, user_id, access_level) VALUES (5, 5, 'admin');

INSERT INTO audit_logs (action_name, performed_by, table_name) VALUES ('INSERT', 'admin', 'departments');
INSERT INTO audit_logs (action_name, performed_by, table_name) VALUES ('INSERT', 'admin', 'users');
INSERT INTO audit_logs (action_name, performed_by, table_name) VALUES ('INSERT', 'admin', 'projects');
INSERT INTO audit_logs (action_name, performed_by, table_name) VALUES ('INSERT', 'admin', 'tasks');
INSERT INTO audit_logs (action_name, performed_by, table_name) VALUES ('INSERT', 'admin', 'task_comments');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'planned';
ALTER TABLE tasks ADD COLUMN complexity INTEGER DEFAULT 1;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE team_members ADD COLUMN office_location VARCHAR(100);