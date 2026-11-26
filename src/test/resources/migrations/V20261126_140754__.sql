DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS app_admin;
DROP USER IF EXISTS app_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255)
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hired_date DATE DEFAULT CURRENT_DATE,
    role VARCHAR(50) DEFAULT 'employee',
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    priority INTEGER DEFAULT 0,
    status VARCHAR(50) DEFAULT 'planning'
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INTEGER REFERENCES users(id),
    estimated_hours NUMERIC(10, 2)
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100)
);

CREATE USER app_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT ALL PRIVILEGES ON TABLE departments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE users TO app_admin;
GRANT ALL PRIVILEGES ON TABLE projects TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_tasks TO app_admin;
GRANT ALL PRIVILEGES ON TABLE task_comments TO app_admin;
GRANT ALL PRIVILEGES ON TABLE project_assignments TO app_admin;

GRANT SELECT, INSERT, UPDATE ON TABLE projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON TABLE project_tasks TO app_user;
GRANT SELECT, INSERT ON TABLE task_comments TO app_user;
GRANT SELECT ON TABLE users TO app_user;
GRANT SELECT ON TABLE departments TO app_user;

INSERT INTO departments (name, budget, manager_name) VALUES ('Engineering', 500000.00, 'Alice');
INSERT INTO departments (name, budget, manager_name) VALUES ('Human Resources', 100000.00, 'Bob');
INSERT INTO departments (name, budget, manager_name) VALUES ('Marketing', 250000.00, 'Charlie');
INSERT INTO departments (name, budget, manager_name) VALUES ('Sales', 300000.00, 'David');
INSERT INTO departments (name, budget, manager_name) VALUES ('Support', 150000.00, 'Eve');

INSERT INTO users (username, email, department_id, role) VALUES ('dev_one', 'dev1@company.com', 1, 'developer');
INSERT INTO users (username, email, department_id, role) VALUES ('dev_two', 'dev2@company.com', 1, 'developer');
INSERT INTO users (username, email, department_id, role) VALUES ('hr_lead', 'hr@company.com', 2, 'manager');
INSERT INTO users (username, email, department_id, role) VALUES ('sales_rep', 'sales@company.com', 4, 'rep');
INSERT INTO users (username, email, department_id, role) VALUES ('support_rep', 'supp@company.com', 5, 'rep');

INSERT INTO projects (title, description, start_date, priority) VALUES ('Alpha', 'Migration to Cloud', '2023-01-01', 1);
INSERT INTO projects (title, description, start_date, priority) VALUES ('Beta', 'UI Overhaul', '2023-02-15', 2);
INSERT INTO projects (title, description, start_date, priority) VALUES ('Gamma', 'Database Optimization', '2023-03-10', 1);
INSERT INTO projects (title, description, start_date, priority) VALUES ('Delta', 'Security Audit', '2023-04-05', 3);
INSERT INTO projects (title, description, start_date, priority) VALUES ('Epsilon', 'Documentation', '2023-05-20', 2);

INSERT INTO project_tasks (project_id, title, due_date, assigned_to, estimated_hours) VALUES (1, 'Setup VPC', '2023-01-10 17:00:00+00', 1, 20.5);
INSERT INTO project_tasks (project_id, title, due_date, assigned_to, estimated_hours) VALUES (1, 'Configure Load Balancer', '2023-01-15 17:00:00+00', 2, 15.0);
INSERT INTO project_tasks (project_id, title, due_date, assigned_to, estimated_hours) VALUES (2, 'Review Design System', '2023-02-20 17:00:00+00', 1, 10.0);
INSERT INTO project_tasks (project_id, title, due_date, assigned_to, estimated_hours) VALUES (3, 'Index Analysis', '2023-03-15 17:00:00+00', 2, 40.0);
INSERT INTO project_tasks (project_id, title, due_date, assigned_to, estimated_hours) VALUES (4, 'Patch dependencies', '2023-04-10 17:00:00+00', 1, 5.5);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup completed.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Waiting for network approval.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Load balancer running.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Design review scheduled.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Patching in progress.');

INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 2, 'Systems Admin');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (2, 1, 'Frontend Dev');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (3, 2, 'DBA');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (4, 1, 'Security Specialist');

ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE projects ADD COLUMN owner_id INTEGER REFERENCES users(id);
ALTER TABLE projects ADD COLUMN severity_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN external_reference VARCHAR(50);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN zip_code VARCHAR(10);
ALTER TABLE users ADD COLUMN country VARCHAR(50);
ALTER TABLE users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN mission_statement TEXT;
ALTER TABLE departments ADD COLUMN is_remote_friendly BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN difficulty_level INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edit_timestamp TIMESTAMP WITH TIME ZONE;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER DEFAULT 100;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN comment TEXT;
ALTER TABLE project_assignments ADD COLUMN review_needed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN manager_approval_status VARCHAR(20) DEFAULT 'pending';