DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_app;
DROP USER IF EXISTS developer_app;

CREATE USER project_manager_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_app WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(200) NOT NULL,
    due_date DATE NOT NULL,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER,
    status VARCHAR(50) DEFAULT 'todo'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_app;
GRANT SELECT, UPDATE ON project_tasks TO developer_app;
GRANT SELECT ON projects TO developer_app;

INSERT INTO users (username, email, role) VALUES ('admin_user', 'admin@corp.com', 'admin');
INSERT INTO users (username, email, role) VALUES ('dev_user', 'dev@corp.com', 'developer');

INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Alpha Project', '2023-01-01', 50000.00, 'active');
INSERT INTO projects (project_name, start_date, budget, status) VALUES ('Beta Project', '2023-06-01', 75000.00, 'planned');

INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Requirement Analysis', '2023-02-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (1, 'Design Phase', '2023-03-01');
INSERT INTO project_milestones (project_id, title, due_date) VALUES (2, 'Infrastructure Setup', '2023-07-01');

INSERT INTO project_tasks (milestone_id, title, description, priority, estimated_hours, status) VALUES (1, 'Define Scope', 'Document business requirements', 1, 20, 'done');
INSERT INTO project_tasks (milestone_id, title, description, priority, estimated_hours, status) VALUES (1, 'Stakeholder Meeting', 'Sync with stakeholders', 2, 5, 'in_progress');
INSERT INTO project_tasks (milestone_id, title, description, priority, estimated_hours, status) VALUES (2, 'Architecture Design', 'High level design', 1, 40, 'todo');
INSERT INTO project_tasks (milestone_id, title, description, priority, estimated_hours, status) VALUES (3, 'Cloud Config', 'Setup environment', 1, 10, 'todo');

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial task completed.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Still gathering requirements.');

INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 1, 'Project Manager');
INSERT INTO project_assignments (project_id, user_id, role_in_project) VALUES (1, 2, 'Lead Developer');

ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_milestones ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN department VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN complexity_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN status_label VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN assigned_user_id INTEGER;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE projects ADD COLUMN tags VARCHAR(255);
ALTER TABLE users ADD COLUMN bio TEXT;
ALTER TABLE project_milestones ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN deadline DATE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE projects ADD COLUMN currency_code VARCHAR(3);
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN owner_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN review_required BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE project_milestones ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN blocked_by_task_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
ALTER TABLE projects ADD COLUMN website_url VARCHAR(500);
ALTER TABLE users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN version_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN effort_actual INTEGER;
ALTER TABLE task_comments ADD COLUMN edited_at TIMESTAMP;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE users ADD COLUMN hire_date DATE;
ALTER TABLE project_milestones ADD COLUMN documentation_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN quality_gate_passed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN temporary_access BOOLEAN DEFAULT FALSE;