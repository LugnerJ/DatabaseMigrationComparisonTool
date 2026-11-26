DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_svc;
DROP USER IF EXISTS reporting_analyst;

CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    priority_level INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(250) NOT NULL,
    category_id INTEGER REFERENCES project_categories(category_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role_assigned VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(250) NOT NULL,
    assigned_to INTEGER REFERENCES system_users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    complexity_score INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    content TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_user_id INTEGER REFERENCES system_users(user_id),
    hours_allocated INTEGER,
    start_date DATE,
    end_date DATE
);

CREATE USER application_svc WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE system_users TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_categories TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_members TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_tasks TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO application_svc;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO application_svc;

GRANT SELECT ON TABLE system_users TO reporting_analyst;
GRANT SELECT ON TABLE project_categories TO reporting_analyst;
GRANT SELECT ON TABLE projects TO reporting_analyst;
GRANT SELECT ON TABLE project_members TO reporting_analyst;
GRANT SELECT ON TABLE project_tasks TO reporting_analyst;
GRANT SELECT ON TABLE task_comments TO reporting_analyst;
GRANT SELECT ON TABLE project_assignments TO reporting_analyst;

INSERT INTO project_categories (name, description, priority_level) VALUES ('Development', 'Software engineering tasks', 1);
INSERT INTO project_categories (name, description, priority_level) VALUES ('Maintenance', 'Routine updates and fixes', 2);
INSERT INTO project_categories (name, description, priority_level) VALUES ('Research', 'Exploratory projects', 3);

INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@corp.com');
INSERT INTO system_users (username, email) VALUES ('dev_lead', 'lead@corp.com');
INSERT INTO system_users (username, email) VALUES ('intern_01', 'intern@corp.com');

INSERT INTO projects (title, category_id, budget, status) VALUES ('Cloud Migration', 1, 50000.00, 'active');
INSERT INTO projects (title, category_id, budget, status) VALUES ('Database Optimization', 2, 25000.00, 'active');
INSERT INTO projects (title, category_id, budget, status) VALUES ('Future Tech Review', 3, 10000.00, 'planned');

INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (1, 'Define Architecture', 5);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (1, 'Migrate Schema', 8);
INSERT INTO project_tasks (project_id, title, complexity_score) VALUES (2, 'Index Analysis', 4);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial phase started.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Pending review on architecture document.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Migration script ready for testing.');

ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN last_updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE project_assignments ADD COLUMN milestone_marker BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN security_clearance_level INTEGER DEFAULT 1;
ALTER TABLE project_categories ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE system_users ADD COLUMN employee_id VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE project_assignments ADD COLUMN supervisor_id INTEGER;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN access_rights TEXT;
ALTER TABLE task_comments ADD COLUMN edit_history TEXT;
ALTER TABLE project_tasks ADD COLUMN validation_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN target_market VARCHAR(100);
ALTER TABLE system_users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE project_categories ADD COLUMN color_tag VARCHAR(7);
ALTER TABLE project_assignments ADD COLUMN status_update_frequency VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE system_users ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE project_members ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_categories ADD COLUMN owner_team_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN completion_percentage INTEGER;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE system_users ADD COLUMN profile_picture_url VARCHAR(500);
ALTER TABLE project_tasks ADD COLUMN documentation_link VARCHAR(500);
ALTER TABLE projects ADD COLUMN launch_date DATE;