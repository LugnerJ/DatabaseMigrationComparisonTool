DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_user_01;
DROP USER IF EXISTS application_user_02;
CREATE USER application_user_01 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER application_user_02 WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username TEXT NOT NULL UNIQUE,
    email TEXT NOT NULL UNIQUE,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP WITH TIME ZONE,
    bio TEXT,
    profile_picture_url TEXT,
    phone_number TEXT,
    timezone TEXT DEFAULT 'UTC'
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name TEXT NOT NULL UNIQUE,
    manager_id INTEGER REFERENCES users(user_id),
    location TEXT,
    budget NUMERIC(15, 2),
    is_operational BOOLEAN DEFAULT TRUE,
    established_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    dept_id INTEGER REFERENCES departments(dept_id),
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1,
    description TEXT,
    target_revenue NUMERIC(15, 2),
    actual_revenue NUMERIC(15, 2),
    project_lead_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role TEXT,
    joined_at DATE DEFAULT CURRENT_DATE,
    hours_allocated INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name TEXT NOT NULL,
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    task_notes TEXT,
    attachment_path TEXT,
    priority_level TEXT,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    phase_name TEXT,
    dependency_task_id INTEGER
);
GRANT SELECT, INSERT, UPDATE ON users TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON departments TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON project_members TO application_user_01;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user_01;
GRANT SELECT ON users TO application_user_02;
GRANT SELECT ON departments TO application_user_02;
GRANT SELECT ON projects TO application_user_02;
GRANT SELECT ON project_members TO application_user_02;
GRANT SELECT ON project_tasks TO application_user_02;
ALTER TABLE users ADD COLUMN social_handle TEXT;
ALTER TABLE users ADD COLUMN employee_id TEXT;
ALTER TABLE users ADD COLUMN address_line_1 TEXT;
ALTER TABLE users ADD COLUMN city TEXT;
ALTER TABLE users ADD COLUMN postal_code TEXT;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE departments ADD COLUMN cost_center TEXT;
ALTER TABLE projects ADD COLUMN category TEXT;
ALTER TABLE projects ADD COLUMN version_number TEXT;
ALTER TABLE projects ADD COLUMN risk_rating INTEGER;
ALTER TABLE project_tasks ADD COLUMN verification_status TEXT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN error_log TEXT;
ALTER TABLE project_tasks ADD COLUMN reporter_id INTEGER REFERENCES users(user_id);
INSERT INTO users (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO projects (project_name, dept_id, status) VALUES ('Migration Alpha', 1, 'active');
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (1, 'Initial Schema Setup', FALSE);
INSERT INTO users (username, email, bio) VALUES ('dev_user', 'dev@corp.com', 'Lead Developer');
INSERT INTO departments (dept_name, location) VALUES ('Operations', 'Building B');
INSERT INTO projects (project_name, dept_id, status) VALUES ('Infrastructure Update', 2, 'planning');
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (2, 'Load Balancer Config', FALSE);
INSERT INTO users (username, email, bio) VALUES ('hr_user', 'hr@corp.com', 'HR Manager');
INSERT INTO departments (dept_name, location) VALUES ('Human Resources', 'Building C');
INSERT INTO projects (project_name, dept_id, status) VALUES ('Payroll System', 3, 'on_hold');
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (3, 'Tax Table Update', FALSE);
INSERT INTO users (username, email, bio) VALUES ('sales_user', 'sales@corp.com', 'Sales Lead');
INSERT INTO departments (dept_name, location) VALUES ('Sales', 'Building D');
INSERT INTO projects (project_name, dept_id, status) VALUES ('Q4 Targets', 4, 'active');
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (4, 'Customer Outreach', FALSE);
INSERT INTO users (username, email, bio) VALUES ('marketing_user', 'marketing@corp.com', 'Marketing Specialist');
INSERT INTO departments (dept_name, location) VALUES ('Marketing', 'Building E');
INSERT INTO projects (project_name, dept_id, status) VALUES ('Brand Refresh', 5, 'in_progress');
INSERT INTO project_tasks (project_id, task_name, is_completed) VALUES (5, 'Logo Redesign', FALSE);
INSERT INTO users (username, email, bio) VALUES ('tester_01', 'tester1@corp.com', 'QA Tester');
INSERT INTO users (username, email, bio) VALUES ('tester_02', 'tester2@corp.com', 'QA Lead');
INSERT INTO users (username, email, bio) VALUES ('analyst_01', 'analyst1@corp.com', 'Business Analyst');
INSERT INTO users (username, email, bio) VALUES ('analyst_02', 'analyst2@corp.com', 'Senior Analyst');
INSERT INTO users (username, email, bio) VALUES ('support_01', 'support1@corp.com', 'Support Tech');
INSERT INTO users (username, email, bio) VALUES ('support_02', 'support2@corp.com', 'Support Lead');
INSERT INTO users (username, email, bio) VALUES ('legal_01', 'legal1@corp.com', 'Legal Counsel');
INSERT INTO users (username, email, bio) VALUES ('legal_02', 'legal2@corp.com', 'Compliance');
INSERT INTO users (username, email, bio) VALUES ('it_01', 'it1@corp.com', 'Sysadmin');
INSERT INTO users (username, email, bio) VALUES ('it_02', 'it2@corp.com', 'Network Eng');
INSERT INTO users (username, email, bio) VALUES ('intern_01', 'intern1@corp.com', 'Intern');
INSERT INTO users (username, email, bio) VALUES ('intern_02', 'intern2@corp.com', 'Trainee');
INSERT INTO users (username, email, bio) VALUES ('manager_01', 'mgr1@corp.com', 'Project Manager');
INSERT INTO users (username, email, bio) VALUES ('manager_02', 'mgr2@corp.com', 'Program Manager');
INSERT INTO users (username, email, bio) VALUES ('designer_01', 'design1@corp.com', 'UI Designer');
INSERT INTO users (username, email, bio) VALUES ('designer_02', 'design2@corp.com', 'UX Designer');
INSERT INTO users (username, email, bio) VALUES ('writer_01', 'writer1@corp.com', 'Copywriter');
INSERT INTO users (username, email, bio) VALUES ('writer_02', 'writer2@corp.com', 'Editor');
INSERT INTO users (username, email, bio) VALUES ('sec_01', 'sec1@corp.com', 'Security Off');
INSERT INTO users (username, email, bio) VALUES ('sec_02', 'sec2@corp.com', 'Audit Manager');
INSERT INTO users (username, email, bio) VALUES ('fin_01', 'fin1@corp.com', 'Financial');
INSERT INTO users (username, email, bio) VALUES ('fin_02', 'fin2@corp.com', 'Controller');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 3, 'Manager');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 4, 'Analyst');
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Unit Testing', 5);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (1, 'Integration Test', 8);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (2, 'Security Audit', 7);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (2, 'Patching', 3);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (3, 'Vendor Review', 4);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (3, 'Budget Audit', 6);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (4, 'Email Blast', 2);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (4, 'Call Campaign', 4);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (5, 'Style Guide', 5);
INSERT INTO project_tasks (project_id, task_name, complexity_score) VALUES (5, 'A/B Testing', 9)