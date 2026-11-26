DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS junior_dev;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    user_id INTEGER PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hired_date DATE,
    performance_score INTEGER,
    status VARCHAR(20)
);
CREATE TABLE team_members (
    member_id INTEGER PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    role_description TEXT,
    access_level INTEGER,
    is_lead BOOLEAN DEFAULT FALSE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_rank INTEGER,
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    progress_percentage INTEGER
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    post_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_date DATE
);
CREATE ROLE manager_role;
CREATE ROLE analyst_role;
CREATE ROLE junior_dev WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT ON departments TO analyst_role;
GRANT SELECT ON users TO analyst_role;
GRANT SELECT ON projects TO manager_role;
GRANT INSERT, UPDATE, SELECT ON tasks TO manager_role;
GRANT SELECT ON tasks TO junior_dev;
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (1, 'Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_id, dept_name, location, budget) VALUES (2, 'Marketing', 'Building B', 250000.00);
INSERT INTO users (user_id, username, email, dept_id, hired_date, performance_score, status) VALUES (101, 'admin_user', 'admin@corp.com', 1, '2020-01-15', 95, 'ACTIVE');
INSERT INTO users (user_id, username, email, dept_id, hired_date, performance_score, status) VALUES (102, 'dev_user', 'dev@corp.com', 1, '2021-06-20', 88, 'ACTIVE');
INSERT INTO projects (project_id, title, description, start_date, end_date, priority_rank, owner_id) VALUES (1, 'Cloud Migration', 'Migrate on-prem servers', '2024-01-01', '2024-12-31', 1, 101);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, due_date, estimated_hours, progress_percentage) VALUES (5001, 1, 102, 'Setup VPC', '2024-02-01', 40, 10);
INSERT INTO tasks (task_id, project_id, assigned_to, task_name, due_date, estimated_hours, progress_percentage) VALUES (5002, 1, 102, 'Configure IAM', '2024-03-01', 20, 0);
INSERT INTO task_comments (comment_id, task_id, user_id, comment_text) VALUES (9001, 5001, 101, 'Please ensure security groups are restricted.');
INSERT INTO team_members (member_id, user_id, role_description, access_level, is_lead) VALUES (1, 101, 'Project Manager', 5, TRUE);
INSERT INTO team_members (member_id, user_id, role_description, access_level, is_lead) VALUES (2, 102, 'System Engineer', 3, FALSE);
INSERT INTO project_assignments (assignment_id, project_id, user_id, assignment_date) VALUES (1, 1, 102, '2024-01-05');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN compliance_flag BOOLEAN;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE team_members ADD COLUMN joined_date DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN;
ALTER TABLE project_assignments ADD COLUMN role_code VARCHAR(10);
UPDATE users SET status = 'INACTIVE' WHERE performance_score < 50;
UPDATE tasks SET progress_percentage = 100 WHERE due_date < CURRENT_DATE AND progress_percentage < 100;
UPDATE projects SET compliance_flag = TRUE WHERE priority_rank = 1;
UPDATE projects SET budget_estimate = 750000.00 WHERE title LIKE 'Cloud%';
UPDATE departments SET internal_code = 'ENG-01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT-01' WHERE dept_id = 2;
UPDATE team_members SET joined_date = '2023-01-01' WHERE member_id = 1;
UPDATE team_members SET joined_date = '2023-02-01' WHERE member_id = 2;
UPDATE task_comments SET is_flagged = FALSE WHERE comment_text IS NOT NULL;
UPDATE project_assignments SET role_code = 'DEV' WHERE user_id = 102;
UPDATE tasks SET difficulty_level = 5 WHERE estimated_hours > 30;
UPDATE tasks SET difficulty_level = 2 WHERE estimated_hours <= 30;
UPDATE users SET phone_number = '555-0100' WHERE user_id = 101;
UPDATE users SET phone_number = '555-0101' WHERE user_id = 102;
UPDATE users SET address = '123 Tech Lane' WHERE user_id = 101;
UPDATE users SET address = '456 Data Way' WHERE user_id = 102;