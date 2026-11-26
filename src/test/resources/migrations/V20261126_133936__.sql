DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_user;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE profiles (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    bio TEXT,
    date_of_birth DATE,
    rank_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    profile_id INTEGER REFERENCES profiles(id),
    department_id INTEGER REFERENCES departments(id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_index INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES team_members(id),
    title VARCHAR(255),
    content TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    deadline TIMESTAMP WITH TIME ZONE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES profiles(id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    team_member_id INTEGER REFERENCES team_members(id),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    PRIMARY KEY (project_id, team_member_id)
);

CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT, INSERT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Floor 1', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Design', 'Floor 2', 200000.00);
INSERT INTO profiles (username, email, bio, rank_level) VALUES ('admin', 'admin@corp.com', 'System Admin', 10);
INSERT INTO profiles (username, email, bio, rank_level) VALUES ('dev_one', 'dev1@corp.com', 'Backend Developer', 5);
INSERT INTO team_members (profile_id, department_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO team_members (profile_id, department_id, role_name) VALUES (2, 1, 'Junior Developer');
INSERT INTO projects (name, description, status) VALUES ('Migration Project', 'Database overhaul', 'Active');
INSERT INTO tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 2, 'Refactor DB', 40);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Ensure compatibility');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Starting work now');
INSERT INTO project_assignments (project_id, team_member_id, is_lead) VALUES (1, 1, TRUE);

ALTER TABLE profiles ADD COLUMN last_updated TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'medium';
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN tags VARCHAR(255)[];

INSERT INTO profiles (username, email, bio, rank_level) VALUES ('tester', 'test@corp.com', 'QA', 3);
INSERT INTO team_members (profile_id, department_id, role_name) VALUES (3, 2, 'Tester');
INSERT INTO tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 3, 'Regression Test', 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 3, 'Tests pending');
INSERT INTO projects (name, description, status) VALUES ('UI Overhaul', 'Update frontend', 'Planned');
INSERT INTO tasks (project_id, assignee_id, title, estimated_hours) VALUES (2, 1, 'Design Specs', 10);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 1, 'Review required');
INSERT INTO project_assignments (project_id, team_member_id) VALUES (2, 2);
INSERT INTO departments (name, office_location, budget) VALUES ('HR', 'Floor 3', 100000.00);
INSERT INTO profiles (username, email, bio, rank_level) VALUES ('hr_lead', 'hr@corp.com', 'HR Lead', 6);
INSERT INTO team_members (profile_id, department_id, role_name) VALUES (4, 3, 'HR Manager');
INSERT INTO tasks (project_id, assignee_id, title, estimated_hours) VALUES (2, 2, 'UI components', 15);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 2, 'In progress');
INSERT INTO project_assignments (project_id, team_member_id) VALUES (1, 2);
INSERT INTO projects (name, description, status) VALUES ('Security Audit', 'Patching', 'Active');
INSERT INTO tasks (project_id, assignee_id, title, estimated_hours) VALUES (3, 1, 'Audit Logs', 50);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 1, 'Started');
INSERT INTO projects (name, description, status) VALUES ('Research', 'Market analysis', 'Planned');
INSERT INTO tasks (project_id, assignee_id, title, estimated_hours) VALUES (4, 3, 'Survey', 5);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (6, 3, 'Ready');
INSERT INTO project_assignments (project_id, team_member_id) VALUES (3, 1);
INSERT INTO departments (name, office_location, budget) VALUES ('Sales', 'Floor 4', 300000.00);
INSERT INTO profiles (username, email, bio, rank_level) VALUES ('sales_rep', 'sales@corp.com', 'Sales lead', 4);
INSERT INTO team_members (profile_id, department_id, role_name) VALUES (5, 4, 'Sales Associate');
INSERT INTO tasks (project_id, assignee_id, title, estimated_hours) VALUES (4, 4, 'Call clients', 30);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (7, 4, 'Scheduled');
INSERT INTO project_assignments (project_id, team_member_id) VALUES (4, 4);
INSERT INTO profiles (username, email, bio, rank_level) VALUES ('intern_a', 'intern1@corp.com', 'Intern', 1);
INSERT INTO team_members (profile_id, department_id, role_name) VALUES (6, 1, 'Intern');
INSERT INTO tasks (project_id, assignee_id, title, estimated_hours) VALUES (1, 6, 'Doc update', 5);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (8, 6, 'Done');
INSERT INTO project_assignments (project_id, team_member_id) VALUES (1, 6);
INSERT INTO projects (name, description, status) VALUES ('Maintenance', 'General', 'Active');
INSERT INTO tasks (project_id, assignee_id, title, estimated_hours) VALUES (5, 2, 'Patching', 10);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (9, 2, 'Applied');
INSERT INTO project_assignments (project_id, team_member_id) VALUES (5, 2);
INSERT INTO profiles (username, email, bio, rank_level) VALUES ('consultant', 'ext@corp.com', 'Vendor', 2);
INSERT INTO team_members (profile_id, department_id, role_name) VALUES (7, 1, 'Consultant');
INSERT INTO tasks (project_id, assignee_id, title, estimated_hours) VALUES (5, 7, 'Review', 5);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (10, 7, 'Reviewed');
INSERT INTO project_assignments (project_id, team_member_id) VALUES (5, 7);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Floor 5', 250000.00);
INSERT INTO profiles (username, email, bio, rank_level) VALUES ('marketing_lead', 'mkt@corp.com', 'CMO', 9);
INSERT INTO team_members (profile_id, department_id, role_name) VALUES (8, 5, 'Marketing Lead');
INSERT INTO tasks (project_id, assignee_id, title, estimated_hours) VALUES (4, 8, 'Campaign', 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (11, 8, 'Approved');
INSERT INTO project_assignments (project_id, team_member_id) VALUES (4, 8);
INSERT INTO projects (name, description, status) VALUES ('Legal Review', 'Internal', 'Planned');
INSERT INTO tasks (project_id, assignee_id, title, estimated_hours) VALUES (6, 4, 'Docs check', 15);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (12, 4, 'Checking');
INSERT INTO project_assignments (project_id, team_member_id) VALUES (6, 4);
INSERT INTO profiles (username, email, bio, rank_level) VALUES ('guest', 'guest@corp.com', 'Visitor', 0);
INSERT INTO team_members (profile_id, department_id, role_name) VALUES (9, 5, 'Observer');
INSERT INTO tasks (project_id, assignee_id, title, estimated_hours) VALUES (6, 9, 'Feedback', 2);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (13, 9, 'Looks good');
INSERT INTO project_assignments (project_id, team_member_id) VALUES (6, 9);