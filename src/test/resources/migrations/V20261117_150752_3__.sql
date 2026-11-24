DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS status_lookup;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    internal_code VARCHAR(20) UNIQUE,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    last_login TIMESTAMP
);

CREATE TABLE status_lookup (
    status_id INTEGER PRIMARY KEY,
    status_label VARCHAR(50),
    description TEXT
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority INTEGER DEFAULT 0,
    technical_details TEXT
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_user_id INTEGER REFERENCES users(id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    status_id INTEGER REFERENCES status_lookup(status_id),
    estimated_hours INTEGER,
    actual_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assignment_type VARCHAR(50),
    allocated_percentage INTEGER
);

CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT ON users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;

INSERT INTO status_lookup (status_id, status_label, description) VALUES (1, 'TODO', 'Tasks not yet started');
INSERT INTO status_lookup (status_id, status_label, description) VALUES (2, 'IN_PROGRESS', 'Tasks currently being processed');
INSERT INTO status_lookup (status_id, status_label, description) VALUES (3, 'COMPLETED', 'Finished tasks');
INSERT INTO status_lookup (status_id, status_label, description) VALUES (4, 'BLOCKED', 'Tasks waiting for external input');

INSERT INTO departments (name, internal_code, budget_limit) VALUES ('Engineering', 'ENG-01', 500000.00);
INSERT INTO departments (name, internal_code, budget_limit) VALUES ('Human Resources', 'HR-01', 150000.00);
INSERT INTO departments (name, internal_code, budget_limit) VALUES ('Research', 'RND-01', 750000.00);

INSERT INTO users (username, email, department_id, role_level) VALUES ('admin_user', 'admin@corp.com', 1, 10);
INSERT INTO users (username, email, department_id, role_level) VALUES ('dev_one', 'dev1@corp.com', 1, 5);
INSERT INTO users (username, email, department_id, role_level) VALUES ('hr_lead', 'hr@corp.com', 2, 5);

INSERT INTO projects (project_name, department_id, priority, technical_details) VALUES ('Cloud Migration', 1, 1, 'Migrating on-prem to cloud infrastructure');
INSERT INTO projects (project_name, department_id, priority, technical_details) VALUES ('Annual Audit', 2, 2, 'HR compliance audit for the fiscal year');
INSERT INTO projects (project_name, department_id, priority, technical_details) VALUES ('Quantum Research', 3, 3, 'Advanced study in particle physics');

INSERT INTO tasks (project_id, assigned_user_id, task_name, status_id, estimated_hours) VALUES (1, 2, 'Set up IAM roles', 2, 40);
INSERT INTO tasks (project_id, assigned_user_id, task_name, status_id, estimated_hours) VALUES (1, 2, 'Design database schema', 1, 80);
INSERT INTO tasks (project_id, assigned_user_id, task_name, status_id, estimated_hours) VALUES (2, 3, 'Collect employee forms', 2, 120);

ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'LOW';
ALTER TABLE users ADD COLUMN hire_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100) DEFAULT 'Headquarters';
ALTER TABLE tasks ADD COLUMN dependencies_list TEXT;
ALTER TABLE projects ADD COLUMN budget_spent NUMERIC(15, 2) DEFAULT 0.00;
ALTER TABLE users ADD COLUMN job_title VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN stakeholder_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN verification_token VARCHAR(64);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE status_lookup ADD COLUMN internal_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE DEFAULT CURRENT_DATE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN completion_percentage NUMERIC(5, 2) DEFAULT 0.00;
ALTER TABLE tasks ADD COLUMN created_by INTEGER REFERENCES users(id);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES users(id);
ALTER TABLE users ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN deployment_env VARCHAR(20) DEFAULT 'PROD';
ALTER TABLE tasks ADD COLUMN archived_date TIMESTAMP;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN mailing_address TEXT;
ALTER TABLE users ADD COLUMN profile_summary TEXT;
ALTER TABLE projects ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE tasks ADD COLUMN attachment_path VARCHAR(1024);
ALTER TABLE task_comments ADD COLUMN flagged_as_spam BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE users ADD COLUMN preferences_json TEXT;