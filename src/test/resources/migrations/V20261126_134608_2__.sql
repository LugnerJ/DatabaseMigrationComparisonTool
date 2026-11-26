DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_prod;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER app_user_prod WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT
);

CREATE TABLE team_members (
    member_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assignee_id INTEGER REFERENCES users_profiles(user_id),
    summary VARCHAR(500),
    details TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    content TEXT,
    post_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    allocation_percentage INTEGER
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO manager_role;
GRANT SELECT, INSERT, UPDATE ON team_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON projects TO developer_role;

GRANT developer_role TO app_user_prod;

INSERT INTO departments (dept_id, name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, name, location, budget) VALUES (2, 'Design', 'Building B', 250000.00);

INSERT INTO users_profiles (user_id, username, email, dept_id, bio) VALUES (101, 'john_doe', 'john@example.com', 1, 'Senior Developer');
INSERT INTO users_profiles (user_id, username, email, dept_id, bio) VALUES (102, 'jane_smith', 'jane@example.com', 2, 'Lead Designer');

INSERT INTO projects (project_id, title, description, start_date, status) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers to cloud', '2023-01-01', 'In Progress');
INSERT INTO projects (project_id, title, description, start_date, status) VALUES (2, 'UI Revamp', 'Redesign user dashboard', '2023-02-15', 'Planning');

INSERT INTO tasks (task_id, project_id, assignee_id, summary, due_date) VALUES (1001, 1, 101, 'Setup VPC', '2023-03-01');
INSERT INTO tasks (task_id, project_id, assignee_id, summary, due_date) VALUES (1002, 1, 101, 'Configure Load Balancer', '2023-03-15');

INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (5001, 1001, 101, 'VPC configuration started.');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (5002, 1001, 101, 'Subnets assigned.');

INSERT INTO project_assignments (assignment_id, project_id, user_id, allocation_percentage) VALUES (1, 1, 101, 100);
INSERT INTO project_assignments (assignment_id, project_id, user_id, allocation_percentage) VALUES (2, 2, 102, 50);

ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(10);
ALTER TABLE users_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE team_members ADD COLUMN office_extension VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN phase_start DATE;
ALTER TABLE projects ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE users_profiles ADD COLUMN preferred_language VARCHAR(5);
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE task_comments ADD COLUMN edit_count INTEGER DEFAULT 0;
ALTER TABLE team_members ADD COLUMN contract_type VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN role_description TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER;
ALTER TABLE users_profiles ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE departments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN visibility_scope VARCHAR(20);
ALTER TABLE team_members ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE projects ADD COLUMN owner_id INTEGER;
ALTER TABLE tasks ADD COLUMN creation_source VARCHAR(50);
ALTER TABLE users_profiles ADD COLUMN badge_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN site_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE team_members ADD COLUMN clearance_date DATE;
ALTER TABLE project_assignments ADD COLUMN task_category VARCHAR(50);
ALTER TABLE projects ADD COLUMN compliance_standard VARCHAR(50);
ALTER TABLE tasks ADD COLUMN acceptance_criteria TEXT;
ALTER TABLE users_profiles ADD COLUMN timezone VARCHAR(50);
ALTER TABLE departments ADD COLUMN operational_hours VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3,2);
ALTER TABLE team_members ADD COLUMN supervisor_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN focus_area VARCHAR(100);
ALTER TABLE projects ADD COLUMN last_audit_date DATE;
ALTER TABLE tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE users_profiles ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE departments ADD COLUMN fiscal_year_end INTEGER;