DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP ROLE IF EXISTS admin_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance DECIMAL(15, 2) DEFAULT 0.00,
    last_login TIMESTAMP,
    bio TEXT,
    preferences TEXT
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE NOT NULL,
    end_date DATE,
    budget DECIMAL(18, 2),
    status VARCHAR(50) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    created_by INTEGER REFERENCES users_profiles(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_assigned VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(250) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours INTEGER
);
CREATE ROLE admin_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO admin_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO users_profiles (username, email, bio) VALUES ('admin_user', 'admin@example.com', 'System Administrator');
INSERT INTO users_profiles (username, email, bio) VALUES ('analyst_one', 'analyst@example.com', 'Data Analyst');
INSERT INTO projects (project_name, start_date, status, budget) VALUES ('Alpha Project', '2023-01-01', 'active', 50000.00);
INSERT INTO projects (project_name, start_date, status, budget) VALUES ('Beta Project', '2023-06-01', 'planned', 75000.00);
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 1, 'Manager');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 2, 'Contributor');
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Requirement Analysis', 2, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Database Design', 1, 60);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Initial Planning', 1, 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Documentation', 2, 10);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Scope Definition', 2, 15);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Frontend Setup', 1, 30);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Resource Allocation', 1, 5);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'QA Testing', 2, 25);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Deploy to Staging', 1, 8);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Stakeholder Meeting', 2, 2);
ALTER TABLE users_profiles ADD COLUMN internal_rating INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE projects ADD COLUMN security_classification VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_tasks ADD COLUMN difficulty_score INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
INSERT INTO users_profiles (username, email, bio) VALUES ('dev_user', 'dev@test.com', 'Developer');
INSERT INTO users_profiles (username, email, bio) VALUES ('qa_user', 'qa@test.com', 'QA Tester');
INSERT INTO users_profiles (username, email, bio) VALUES ('pm_user', 'pm@test.com', 'Product Manager');
INSERT INTO users_profiles (username, email, bio) VALUES ('support_user', 'support@test.com', 'Support');
INSERT INTO users_profiles (username, email, bio) VALUES ('sales_user', 'sales@test.com', 'Sales');
INSERT INTO users_profiles (username, email, bio) VALUES ('hr_user', 'hr@test.com', 'HR');
INSERT INTO users_profiles (username, email, bio) VALUES ('finance_user', 'finance@test.com', 'Finance');
INSERT INTO users_profiles (username, email, bio) VALUES ('legal_user', 'legal@test.com', 'Legal');
INSERT INTO users_profiles (username, email, bio) VALUES ('marketing_user', 'marketing@test.com', 'Marketing');
INSERT INTO users_profiles (username, email, bio) VALUES ('ceo_user', 'ceo@test.com', 'CEO');
UPDATE project_tasks SET difficulty_score = 5 WHERE estimated_hours > 20;
UPDATE project_tasks SET difficulty_score = 2 WHERE estimated_hours <= 20;
UPDATE project_tasks SET is_flagged = TRUE WHERE status = 'todo' AND estimated_hours > 50;
UPDATE projects SET security_classification = 'confidential' WHERE budget > 60000;
UPDATE projects SET version_number = 2 WHERE project_name LIKE 'Alpha%';
INSERT INTO project_members (project_id, user_id, role_assigned, is_lead) VALUES (1, 3, 'Dev', TRUE);
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 4, 'QA');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 5, 'PM');
UPDATE users_profiles SET internal_rating = 10 WHERE username = 'admin_user';
UPDATE users_profiles SET internal_rating = 8 WHERE username = 'analyst_one';
UPDATE users_profiles SET internal_rating = 7 WHERE username = 'dev_user';
UPDATE users_profiles SET internal_rating = 6 WHERE username = 'qa_user';
UPDATE users_profiles SET internal_rating = 9 WHERE username = 'pm_user';
UPDATE users_profiles SET internal_rating = 5 WHERE username = 'support_user';
UPDATE users_profiles SET internal_rating = 5 WHERE username = 'sales_user';
UPDATE users_profiles SET internal_rating = 8 WHERE username = 'hr_user';
UPDATE users_profiles SET internal_rating = 9 WHERE username = 'finance_user';
UPDATE users_profiles SET internal_rating = 9 WHERE username = 'legal_user';
UPDATE users_profiles SET internal_rating = 6 WHERE username = 'marketing_user';
UPDATE users_profiles SET internal_rating = 10 WHERE username = 'ceo_user';
ALTER TABLE users_profiles ADD COLUMN department VARCHAR(50);
UPDATE users_profiles SET department = 'IT' WHERE username IN ('admin_user', 'dev_user');
UPDATE users_profiles SET department = 'Data' WHERE username = 'analyst_one';
UPDATE users_profiles SET department = 'Management' WHERE username IN ('pm_user', 'ceo_user');
UPDATE users_profiles SET department = 'Operations' WHERE username = 'support_user';
UPDATE users_profiles SET department = 'HR' WHERE username = 'hr_user';
UPDATE users_profiles SET department = 'Finance' WHERE username = 'finance_user';
UPDATE users_profiles SET department = 'Legal' WHERE username = 'legal_user';
UPDATE users_profiles SET department = 'Marketing' WHERE username = 'marketing_user';
UPDATE users_profiles SET department = 'Quality' WHERE username = 'qa_user';
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, difficulty_score) VALUES (2, 'Budget Review', 7, 10, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, difficulty_score) VALUES (2, 'Legal Compliance', 8, 20, 4);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, difficulty_score) VALUES (1, 'Marketing Launch', 9, 30, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, difficulty_score) VALUES (2, 'HR Training', 6, 12, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours, difficulty_score) VALUES (1, 'Executive Summary', 10, 5, 5);
UPDATE project_tasks SET status = 'completed' WHERE task_name = 'Requirement Analysis';
UPDATE project_tasks SET status = 'in-progress' WHERE task_name = 'Database Design';
UPDATE projects SET end_date = '2023-12-31' WHERE project_name = 'Alpha Project';
UPDATE projects SET end_date = '2024-06-30' WHERE project_name = 'Beta Project';
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 6, 'Support');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 7, 'Finance');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 8, 'Legal');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (2, 9, 'Marketing');
INSERT INTO project_members (project_id, user_id, role_assigned) VALUES (1, 10, 'CEO');
ALTER TABLE project_tasks ADD COLUMN completion_percentage INTEGER DEFAULT 0;
UPDATE project_tasks SET completion_percentage = 100 WHERE status = 'completed';
UPDATE project_tasks SET completion_percentage = 50 WHERE status = 'in-progress';
UPDATE project_tasks SET completion_percentage = 0 WHERE status = 'todo';
ALTER TABLE users_profiles ADD COLUMN manager_id INTEGER REFERENCES users_profiles(user_id);
UPDATE users_profiles SET manager_id = 1 WHERE username IN ('dev_user', 'qa_user', 'support_user');
UPDATE users_profiles SET manager_id = 5 WHERE username IN ('analyst_one', 'marketing_user');
UPDATE users_profiles SET manager_id = 10 WHERE username IN ('pm_user', 'hr_user', 'finance_user', 'legal_user');
UPDATE users_profiles SET last_login = CURRENT_TIMESTAMP WHERE is_active = TRUE;
UPDATE project_tasks SET blocker_id = 1 WHERE task_name = 'Database Design';
UPDATE project_tasks SET blocker_id = 4 WHERE task_name = 'QA Testing';
UPDATE project_tasks SET blocker_id = 5 WHERE task_name = 'Scope Definition';
UPDATE project_tasks SET blocker_id = 8 WHERE task_name = 'Legal Compliance';
UPDATE project_tasks SET blocker_id = 7 WHERE task_name = 'Budget Review';
UPDATE project_tasks SET blocker_id = 9 WHERE task_name = 'Marketing Launch';
UPDATE project_tasks SET blocker_id = 6 WHERE task_name = 'HR Training';
UPDATE project_tasks SET blocker_id = 10 WHERE task_name = 'Executive Summary';
UPDATE projects SET status = 'active' WHERE project_name = 'Beta Project';
UPDATE users_profiles SET preferences = 'dark_mode' WHERE username = 'admin_user';
UPDATE users_profiles SET preferences = 'light_mode' WHERE username = 'analyst_one';
UPDATE users_profiles SET preferences = 'compact_view' WHERE username = 'dev_user';
UPDATE users_profiles SET preferences = 'expanded_view' WHERE username = 'qa_user';
UPDATE users_profiles SET preferences = 'dark_mode' WHERE username = 'pm_user';
UPDATE users_profiles SET preferences = 'light_mode' WHERE username = 'support_user';
UPDATE users_profiles SET preferences = 'compact_view' WHERE username = 'sales_user';
UPDATE users_profiles SET preferences = 'expanded_view' WHERE username = 'hr_user';
UPDATE users_profiles SET preferences = 'dark_mode' WHERE username = 'finance_user';
UPDATE users_profiles SET preferences = 'light_mode' WHERE username = 'legal_user';
UPDATE users_profiles SET preferences = 'compact_view' WHERE username = 'marketing_user';
UPDATE users_profiles SET preferences = 'expanded_view' WHERE username = 'ceo_user';