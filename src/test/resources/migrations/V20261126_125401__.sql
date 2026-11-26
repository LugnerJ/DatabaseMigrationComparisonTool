DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS migration_admin;
DROP USER IF EXISTS report_user;
CREATE USER migration_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    department_id INT REFERENCES departments(id),
    hired_date DATE,
    salary NUMERIC(12, 2),
    is_admin BOOLEAN DEFAULT FALSE,
    bio TEXT
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    user_id INT REFERENCES users(id),
    project_id INT REFERENCES projects(id),
    role VARCHAR(100),
    joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (user_id, project_id)
);
CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    priority INT,
    due_date TIMESTAMP WITH TIME ZONE,
    assigned_to INT REFERENCES users(id),
    completed BOOLEAN DEFAULT FALSE
);
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO migration_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Human Resources', 'HR');
INSERT INTO departments (name, code) VALUES ('Finance', 'FIN');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO departments (name, code) VALUES ('Operations', 'OPS');
INSERT INTO users (username, email, department_id, hired_date, salary) VALUES ('alice', 'alice@corp.com', 1, '2020-01-15', 85000.00);
INSERT INTO users (username, email, department_id, hired_date, salary) VALUES ('bob', 'bob@corp.com', 1, '2021-03-22', 78000.00);
INSERT INTO users (username, email, department_id, hired_date, salary) VALUES ('charlie', 'charlie@corp.com', 2, '2019-06-10', 65000.00);
INSERT INTO users (username, email, department_id, hired_date, salary) VALUES ('diana', 'diana@corp.com', 3, '2022-11-05', 92000.00);
INSERT INTO users (username, email, department_id, hired_date, salary) VALUES ('eve', 'eve@corp.com', 4, '2023-01-12', 70000.00);
INSERT INTO projects (title, description, budget, start_date, status) VALUES ('Cloud Migration', 'Moving infra to AWS', 50000.00, '2024-01-01', 'ACTIVE');
INSERT INTO projects (title, description, budget, start_date, status) VALUES ('HR Portal', 'New employee onboarding site', 25000.00, '2024-02-01', 'PLANNING');
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Setup VPC', 1, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Database Migration', 2, 2);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (2, 'Design DB Schema', 1, 3);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN manager_id INT REFERENCES users(id);
ALTER TABLE project_tasks ADD COLUMN description TEXT;
INSERT INTO project_members (user_id, project_id, role) VALUES (1, 1, 'Lead Engineer');
INSERT INTO project_members (user_id, project_id, role) VALUES (2, 1, 'Support Engineer');
INSERT INTO project_members (user_id, project_id, role) VALUES (3, 2, 'Project Manager');
UPDATE users SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'COMPLETED' WHERE end_date < CURRENT_DATE;
DELETE FROM project_tasks WHERE completed = TRUE;
INSERT INTO users (username, email, department_id) VALUES ('guest', 'guest@corp.com', 5);
UPDATE projects SET manager_id = 1 WHERE title = 'Cloud Migration';
UPDATE projects SET manager_id = 3 WHERE title = 'HR Portal';
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (2, 'Review UI', 3, 3);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Final Test', 1, 1);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (1, 'Documentation', 4, 2);
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (2, 'User Testing', 2, 5);
UPDATE users SET phone_number = '555-0101' WHERE username = 'alice';
UPDATE users SET phone_number = '555-0102' WHERE username = 'bob';
UPDATE users SET phone_number = '555-0103' WHERE username = 'charlie';
INSERT INTO project_tasks (project_id, title, priority, assigned_to) VALUES (2, 'Stakeholder meeting', 1, 3);
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'alice';
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'bob';
UPDATE projects SET budget = budget + 5000 WHERE title = 'Cloud Migration';
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Cleanup temporary files', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Setup feedback form', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'SSL Certificate Renewal', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Firewall adjustment', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Legal review', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Update docs', 5);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Data migration', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'API hardening', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Load testing', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Training session', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Cost analysis', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Budget approval', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Server hardening', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Patching', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Compliance check', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Accessibility audit', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Integration tests', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Deployment script', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Rollback strategy', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Beta release', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Final production push', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Post deployment monitoring', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Public launch', 1);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Marketing blast', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Cloud monitoring config', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Alerting setup', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Dashboard creation', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Optimization pass', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Capacity planning', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Disaster recovery drill', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Feedback analysis', 2);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Report generation', 3);
INSERT INTO project_tasks (project_id, title, priority) VALUES (2, 'Team retrospective', 4);
INSERT INTO project_tasks (project_id, title, priority) VALUES (1, 'Lessons learned', 5)