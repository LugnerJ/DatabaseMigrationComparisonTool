DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_metadata;
DROP TABLE IF EXISTS application_users;
DROP USER IF EXISTS migration_svc;
DROP USER IF EXISTS reporting_user;

CREATE USER migration_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE users_metadata (
    metadata_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES application_users(user_id),
    department VARCHAR(100),
    job_title VARCHAR(100),
    office_location VARCHAR(100),
    preferred_language VARCHAR(10),
    timezone VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(500) NOT NULL,
    project_description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    created_by INTEGER REFERENCES application_users(user_id)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    milestone_name VARCHAR(255) NOT NULL,
    due_date DATE NOT NULL,
    completion_percentage INTEGER DEFAULT 0
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INTEGER REFERENCES project_milestones(milestone_id),
    title VARCHAR(500) NOT NULL,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES application_users(user_id),
    status VARCHAR(50) DEFAULT 'TODO'
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES projects(project_id),
    user_id INTEGER NOT NULL REFERENCES application_users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

ALTER TABLE application_users ADD COLUMN bio TEXT;
ALTER TABLE application_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE application_users ADD COLUMN department_id INTEGER;
ALTER TABLE application_users ADD COLUMN access_level INTEGER DEFAULT 1;
ALTER TABLE application_users ADD COLUMN login_attempts INTEGER DEFAULT 0;

ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'PLANNED';
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20) DEFAULT 'MEDIUM';
ALTER TABLE projects ADD COLUMN cost_center VARCHAR(50);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;

ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(10, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(10, 2);
ALTER TABLE project_tasks ADD COLUMN start_date DATE;
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);

ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score DECIMAL(5, 4);
ALTER TABLE task_comments ADD COLUMN attachments_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'PUBLIC';
ALTER TABLE task_comments ADD COLUMN interaction_type VARCHAR(20);

ALTER TABLE project_milestones ADD COLUMN progress_notes TEXT;
ALTER TABLE project_milestones ADD COLUMN review_date DATE;
ALTER TABLE project_milestones ADD COLUMN risk_level VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN owner_id INTEGER;
ALTER TABLE project_milestones ADD COLUMN version_number VARCHAR(10);

GRANT SELECT ON application_users TO reporting_user;
GRANT SELECT ON projects TO reporting_user;
GRANT SELECT ON project_tasks TO reporting_user;
GRANT SELECT ON project_milestones TO reporting_user;
GRANT SELECT ON project_assignments TO reporting_user;
GRANT SELECT, INSERT, UPDATE ON application_users TO migration_svc;
GRANT SELECT, INSERT, UPDATE ON projects TO migration_svc;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO migration_svc;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO migration_svc;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO migration_svc;
GRANT SELECT, INSERT, UPDATE ON task_comments TO migration_svc;
GRANT SELECT, INSERT, UPDATE ON users_metadata TO migration_svc;

INSERT INTO application_users (username, email) VALUES ('admin_sys', 'admin@corp.internal');
INSERT INTO projects (project_name, start_date) VALUES ('Initial Infrastructure Setup', CURRENT_DATE);
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Requirement Analysis', CURRENT_DATE + 30);
INSERT INTO project_tasks (milestone_id, title) VALUES (1, 'Design Database Schema');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial migration script generated.');
INSERT INTO users_metadata (user_id, department, job_title) VALUES (1, 'IT', 'Database Administrator');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (1, 1, 'Lead Architect');

INSERT INTO application_users (username, email) VALUES ('dev_user', 'dev@corp.internal');
INSERT INTO projects (project_name, start_date) VALUES ('Frontend Revamp', CURRENT_DATE);
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (2, 'Prototype Phase', CURRENT_DATE + 60);
INSERT INTO project_tasks (milestone_id, title) VALUES (2, 'Setup Tailwind');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Starting work on CSS components.');
INSERT INTO users_metadata (user_id, department, job_title) VALUES (2, 'Engineering', 'Frontend Dev');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (2, 2, 'Developer');

INSERT INTO application_users (username, email) VALUES ('qa_tester', 'qa@corp.internal');
INSERT INTO users_metadata (user_id, department, job_title) VALUES (3, 'QA', 'Lead Tester');
INSERT INTO projects (project_name, start_date) VALUES ('Performance Tuning', CURRENT_DATE);
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (3, 'Load Testing', CURRENT_DATE + 90);
INSERT INTO project_tasks (milestone_id, title) VALUES (3, 'Write SQL load scripts');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Preparing test vectors.');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (3, 3, 'Tester');

INSERT INTO application_users (username, email) VALUES ('hr_admin', 'hr@corp.internal');
INSERT INTO users_metadata (user_id, department, job_title) VALUES (4, 'HR', 'HR Manager');
INSERT INTO projects (project_name, start_date) VALUES ('Staffing Project', CURRENT_DATE);
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (4, 'Interviews', CURRENT_DATE + 120);
INSERT INTO project_tasks (milestone_id, title) VALUES (4, 'Screening resumes');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 4, 'Hiring new engineers.');
INSERT INTO project_assignments (project_id, user_id, role) VALUES (4, 4, 'HR Representative');