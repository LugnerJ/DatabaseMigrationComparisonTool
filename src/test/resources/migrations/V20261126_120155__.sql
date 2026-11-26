DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    full_name TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1,
    preferences_data TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    priority_rank INTEGER,
    owner_id INTEGER REFERENCES users(user_id),
    status TEXT DEFAULT 'planned'
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_type TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    deadline_date DATE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    is_internal BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_title TEXT,
    assigned_at DATE DEFAULT CURRENT_DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO users (username, email, full_name, role_level) VALUES ('admin_user', 'admin@org.com', 'System Admin', 10);
INSERT INTO projects (project_name, description, budget, start_date, status) VALUES ('Alpha Project', 'Database Migration', 50000.00, '2023-01-01', 'active');
INSERT INTO project_tasks (project_id, task_name, estimated_hours) VALUES ((SELECT project_id FROM projects WHERE project_name = 'Alpha Project'), 'Schema Definition', 40);

INSERT INTO users (username, email, full_name) VALUES ('john_doe', 'john@org.com', 'John Doe');
INSERT INTO users (username, email, full_name) VALUES ('jane_smith', 'jane@org.com', 'Jane Smith');
INSERT INTO users (username, email, full_name) VALUES ('bob_builder', 'bob@org.com', 'Bob Builder');
INSERT INTO users (username, email, full_name) VALUES ('alice_dev', 'alice@org.com', 'Alice Developer');
INSERT INTO users (username, email, full_name) VALUES ('charlie_admin', 'charlie@org.com', 'Charlie Admin');
INSERT INTO users (username, email, full_name) VALUES ('dave_support', 'dave@org.com', 'Dave Support');
INSERT INTO users (username, email, full_name) VALUES ('eve_analyst', 'eve@org.com', 'Eve Analyst');
INSERT INTO users (username, email, full_name) VALUES ('frank_manager', 'frank@org.com', 'Frank Manager');
INSERT INTO users (username, email, full_name) VALUES ('grace_designer', 'grace@org.com', 'Grace Designer');
INSERT INTO users (username, email, full_name) VALUES ('heidi_qa', 'heidi@org.com', 'Heidi QA');

ALTER TABLE users ADD COLUMN department TEXT;
ALTER TABLE users ADD COLUMN phone_number TEXT;
ALTER TABLE users ADD COLUMN office_location TEXT;
ALTER TABLE users ADD COLUMN emergency_contact TEXT;
ALTER TABLE users ADD COLUMN security_clearance INTEGER;
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE users ADD COLUMN salary_grade INTEGER;
ALTER TABLE users ADD COLUMN employment_status TEXT;
ALTER TABLE users ADD COLUMN skills_summary TEXT;
ALTER TABLE users ADD COLUMN bio TEXT;

ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE projects ADD COLUMN region TEXT;
ALTER TABLE projects ADD COLUMN project_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN completion_percentage INTEGER;
ALTER TABLE projects ADD COLUMN methodology TEXT;
ALTER TABLE projects ADD COLUMN github_repo_url TEXT;
ALTER TABLE projects ADD COLUMN jira_project_key TEXT;
ALTER TABLE projects ADD COLUMN internal_code TEXT;
ALTER TABLE projects ADD COLUMN risk_level TEXT;
ALTER TABLE projects ADD COLUMN notes TEXT;

ALTER TABLE project_tasks ADD COLUMN is_completed BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN priority_level TEXT;
ALTER TABLE project_tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN dependency_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN git_branch_name TEXT;
ALTER TABLE project_tasks ADD COLUMN quality_score INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billable BOOLEAN;
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN documentation_link TEXT;
ALTER TABLE project_tasks ADD COLUMN feedback_required BOOLEAN;

ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN;
ALTER TABLE task_comments ADD COLUMN visibility_level TEXT;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER;
ALTER TABLE task_comments ADD COLUMN character_count INTEGER;
ALTER TABLE task_comments ADD COLUMN language_code TEXT;
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE task_comments ADD COLUMN author_ip_address TEXT;

ALTER TABLE project_assignments ADD COLUMN work_hours_per_week INTEGER;
ALTER TABLE project_assignments ADD COLUMN is_lead_role BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN clearance_level INTEGER;
ALTER TABLE project_assignments ADD COLUMN availability_percent INTEGER;
ALTER TABLE project_assignments ADD COLUMN contract_type TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN reporting_to INTEGER;
ALTER TABLE project_assignments ADD COLUMN cost_center TEXT;