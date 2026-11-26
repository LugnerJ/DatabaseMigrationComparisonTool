DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS system_projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS reporting_analyst;

CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE system_projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(20)
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES system_projects(project_id),
    milestone_name VARCHAR(100) NOT NULL,
    due_date DATE NOT NULL,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES system_projects(project_id),
    task_description TEXT NOT NULL,
    priority INTEGER,
    assigned_user_id INTEGER REFERENCES system_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER NOT NULL REFERENCES project_tasks(task_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    comment_text TEXT NOT NULL,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL REFERENCES system_projects(project_id),
    user_id INTEGER NOT NULL REFERENCES system_users(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON system_users TO application_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO application_manager;
GRANT SELECT, INSERT, UPDATE ON system_projects TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_manager;

GRANT SELECT ON system_users TO reporting_analyst;
GRANT SELECT ON user_profiles TO reporting_analyst;
GRANT SELECT ON system_projects TO reporting_analyst;
GRANT SELECT ON project_milestones TO reporting_analyst;
GRANT SELECT ON project_tasks TO reporting_analyst;
GRANT SELECT ON task_comments TO reporting_analyst;
GRANT SELECT ON project_assignments TO reporting_analyst;

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@enterprise.local');
INSERT INTO system_users (username, email) VALUES ('dev_lead', 'lead@enterprise.local');
INSERT INTO system_users (username, email) VALUES ('data_analyst', 'analyst@enterprise.local');

INSERT INTO system_projects (project_name, start_date, budget, status) VALUES ('Alpha Migration', '2024-01-01', 50000.00, 'IN_PROGRESS');
INSERT INTO system_projects (project_name, start_date, budget, status) VALUES ('Beta Refactoring', '2024-02-15', 75000.00, 'PLANNED');

INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Requirement Analysis', '2024-02-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (1, 'Database Schema Design', '2024-03-01');
INSERT INTO project_milestones (project_id, milestone_name, due_date) VALUES (2, 'Dependency Audit', '2024-03-15');

INSERT INTO project_tasks (project_id, task_description, priority, assigned_user_id) VALUES (1, 'Setup DB schemas', 1, 2);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_user_id) VALUES (1, 'Verify migration scripts', 2, 1);
INSERT INTO project_tasks (project_id, task_description, priority, assigned_user_id) VALUES (2, 'Identify legacy code blocks', 3, 3);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Initial schema tables created.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Reviewing the constraints today.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 3, 'Found several unused functions.');

INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Project Lead');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Reviewer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 3, 'Data Auditor');

ALTER TABLE system_users ADD COLUMN last_login_ip VARCHAR(45);
ALTER TABLE system_users ADD COLUMN password_hash VARCHAR(255);
ALTER TABLE system_projects ADD COLUMN project_lead_id INTEGER REFERENCES system_users(user_id);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE user_profiles ADD COLUMN department VARCHAR(50);
ALTER TABLE system_projects ADD COLUMN organization_unit VARCHAR(100);
ALTER TABLE system_projects ADD COLUMN project_documentation_link TEXT;
ALTER TABLE project_milestones ADD COLUMN completion_notes TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE system_users ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE system_users ADD COLUMN preferences_data TEXT;
ALTER TABLE system_projects ADD COLUMN external_reference_id VARCHAR(50);
ALTER TABLE system_projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN priority_level INTEGER;
ALTER TABLE project_milestones ADD COLUMN internal_owner VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN blocking_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(200);
ALTER TABLE task_comments ADD COLUMN importance_rating INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_url TEXT;
ALTER TABLE project_assignments ADD COLUMN allocation_percentage INTEGER;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10,2);
ALTER TABLE system_users ADD COLUMN login_attempts INTEGER DEFAULT 0;
ALTER TABLE system_users ADD COLUMN last_password_change TIMESTAMP;
ALTER TABLE system_projects ADD COLUMN risk_assessment_score INTEGER;
ALTER TABLE system_projects ADD COLUMN steering_committee_lead VARCHAR(100);
ALTER TABLE project_milestones ADD COLUMN financial_impact_indicator BOOLEAN DEFAULT FALSE;
ALTER TABLE project_milestones ADD COLUMN regulatory_compliance_code VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN dependency_graph_node_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN recurrence_rule VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN review_cycle_days INTEGER;
ALTER TABLE project_assignments ADD COLUMN manager_id INTEGER;