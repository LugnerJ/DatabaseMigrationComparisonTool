DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_teams;
DROP TABLE IF EXISTS application_projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS application_users;
DROP TABLE IF EXISTS audit_logs;
DROP USER IF EXISTS service_app_user;
CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE application_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0,
    user_role VARCHAR(50) DEFAULT 'member'
);
CREATE TABLE application_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    project_description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_level INTEGER,
    created_by INTEGER REFERENCES application_users(user_id)
);
CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    member_name VARCHAR(255) NOT NULL,
    department VARCHAR(100),
    job_title VARCHAR(100),
    hired_at DATE,
    salary_grade INTEGER,
    is_remote BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_teams (
    team_id SERIAL PRIMARY KEY,
    team_name VARCHAR(255) NOT NULL,
    lead_member_id INTEGER REFERENCES team_members(member_id),
    project_id INTEGER REFERENCES application_projects(project_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    task_title VARCHAR(255) NOT NULL,
    task_status VARCHAR(50),
    assigned_to INTEGER REFERENCES team_members(member_id),
    project_id INTEGER REFERENCES application_projects(project_id),
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_user_id INTEGER REFERENCES application_users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES application_projects(project_id),
    member_id INTEGER REFERENCES team_members(member_id),
    role_in_project VARCHAR(100),
    allocation_percentage INTEGER
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    log_event VARCHAR(255),
    event_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    affected_table VARCHAR(100),
    performed_by VARCHAR(255)
);
ALTER TABLE application_users ADD COLUMN bio TEXT;
ALTER TABLE application_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE application_projects ADD COLUMN is_public BOOLEAN DEFAULT FALSE;
ALTER TABLE application_projects ADD COLUMN organization_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE team_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE team_members ADD COLUMN office_location VARCHAR(255);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO service_app_user;
INSERT INTO application_users (username, email, user_role) VALUES ('admin', 'admin@sys.local', 'superuser');
INSERT INTO application_projects (project_name, project_description, budget) VALUES ('Alpha Project', 'Initial Development', 50000.00);
INSERT INTO team_members (member_name, department, job_title) VALUES ('John Doe', 'Engineering', 'Lead Developer');
INSERT INTO project_tasks (task_title, task_status) VALUES ('Initialize Schema', 'Completed');
INSERT INTO audit_logs (log_event, affected_table, performed_by) VALUES ('Database Migration Initialization', 'all', 'system_admin');
INSERT INTO application_users (username, email) VALUES ('user_one', 'u1@example.com');
INSERT INTO application_users (username, email) VALUES ('user_two', 'u2@example.com');
INSERT INTO application_users (username, email) VALUES ('user_three', 'u3@example.com');
INSERT INTO application_users (username, email) VALUES ('user_four', 'u4@example.com');
INSERT INTO application_users (username, email) VALUES ('user_five', 'u5@example.com');
INSERT INTO application_projects (project_name) VALUES ('Beta Project');
INSERT INTO application_projects (project_name) VALUES ('Gamma Project');
INSERT INTO application_projects (project_name) VALUES ('Delta Project');
INSERT INTO team_members (member_name) VALUES ('Jane Smith');
INSERT INTO team_members (member_name) VALUES ('Bob Brown');
INSERT INTO team_members (member_name) VALUES ('Alice White');
INSERT INTO team_members (member_name) VALUES ('Charlie Green');
INSERT INTO project_tasks (task_title) VALUES ('Review Code');
INSERT INTO project_tasks (task_title) VALUES ('Design UI');
INSERT INTO project_tasks (task_title) VALUES ('Write Docs');
INSERT INTO project_tasks (task_title) VALUES ('Run Tests');
INSERT INTO task_comments (comment_text) VALUES ('Initial review pending');
INSERT INTO task_comments (comment_text) VALUES ('Design looks good');
INSERT INTO task_comments (comment_text) VALUES ('Documentation in progress');
INSERT INTO audit_logs (log_event) VALUES ('User bulk import');
INSERT INTO audit_logs (log_event) VALUES ('Project creation sequence');
INSERT INTO audit_logs (log_event) VALUES ('Task initialization');
INSERT INTO audit_logs (log_event) VALUES ('Security cleanup');
INSERT INTO audit_logs (log_event) VALUES ('Final synchronization');