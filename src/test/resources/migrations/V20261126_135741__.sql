DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS junior_dev_user;
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20)
);
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2)
);
CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES system_users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    role_title VARCHAR(50),
    hire_date DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_score INTEGER
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(150),
    due_date DATE,
    status VARCHAR(20)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    title VARCHAR(200),
    task_description TEXT,
    difficulty_rating INTEGER,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    member_id INTEGER REFERENCES team_members(member_id),
    assigned_role VARCHAR(50),
    allocation_percentage INTEGER
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON system_users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT ON departments TO junior_dev_user;
GRANT SELECT ON team_members TO junior_dev_user;
GRANT SELECT, INSERT ON task_comments TO junior_dev_user;
ALTER TABLE projects ADD COLUMN version_tag VARCHAR(20);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE system_users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Floor 1', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Design', 'Floor 2', 250000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Marketing', 'Floor 3', 300000.00);
INSERT INTO system_users (username, email, access_level) VALUES ('admin_user', 'admin@corp.com', 99);
INSERT INTO system_users (username, email, access_level) VALUES ('manager_user', 'manager@corp.com', 50);
INSERT INTO system_users (username, email, access_level) VALUES ('dev_user', 'dev@corp.com', 10);
INSERT INTO projects (project_name, description, start_date, priority_score) VALUES ('Migration Project', 'System upgrade', '2024-01-01', 10);
INSERT INTO project_milestones (project_id, title, due_date, status) VALUES (1, 'Alpha Release', '2025-01-01', 'Planned');
INSERT INTO project_milestones (project_id, title, due_date, status) VALUES (1, 'Beta Release', '2025-06-01', 'Planned');
INSERT INTO tasks (project_id, assigned_to, title, difficulty_rating, estimated_hours) VALUES (1, 1, 'Database Schema Setup', 5, 20);
INSERT INTO tasks (project_id, assigned_to, title, difficulty_rating, estimated_hours) VALUES (1, 2, 'API Implementation', 8, 40);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Initial migration created.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Reviewing the API endpoints.');
INSERT INTO team_members (user_id, dept_id, role_title, hire_date) VALUES (1, 1, 'Senior Dev', '2020-01-01');
INSERT INTO team_members (user_id, dept_id, role_title, hire_date) VALUES (2, 1, 'Tech Lead', '2019-05-15');
INSERT INTO team_members (user_id, dept_id, role_title, hire_date) VALUES (3, 2, 'Designer', '2021-02-10');
INSERT INTO project_assignments (project_id, member_id, assigned_role, allocation_percentage) VALUES (1, 1, 'Lead', 100);
INSERT INTO project_assignments (project_id, member_id, assigned_role, allocation_percentage) VALUES (1, 2, 'Developer', 100);
INSERT INTO project_assignments (project_id, member_id, assigned_role, allocation_percentage) VALUES (1, 3, 'Consultant', 25);
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (1, 'John', 'Doe', 'System Administrator');
INSERT INTO user_profiles (user_id, first_name, last_name, bio) VALUES (2, 'Jane', 'Smith', 'Project Manager');
UPDATE departments SET budget = 550000.00 WHERE dept_name = 'Engineering';
UPDATE tasks SET severity = 'Critical' WHERE difficulty_rating > 7;
UPDATE tasks SET severity = 'Low' WHERE difficulty_rating <= 7;
INSERT INTO projects (project_name, description, start_date, priority_score) VALUES ('Secondary Project', 'Maintenance', '2024-02-01', 5);
UPDATE projects SET version_tag = 'v1.0.0', category = 'Infrastructure' WHERE project_id = 1;
UPDATE projects SET version_tag = 'v0.1.0', category = 'Support' WHERE project_id = 2;
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 2;
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 3, 'Noted.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 3, 'Still working on it.');
UPDATE tasks SET estimated_hours = estimated_hours + 5 WHERE severity = 'Critical';
UPDATE user_profiles SET bio = 'Senior Systems Engineer' WHERE user_id = 1;
INSERT INTO tasks (project_id, assigned_to, title, difficulty_rating, estimated_hours) VALUES (2, 3, 'Documentation', 2, 10);
UPDATE tasks SET severity = 'Low' WHERE task_id = 3;
INSERT INTO project_milestones (project_id, title, due_date, status) VALUES (2, 'Draft Initial', '2024-03-01', 'Done');
UPDATE team_members SET role_title = 'Chief Architect' WHERE member_id = 1;
UPDATE system_users SET is_active = FALSE WHERE username = 'dev_user' AND access_level < 20;
UPDATE projects SET priority_score = 15 WHERE project_name = 'Migration Project';
UPDATE user_profiles SET phone_number = '555-0101' WHERE user_id = 1;
UPDATE user_profiles SET phone_number = '555-0102' WHERE user_id = 2;
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Documentation added.');
UPDATE departments SET office_location = 'Floor 4' WHERE dept_name = 'Marketing';
UPDATE system_users SET username = 'admin_super' WHERE username = 'admin_user';
UPDATE projects SET description = 'System upgrade and cloud migration' WHERE project_id = 1;
UPDATE tasks SET title = 'Database Schema Initialization' WHERE task_id = 1;
UPDATE project_assignments SET allocation_percentage = 50 WHERE assignment_id = 3;
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Finalizing the schema changes.');
UPDATE system_users SET email = 'admin.super@corp.com' WHERE username = 'admin_super';
UPDATE team_members SET hire_date = '2020-01-02' WHERE member_id = 1;
UPDATE projects SET category = 'Legacy' WHERE project_id = 2;
UPDATE tasks SET estimated_hours = 25 WHERE task_id = 1;
UPDATE user_profiles SET date_of_birth = '1985-05-20' WHERE user_id = 1;
UPDATE user_profiles SET date_of_birth = '1990-08-15' WHERE user_id = 2;
UPDATE projects SET end_date = '2025-12-31' WHERE project_id = 1;
UPDATE tasks SET severity = 'Medium' WHERE difficulty_rating = 5;
UPDATE departments SET budget = 600000.00 WHERE dept_name = 'Engineering';
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 3;
UPDATE project_milestones SET status = 'Completed' WHERE milestone_id = 1;
UPDATE projects SET priority_score = 12 WHERE project_id = 1;
UPDATE tasks SET difficulty_rating = 6 WHERE task_id = 1;
UPDATE project_assignments SET assigned_role = 'Principal Lead' WHERE assignment_id = 1;
UPDATE system_users SET is_active = TRUE WHERE user_id = 3;
UPDATE projects SET description = 'Maintenance cycle' WHERE project_id = 2;
UPDATE tasks SET title = 'API Implementation Phase 1' WHERE task_id = 2;
UPDATE user_profiles SET bio = 'Lead Developer' WHERE user_id = 3;
UPDATE projects SET start_date = '2024-01-05' WHERE project_id = 1;
UPDATE project_milestones SET status = 'In Progress' WHERE milestone_id = 2;
UPDATE departments SET budget = 260000.00 WHERE dept_name = 'Design';
UPDATE team_members SET hire_date = '2021-02-11' WHERE member_id = 3;
UPDATE system_users SET access_level = 2 WHERE user_id = 3;
UPDATE tasks SET severity = 'Low' WHERE task_id = 3;
UPDATE projects SET end_date = '2024-12-01' WHERE project_id = 2;
UPDATE project_assignments SET allocation_percentage = 100 WHERE assignment_id = 3;
UPDATE task_comments SET content = 'Refining migration steps.' WHERE comment_id = 1;
UPDATE user_profiles SET phone_number = '555-0999' WHERE user_id = 3;
UPDATE projects SET version_tag = 'v1.0.1' WHERE project_id = 1;
UPDATE departments SET office_location = 'Floor 5' WHERE dept_name = 'Marketing';
UPDATE system_users SET email = 'dev.new@corp.com' WHERE user_id = 3;
UPDATE tasks SET difficulty_rating = 9 WHERE task_id = 2;
UPDATE projects SET priority_score = 6 WHERE project_id = 2;
UPDATE team_members SET role_title = 'Senior Designer' WHERE member_id = 3;
UPDATE tasks SET severity = 'Critical' WHERE task_id = 2;
UPDATE user_profiles SET bio = 'Tech Lead and Manager' WHERE user_id = 2;
UPDATE project_milestones SET status = 'Delayed' WHERE milestone_id = 2;
UPDATE tasks SET estimated_hours = 45 WHERE task_id = 2;
UPDATE projects SET category = 'Corporate' WHERE project_id = 1;
UPDATE project_assignments SET assigned_role = 'Lead Developer' WHERE assignment_id = 2;
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 2;
UPDATE departments SET budget = 310000.00 WHERE dept_name = 'Marketing';
UPDATE projects SET end_date = '2025-01-01' WHERE project_id = 1;
UPDATE tasks SET title = 'Updated API specs' WHERE task_id = 2;
UPDATE system_users SET access_level = 51 WHERE user_id = 2;
UPDATE projects SET priority_score = 11 WHERE project_id = 1;
UPDATE user_profiles SET date_of_birth = '1982-12-12' WHERE user_id = 3;
UPDATE tasks SET difficulty_rating = 4 WHERE task_id = 3;
UPDATE project_milestones SET title = 'Beta Stage' WHERE milestone_id = 2;
UPDATE team_members SET role_title = 'Senior Tech Lead' WHERE member_id = 2;
UPDATE tasks SET severity = 'Low' WHERE task_id = 1;
UPDATE projects SET description = 'Core System upgrade' WHERE project_id = 1;
UPDATE system_users SET username = 'lead_manager' WHERE user_id = 2;
UPDATE departments SET budget = 575000.00 WHERE dept_name = 'Engineering';
UPDATE project_assignments SET allocation_percentage = 90 WHERE assignment_id = 2;
UPDATE task_comments SET content = 'Reviewed.' WHERE comment_id = 2;
UPDATE projects SET category = 'Enterprise' WHERE project_id = 1;
UPDATE system_users SET email = 'lead.manager@corp.com' WHERE user_id = 2;
UPDATE tasks SET estimated_hours = 22 WHERE task_id = 1;
UPDATE project_milestones SET due_date = '2025-06-15' WHERE milestone_id = 2;
UPDATE team_members SET hire_date = '2019-05-16' WHERE member_id = 2;
UPDATE projects SET priority_score = 9 WHERE project_id = 2;
UPDATE user_profiles SET bio = 'Lead Manager' WHERE user_id = 2;
UPDATE tasks SET severity = 'Medium' WHERE task_id = 1;
UPDATE projects SET version_tag = 'v1.0.2' WHERE project_id = 1;
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 1;
UPDATE tasks SET difficulty_rating = 5 WHERE task_id = 1;
UPDATE project_assignments SET assigned_role = 'Lead' WHERE assignment_id = 1;
UPDATE departments SET office_location = 'Floor 1 B' WHERE dept_name = 'Engineering';
UPDATE projects SET end_date = '2025-02-01' WHERE project_id = 2;
UPDATE system_users SET is_active = TRUE WHERE user_id = 1;
UPDATE tasks SET title = 'Database Setup Final' WHERE task_id = 1;
UPDATE project_milestones SET status = 'Planned' WHERE milestone_id = 2;
UPDATE project_assignments SET allocation_percentage = 95 WHERE assignment_id = 1;
UPDATE task_comments SET content = 'Done.' WHERE comment_id = 3;
UPDATE user_profiles SET phone_number = '555-0105' WHERE user_id = 2;
UPDATE projects SET description = 'Major System upgrade' WHERE project_id = 1;
UPDATE system_users SET access_level = 100 WHERE user_id = 1;
UPDATE tasks SET estimated_hours = 21 WHERE task_id = 1;
UPDATE projects SET category = 'Core' WHERE project_id = 1;
UPDATE team_members SET role_title = 'Lead Architect' WHERE member_id = 1;
UPDATE projects SET priority_score = 14 WHERE project_id = 1;
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE user_id = 2;
UPDATE tasks SET severity = 'Low' WHERE task_id = 1;
UPDATE departments SET budget = 580000.00 WHERE dept_name = 'Engineering'