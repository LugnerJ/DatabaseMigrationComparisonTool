DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER,
    description TEXT,
    budget_limit NUMERIC(15, 2)
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    department_id INTEGER REFERENCES departments(id),
    is_admin BOOLEAN DEFAULT FALSE,
    hire_date DATE,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    zip_code VARCHAR(20),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE team_members (
    id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    department_id INTEGER REFERENCES departments(id),
    role_title VARCHAR(100),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    owner_id INTEGER REFERENCES users(id),
    priority INTEGER DEFAULT 1,
    status VARCHAR(50) DEFAULT 'planned',
    total_estimated_hours INTEGER,
    description TEXT
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES users(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    priority VARCHAR(20),
    due_date TIMESTAMP WITH TIME ZONE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_points INTEGER,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assigned_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_description TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO junior_developer;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO junior_developer;
INSERT INTO departments (name, code, budget_limit) VALUES ('Engineering', 'ENG', 500000.00);
INSERT INTO departments (name, code, budget_limit) VALUES ('Human Resources', 'HR', 100000.00);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('alice_pm', 'alice@company.com', 'Alice', 'Manager', 1);
INSERT INTO users (username, email, first_name, last_name, department_id) VALUES ('bob_dev', 'bob@company.com', 'Bob', 'Developer', 1);
INSERT INTO projects (name, start_date, owner_id, status) VALUES ('Cloud Migration', '2023-01-01', 1, 'in-progress');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (1, 2, 'Setup Infrastructure', 'High');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Ensure security headers are configured correctly.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 2, 'Work started on the core network layer.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Backend Engineer');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (1, 1, 'Director', '2022-01-01');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (2, 1, 'Senior Developer', '2022-06-01');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (1, 1, 'Review Code', 'Medium');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (1, 2, 'Finalize Database Schema', 'Critical');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Code looks solid, please refactor the utility module.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Refactoring underway.');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (1, 2, 'Update Documentation', 'Low');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (1, 1, 'Client Sync Meeting', 'High');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Project Manager');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (1, 1, 'Manager', '2021-05-20');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (2, 1, 'Engineer', '2022-08-15');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Cloud Admin');
INSERT INTO projects (name, start_date, owner_id, status) VALUES ('Internal Portal', '2023-05-01', 1, 'planned');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (2, 2, 'Database Setup', 'High');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (2, 2, 'UI Components', 'Medium');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 1, 'Use standard naming conventions.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 2, 'Started building the button set.');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (2, 1, 'Define Requirements', 'Critical');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (2, 2, 'Frontend Developer');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (1, 1, 'Admin', '2020-01-01');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (2, 1, 'Developer', '2023-02-10');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 1, 'Final requirements document attached.');
INSERT INTO projects (name, start_date, owner_id, status) VALUES ('Data Pipeline', '2023-09-01', 1, 'planned');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (3, 2, 'Data Cleaning Script', 'High');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 2, 'Python script ready for test.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 2, 'Data Engineer');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (1, 1, 'Lead', '2019-11-12');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (2, 1, 'Junior', '2023-08-01');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 1, 'Please add logging.');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (3, 2, 'Database Indexing', 'Medium');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 2, 'Indexing strategy prepared.');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (3, 1, 'Verify Pipeline', 'Critical');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (8, 1, 'Pipeline tests passed successfully.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (3, 1, 'Data Analyst');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (1, 1, 'Senior Analyst', '2018-05-05');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (2, 1, 'Support', '2023-01-20');
INSERT INTO projects (name, start_date, owner_id, status) VALUES ('Office Redesign', '2023-11-01', 1, 'planned');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (4, 2, 'Select Furniture', 'Low');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (9, 2, 'Selected vendor list prepared.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (4, 2, 'Coordinator');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (1, 1, 'Ops Lead', '2020-04-10');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (2, 1, 'Helper', '2023-10-01');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (9, 1, 'Please ensure costs within budget.');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (4, 1, 'Approve Vendor', 'High');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (10, 1, 'Approved furniture vendor A.');
INSERT INTO projects (name, start_date, owner_id, status) VALUES ('Security Audit', '2023-12-01', 1, 'planned');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (5, 2, 'Scan Vulnerabilities', 'High');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (11, 2, 'First pass scan complete.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (5, 2, 'Security Analyst');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (1, 1, 'Compliance Officer', '2017-09-09');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (2, 1, 'Security Trainee', '2023-11-15');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (11, 1, 'Good job, analyze findings.');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (5, 1, 'Remediation Plan', 'Critical');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (12, 1, 'Plan document created.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (5, 1, 'Head Auditor');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (1, 1, 'Principal', '2016-12-12');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (2, 1, 'Junior Security', '2023-12-01');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (12, 2, 'Ready for implementation.');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (5, 2, 'Final Documentation', 'Medium');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (13, 2, 'Audit documentation exported.');
INSERT INTO projects (name, start_date, owner_id, status) VALUES ('HR System Update', '2024-01-01', 1, 'planned');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (6, 2, 'Update Payroll Plugin', 'High');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (14, 2, 'Payroll update tested.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (6, 2, 'Dev');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (1, 1, 'Project Owner', '2015-08-08');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (2, 1, 'Dev Support', '2023-12-20');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (14, 1, 'Push to prod.');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (6, 1, 'User Training Materials', 'Medium');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (15, 1, 'Drafted training guide.');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (6, 2, 'Testing', 'High');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (16, 2, 'All tests passed.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (6, 1, 'Product Lead');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (1, 1, 'Manager', '2014-02-02');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (2, 1, 'Tester', '2024-01-01');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (16, 1, 'Go live.');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (6, 2, 'Go Live Deployment', 'Critical');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (17, 2, 'Deployed successfully.');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (6, 1, 'Post-deployment Survey', 'Low');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (18, 1, 'Feedback received.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (6, 2, 'Deployment Engineer');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (1, 1, 'Lead', '2013-05-05');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (2, 1, 'Eng', '2024-01-10');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (18, 2, 'Review survey data.');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (6, 1, 'Close Out Meeting', 'Medium');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (19, 1, 'Project closed.');
INSERT INTO projects (name, start_date, owner_id, status) VALUES ('Research', '2024-02-01', 1, 'planned');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (7, 2, 'Market Research', 'Medium');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (20, 2, 'Market research done.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (7, 2, 'Researcher');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (1, 1, 'Director', '2012-10-10');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (2, 1, 'Junior Res', '2024-01-20');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (20, 1, 'Analyze findings.');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (7, 1, 'Competitive Analysis', 'High');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (21, 1, 'Competitor report ready.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (7, 1, 'Analyst');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (1, 1, 'Chief', '2011-01-01');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (2, 1, 'Analyst', '2024-01-25');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (21, 2, 'Adding charts.');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (7, 2, 'Summary Report', 'Medium');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (22, 2, 'Report submitted.');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (7, 1, 'Executive Review', 'High');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (23, 1, 'Review finished.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (7, 2, 'Editor');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (1, 1, 'Lead', '2010-09-09');
INSERT INTO team_members (user_id, department_id, role_title, joined_date) VALUES (2, 1, 'Writer', '2024-02-01');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (23, 2, 'Archiving files.');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (7, 2, 'Archive Project', 'Low');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (24, 2, 'Project archived.');