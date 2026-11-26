DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev_user;

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE junior_dev_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget_code VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE profiles (
    profile_id SERIAL PRIMARY KEY,
    full_name VARCHAR(200) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    phone_number VARCHAR(20),
    employment_date DATE,
    salary_grade INTEGER,
    seniority_level VARCHAR(50),
    home_address TEXT,
    emergency_contact_name VARCHAR(100),
    emergency_contact_phone VARCHAR(20)
);

CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    profile_id INTEGER REFERENCES profiles(profile_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    role_title VARCHAR(100),
    is_lead BOOLEAN DEFAULT FALSE,
    joining_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_level INTEGER,
    client_name VARCHAR(200),
    manager_id INTEGER REFERENCES team_members(member_id),
    project_description TEXT,
    is_archived BOOLEAN DEFAULT FALSE
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES team_members(member_id),
    task_name VARCHAR(255) NOT NULL,
    task_detail TEXT,
    due_date TIMESTAMP WITH TIME ZONE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2),
    completion_percentage INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES team_members(member_id),
    comment_text TEXT,
    comment_timestamp TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_private BOOLEAN DEFAULT FALSE,
    category VARCHAR(50)
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    member_id INTEGER REFERENCES team_members(member_id),
    allocation_percentage NUMERIC(5, 2),
    assignment_type VARCHAR(50),
    start_date DATE,
    end_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    notes TEXT
);

GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT ON tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT ALL PRIVILEGES ON TABLE task_comments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO junior_dev_user;

INSERT INTO departments (dept_id, dept_name, office_location, budget_code) VALUES (1, 'Engineering', 'Building A', 'ENG-001');
INSERT INTO departments (dept_id, dept_name, office_location, budget_code) VALUES (2, 'Design', 'Building B', 'DSN-001');
INSERT INTO departments (dept_id, dept_name, office_location, budget_code) VALUES (3, 'Operations', 'Building C', 'OPS-001');
INSERT INTO departments (dept_id, dept_name, office_location, budget_code) VALUES (4, 'HR', 'Building A', 'HR-001');
INSERT INTO departments (dept_id, dept_name, office_location, budget_code) VALUES (5, 'Marketing', 'Building D', 'MKT-001');
INSERT INTO profiles (full_name, email, phone_number, employment_date, salary_grade, seniority_level) VALUES ('Alice Smith', 'alice@example.com', '555-0101', '2020-01-01', 5, 'Senior');
INSERT INTO profiles (full_name, email, phone_number, employment_date, salary_grade, seniority_level) VALUES ('Bob Jones', 'bob@example.com', '555-0102', '2021-06-15', 3, 'Mid');
INSERT INTO profiles (full_name, email, phone_number, employment_date, salary_grade, seniority_level) VALUES ('Charlie Day', 'charlie@example.com', '555-0103', '2022-03-10', 2, 'Junior');
INSERT INTO team_members (profile_id, dept_id, role_title, is_lead, joining_date) VALUES (1, 1, 'Tech Lead', TRUE, '2020-01-01');
INSERT INTO team_members (profile_id, dept_id, role_title, is_lead, joining_date) VALUES (2, 1, 'Developer', FALSE, '2021-06-15');
INSERT INTO team_members (profile_id, dept_id, role_title, is_lead, joining_date) VALUES (3, 2, 'Designer', FALSE, '2022-03-10');
INSERT INTO projects (project_name, start_date, end_date, status, priority_level, client_name, manager_id) VALUES ('Alpha System', '2023-01-01', '2023-12-31', 'In Progress', 1, 'Global Corp', 1);
INSERT INTO tasks (project_id, assigned_to, task_name, task_detail, due_date, estimated_hours, completion_percentage) VALUES (1, 2, 'Database Schema', 'Design normalized tables', '2023-05-01', 40.00, 80);
INSERT INTO tasks (project_id, assigned_to, task_name, task_detail, due_date, estimated_hours, completion_percentage) VALUES (1, 2, 'Query Optimization', 'Review index performance', '2023-06-01', 20.00, 50);
INSERT INTO task_comments (task_id, author_id, comment_text, category) VALUES (1, 1, 'Looking good, ensure unique constraints are set.', 'Review');
INSERT INTO task_comments (task_id, author_id, comment_text, category) VALUES (1, 2, 'Schema updated with foreign keys.', 'Progress');
INSERT INTO project_assignments (project_id, member_id, allocation_percentage, assignment_type, start_date) VALUES (1, 1, 100.00, 'Permanent', '2023-01-01');
INSERT INTO project_assignments (project_id, member_id, allocation_percentage, assignment_type, start_date) VALUES (1, 2, 50.00, 'Contract', '2023-02-01');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE profiles ADD COLUMN bio TEXT;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE team_members ADD COLUMN remote_working BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN phase_name VARCHAR(50);
ALTER TABLE departments ADD COLUMN manager_email VARCHAR(255);
ALTER TABLE profiles ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE tasks ADD COLUMN retry_count INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE team_members ADD COLUMN office_desk_id VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_edited BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE departments ADD COLUMN cost_center INTEGER;
ALTER TABLE profiles ADD COLUMN emergency_relationship VARCHAR(50);
ALTER TABLE tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE team_members ADD COLUMN secondary_email VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN sentiment_score NUMERIC(3, 2);
ALTER TABLE project_assignments ADD COLUMN reporting_manager_id INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE profiles ADD COLUMN social_security_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN environment VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);
ALTER TABLE team_members ADD COLUMN certifications TEXT;
ALTER TABLE task_comments ADD COLUMN file_attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN sector_id INTEGER;
ALTER TABLE profiles ADD COLUMN education_degree VARCHAR(100);
ALTER TABLE tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE projects ADD COLUMN client_segment VARCHAR(50);
ALTER TABLE team_members ADD COLUMN emergency_access_code VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN thread_id INTEGER;
ALTER TABLE project_assignments ADD COLUMN bonus_tier INTEGER;
ALTER TABLE departments ADD COLUMN is_external BOOLEAN DEFAULT FALSE;
ALTER TABLE profiles ADD COLUMN work_permit_status VARCHAR(50);
ALTER TABLE tasks ADD COLUMN blocker_reason TEXT;
ALTER TABLE projects ADD COLUMN lifecycle_stage VARCHAR(50);
ALTER TABLE team_members ADD COLUMN clearance_level INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_group VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN fiscal_year INTEGER;