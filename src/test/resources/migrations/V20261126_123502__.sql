DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_admin;
DROP ROLE IF EXISTS app_viewer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    owner_id INTEGER REFERENCES users(id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES users(id),
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE app_admin WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_viewer WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO app_admin;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO app_admin;

GRANT SELECT ON departments TO app_viewer;
GRANT SELECT ON users TO app_viewer;
GRANT SELECT ON projects TO app_viewer;
GRANT SELECT ON project_members TO app_viewer;
GRANT SELECT ON project_tasks TO app_viewer;
GRANT SELECT ON task_comments TO app_viewer;

INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Sales', 'SAL');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');

INSERT INTO users (username, email, password_hash, department_id) VALUES ('admin_user', 'admin@example.com', 'hash1', 1);
INSERT INTO users (username, email, password_hash, department_id) VALUES ('dev_one', 'dev1@example.com', 'hash2', 1);
INSERT INTO users (username, email, password_hash, department_id) VALUES ('sales_lead', 'sales@example.com', 'hash3', 2);

INSERT INTO projects (name, owner_id, budget, status, description) VALUES ('Cloud Migration', 1, 50000.00, 'active', 'Migration to AWS');
INSERT INTO projects (name, owner_id, budget, status, description) VALUES ('Q4 Campaign', 3, 20000.00, 'planning', 'Holiday sales event');

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Setup VPC', 1, 'in_progress');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (1, 2, 'Configure RDS', 2, 'pending');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Make sure to use private subnets');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Will do');

ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE projects ADD COLUMN progress INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN location VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN modified_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;

INSERT INTO departments (name, code) VALUES ('Legal', 'LEG');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Support', 'SUP');
INSERT INTO departments (name, code) VALUES ('Product', 'PRD');
INSERT INTO departments (name, code) VALUES ('Design', 'DES');

INSERT INTO users (username, email, password_hash, department_id) VALUES ('legal_staff', 'legal@example.com', 'hash4', 6);
INSERT INTO users (username, email, password_hash, department_id) VALUES ('finance_lead', 'finance@example.com', 'hash5', 7);
INSERT INTO users (username, email, password_hash, department_id) VALUES ('support_rep', 'support@example.com', 'hash6', 8);
INSERT INTO users (username, email, password_hash, department_id) VALUES ('prod_mgr', 'prod@example.com', 'hash7', 9);
INSERT INTO users (username, email, password_hash, department_id) VALUES ('ux_designer', 'design@example.com', 'hash8', 10);

INSERT INTO projects (name, owner_id, budget, status, description) VALUES ('Security Audit', 4, 15000.00, 'active', 'Compliance check');
INSERT INTO projects (name, owner_id, budget, status, description) VALUES ('Budget Review', 5, 5000.00, 'pending', 'Q4 audit');

INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (3, 4, 'Gather logs', 1, 'in_progress');
INSERT INTO project_tasks (project_id, assigned_to, title, priority, status) VALUES (4, 5, 'Review expenses', 1, 'pending');

INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 4, 'Initial logs exported');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 5, 'Waiting for invoices');

ALTER TABLE users ADD COLUMN phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(20);