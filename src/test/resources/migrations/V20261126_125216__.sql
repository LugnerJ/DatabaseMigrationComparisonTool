DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS organization_projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_organizations;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS junior_dev_user;
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE USER junior_dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO junior_dev_user;
CREATE TABLE system_organizations (
    org_id INT PRIMARY KEY,
    org_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE user_profiles (
    user_id INT PRIMARY KEY,
    org_id INT REFERENCES system_organizations(org_id),
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department VARCHAR(50),
    job_title VARCHAR(100),
    join_date DATE
);
CREATE TABLE organization_projects (
    project_id INT PRIMARY KEY,
    org_id INT REFERENCES system_organizations(org_id),
    project_name VARCHAR(200) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(20)
);
CREATE TABLE project_milestones (
    milestone_id INT PRIMARY KEY,
    project_id INT REFERENCES organization_projects(project_id),
    title VARCHAR(255) NOT NULL,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES organization_projects(project_id),
    assignee_id INT REFERENCES user_profiles(user_id),
    task_name TEXT,
    priority INT,
    due_date TIMESTAMP,
    complexity_level VARCHAR(20)
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES user_profiles(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    affected_table VARCHAR(50),
    changed_by VARCHAR(100),
    change_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    details TEXT
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES organization_projects(project_id),
    user_id INT REFERENCES user_profiles(user_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);
ALTER TABLE user_profiles ADD COLUMN active_status_code INT;
ALTER TABLE user_profiles ADD COLUMN phone_contact_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN internal_rank_level INT;
ALTER TABLE project_tasks ADD COLUMN description_summary TEXT;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours_required INT;
ALTER TABLE organization_projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE organization_projects ADD COLUMN owner_user_id INT;
ALTER TABLE organization_projects ADD COLUMN security_classification VARCHAR(20);
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_role;
GRANT INSERT, UPDATE ON project_tasks TO manager_role;
GRANT INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT ON audit_logs TO manager_role;
REVOKE ALL ON ALL TABLES IN SCHEMA public FROM junior_dev_user;
GRANT SELECT, INSERT ON project_tasks TO junior_dev_user;
GRANT SELECT, INSERT ON task_comments TO junior_dev_user;
CREATE INDEX idx_user_email ON user_profiles(email);
CREATE INDEX idx_task_assignee ON project_tasks(assignee_id);
CREATE INDEX idx_project_status ON organization_projects(status);
CREATE INDEX idx_audit_event ON audit_logs(event_type);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_milestone_deadline ON project_milestones(deadline);
CREATE INDEX idx_org_name ON system_organizations(org_name);
CREATE INDEX idx_project_budget ON organization_projects(budget);
CREATE INDEX idx_assignment_user ON project_assignments(user_id);
CREATE INDEX idx_comment_posted ON task_comments(posted_at);
INSERT INTO system_organizations (org_id, org_name) VALUES (1, 'Global Tech Solutions');
INSERT INTO user_profiles (user_id, org_id, username, email) VALUES (101, 1, 'admin_user', 'admin@tech.com');
INSERT INTO organization_projects (project_id, org_id, project_name) VALUES (500, 1, 'Infrastructure Overhaul');
INSERT INTO project_tasks (task_id, project_id, assignee_id, task_name) VALUES (9001, 500, 101, 'Setup Cloud Server');
INSERT INTO task_comments (comment_id, task_id, author_id, comment_body) VALUES (777, 9001, 101, 'Initial migration phase started.');
INSERT INTO audit_logs (event_type, affected_table, changed_by, details) VALUES ('CREATE', 'organization_projects', 'admin_user', 'Initialized new project structure');
ALTER TABLE audit_logs ADD COLUMN transaction_source VARCHAR(100);
ALTER TABLE audit_logs ADD COLUMN error_count INT;
ALTER TABLE audit_logs ADD COLUMN request_id UUID;
ALTER TABLE project_milestones ADD COLUMN progress_percentage INT;
ALTER TABLE project_milestones ADD COLUMN last_updated_by VARCHAR(50);
ALTER TABLE project_milestones ADD COLUMN approval_signature TEXT;
ALTER TABLE system_organizations ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE system_organizations ADD COLUMN billing_cycle_days INT;
ALTER TABLE system_organizations ADD COLUMN headquarter_address TEXT;
ALTER TABLE project_assignments ADD COLUMN is_lead_role BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate_multiplier NUMERIC(5,2);