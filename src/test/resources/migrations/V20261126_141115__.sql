DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;
CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    department_code VARCHAR(50)
);
CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(id),
    role_title VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE,
    performance_rating NUMERIC(3, 2),
    is_full_time BOOLEAN
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority_rank INTEGER,
    project_lead_id INTEGER REFERENCES users(id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500),
    description TEXT,
    assigned_to INTEGER REFERENCES users(id),
    status VARCHAR(50),
    estimated_hours INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(id),
    assignment_role VARCHAR(100),
    allocated_percentage INTEGER
);
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO users (username, email, department_code) VALUES ('admin_user', 'admin@enterprise.com', 'MGMT');
INSERT INTO projects (project_name, budget, priority_rank) VALUES ('Alpha Migration', 50000.00, 1);
INSERT INTO projects (project_name, budget, priority_rank) VALUES ('Beta Integration', 75000.00, 2);
INSERT INTO projects (project_name, budget, priority_rank) VALUES ('Gamma Analytics', 120000.00, 3);
INSERT INTO projects (project_name, budget, priority_rank) VALUES ('Delta Security', 95000.00, 1);
INSERT INTO projects (project_name, budget, priority_rank) VALUES ('Epsilon Cloud', 200000.00, 2);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Initial Setup', 'OPEN', 10);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (1, 'Database Schema', 'IN_PROGRESS', 40);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (2, 'API Gateway', 'OPEN', 60);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Starting the migration process now.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial phase completed successfully.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 1, 'Need more resources for this task.');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN severity_level INTEGER;
ALTER TABLE projects ADD COLUMN region_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN is_locked BOOLEAN DEFAULT FALSE;
ALTER TABLE team_members ADD COLUMN office_location VARCHAR(100);
ALTER TABLE team_members ADD COLUMN skills TEXT;
ALTER TABLE project_assignments ADD COLUMN notes TEXT;
INSERT INTO users (username, email, department_code) VALUES ('dev_user_01', 'dev01@enterprise.com', 'ENG');
INSERT INTO users (username, email, department_code) VALUES ('dev_user_02', 'dev02@enterprise.com', 'ENG');
INSERT INTO users (username, email, department_code) VALUES ('manager_01', 'mgr01@enterprise.com', 'MGMT');
INSERT INTO team_members (user_id, role_title, performance_rating, is_full_time) VALUES (2, 'Senior Developer', 4.5, TRUE);
INSERT INTO team_members (user_id, role_title, performance_rating, is_full_time) VALUES (3, 'Junior Developer', 4.0, TRUE);
INSERT INTO team_members (user_id, role_title, performance_rating, is_full_time) VALUES (4, 'Project Manager', 4.8, TRUE);
INSERT INTO project_assignments (project_id, user_id, assignment_role, allocated_percentage) VALUES (1, 2, 'Lead', 100);
INSERT INTO project_assignments (project_id, user_id, assignment_role, allocated_percentage) VALUES (1, 3, 'Support', 50);
INSERT INTO project_assignments (project_id, user_id, assignment_role, allocated_percentage) VALUES (2, 2, 'Consultant', 25);
UPDATE projects SET is_locked = TRUE WHERE budget > 100000;
UPDATE tasks SET severity_level = 1 WHERE status = 'OPEN';
UPDATE tasks SET severity_level = 2 WHERE status = 'IN_PROGRESS';
UPDATE users SET is_active = TRUE WHERE department_code = 'ENG';
UPDATE projects SET region_code = 'US-EAST' WHERE priority_rank = 1;
UPDATE projects SET region_code = 'EU-WEST' WHERE priority_rank = 2;
UPDATE projects SET region_code = 'APAC' WHERE priority_rank = 3;
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (3, 'Data Warehouse', 'OPEN', 120);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (3, 'ETL Pipeline', 'OPEN', 80);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (4, 'Firewall Config', 'OPEN', 30);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (4, 2, 'Planning the ETL sequence.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (5, 2, 'Schema definition reviewed.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (6, 3, 'Security audit scheduled.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 4, 'Progress looks good.');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (3, 4, 'Focus on performance metrics.');
INSERT INTO team_members (user_id, role_title, performance_rating, is_full_time) VALUES (1, 'Admin Lead', 5.0, TRUE);
INSERT INTO project_assignments (project_id, user_id, assignment_role, allocated_percentage) VALUES (3, 4, 'Lead', 100);
INSERT INTO project_assignments (project_id, user_id, assignment_role, allocated_percentage) VALUES (4, 3, 'Support', 75);
INSERT INTO project_assignments (project_id, user_id, assignment_role, allocated_percentage) VALUES (5, 2, 'Lead', 100);
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE users SET phone_number = '555-0101' WHERE id = 1;
UPDATE users SET phone_number = '555-0102' WHERE id = 2;
UPDATE users SET phone_number = '555-0103' WHERE id = 3;
UPDATE users SET phone_number = '555-0104' WHERE id = 4;
UPDATE tasks SET due_date = CURRENT_DATE + INTERVAL '7 days' WHERE status = 'OPEN';
UPDATE tasks SET due_date = CURRENT_DATE + INTERVAL '1 day' WHERE status = 'IN_PROGRESS';
INSERT INTO projects (project_name, budget, priority_rank) VALUES ('Zephyr R&D', 500000.00, 1);
INSERT INTO project_assignments (project_id, user_id, assignment_role, allocated_percentage) VALUES (6, 1, 'Executive', 100);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (6, 'Core Engine', 'OPEN', 500);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (7, 4, 'R&D initiative started.');
UPDATE projects SET is_locked = FALSE WHERE project_id = 6;
UPDATE team_members SET office_location = 'New York' WHERE user_id = 1;
UPDATE team_members SET office_location = 'London' WHERE user_id = 2;
UPDATE team_members SET office_location = 'Tokyo' WHERE user_id = 3;
UPDATE team_members SET office_location = 'Berlin' WHERE user_id = 4;
UPDATE team_members SET skills = 'SQL, Postgres, Python' WHERE user_id = 2;
UPDATE team_members SET skills = 'Java, Spring, Angular' WHERE user_id = 3;
UPDATE team_members SET skills = 'Management, Agile, Scrum' WHERE user_id = 4;
UPDATE project_assignments SET notes = 'Primary responsibility' WHERE assignment_id = 1;
UPDATE project_assignments SET notes = 'Support role' WHERE assignment_id = 2;
UPDATE project_assignments SET notes = 'Consultation services' WHERE assignment_id = 3;
UPDATE project_assignments SET notes = 'Reporting' WHERE assignment_id = 4;
UPDATE project_assignments SET notes = 'Technical backup' WHERE assignment_id = 5;
UPDATE project_assignments SET notes = 'Design' WHERE assignment_id = 6;
UPDATE project_assignments SET notes = 'Executive Oversight' WHERE assignment_id = 7;
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (6, 'Memory Optimization', 'OPEN', 200);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (8, 2, 'Optimization is the priority.');
UPDATE projects SET start_date = CURRENT_DATE WHERE budget > 50000;
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '1 year' WHERE budget > 50000;
UPDATE projects SET start_date = CURRENT_DATE WHERE budget <= 50000;
UPDATE projects SET end_date = CURRENT_DATE + INTERVAL '6 months' WHERE budget <= 50000;
UPDATE team_members SET performance_rating = 5.0 WHERE performance_rating > 4.8;
UPDATE users SET access_level = 9 WHERE username = 'admin_user';
UPDATE users SET access_level = 5 WHERE department_code = 'ENG';
UPDATE users SET access_level = 2 WHERE department_code = 'MGMT' AND username != 'admin_user';
UPDATE projects SET priority_rank = 0 WHERE project_name LIKE '%Security%';
UPDATE tasks SET severity_level = 5 WHERE title LIKE '%Core%';
UPDATE tasks SET severity_level = 4 WHERE title LIKE '%Memory%';
UPDATE tasks SET severity_level = 3 WHERE title LIKE '%API%';
UPDATE task_comments SET comment_text = 'Updated status' WHERE comment_text IS NULL;
UPDATE projects SET is_locked = TRUE WHERE project_name = 'Epsilon Cloud';
UPDATE projects SET is_locked = FALSE WHERE project_name = 'Alpha Migration';
UPDATE users SET is_active = FALSE WHERE id = 4;
UPDATE team_members SET office_location = 'Remote' WHERE office_location = 'Berlin';
UPDATE team_members SET skills = 'Cloud, AWS, Kubernetes' WHERE user_id = 1;
UPDATE team_members SET skills = 'Bash, Linux, DevOps' WHERE user_id = 2;
INSERT INTO project_assignments (project_id, user_id, assignment_role, allocated_percentage) VALUES (6, 2, 'Support', 25);
INSERT INTO tasks (project_id, title, status, estimated_hours) VALUES (5, 'Cloud Setup', 'OPEN', 40);
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (9, 2, 'Standardizing cloud configuration.');
UPDATE tasks SET severity_level = 2 WHERE severity_level IS NULL;
UPDATE projects SET start_date = '2023-01-01' WHERE project_id = 1;
UPDATE projects SET end_date = '2023-12-31' WHERE project_id = 1;
UPDATE users SET email = 'admin@system.org' WHERE username = 'admin_user'