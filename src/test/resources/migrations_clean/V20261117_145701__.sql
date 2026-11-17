DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    last_login TIMESTAMP WITH TIME ZONE,
    department VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id)
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(250) NOT NULL,
    priority INTEGER DEFAULT 0,
    estimated_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE,
    assigned_to INTEGER REFERENCES users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    content TEXT NOT NULL,
    author_id INTEGER REFERENCES users(user_id),
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(100),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON users TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON task_comments TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
INSERT INTO users (username, email, department) VALUES ('admin_user', 'admin@corp.com', 'IT');
INSERT INTO users (username, email, department) VALUES ('manager_user', 'manager@corp.com', 'Management');
INSERT INTO projects (name, description, budget, status, owner_id) VALUES ('Alpha', 'Legacy Upgrade', 50000.00, 'IN_PROGRESS', 1);
INSERT INTO projects (name, description, budget, status, owner_id) VALUES ('Beta', 'Market Research', 25000.00, 'PLANNING', 2);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Refactor Database', 5, 40);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Update Documentation', 2, 10);
INSERT INTO tasks (project_id, title, priority, estimated_hours) VALUES (2, 'Competitor Analysis', 3, 20);
INSERT INTO task_comments (task_id, content, author_id) VALUES (1, 'Started working on normalization', 1);
INSERT INTO task_comments (task_id, content, author_id) VALUES (1, 'Initial phase complete', 1);
INSERT INTO task_comments (task_id, content, author_id) VALUES (3, 'Need more data sources', 2);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Coordinator');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (2, 2, 'Analyst');
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN address TEXT;
ALTER TABLE users ADD COLUMN city VARCHAR(100);
ALTER TABLE users ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE users ADD COLUMN country VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE tasks ADD COLUMN due_date TIMESTAMP WITH TIME ZONE;
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN likes_count INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN note TEXT;
INSERT INTO users (username, email, department, phone_number) VALUES ('tester_user', 'test@corp.com', 'QA', '555-0101');
INSERT INTO projects (name, description, budget, status, owner_id, progress_percentage) VALUES ('Gamma', 'Quality Assurance', 10000.00, 'PENDING', 1, 0);
INSERT INTO tasks (project_id, title, priority, estimated_hours, created_by) VALUES (3, 'Regression Suite', 4, 100, 1);
INSERT INTO task_comments (task_id, content, author_id, is_flagged) VALUES (4, 'Regression started', 3, FALSE);
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (3, 3, 'QA Engineer');
UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'COMPLETED' WHERE name = 'Alpha';
UPDATE tasks SET completed = TRUE WHERE priority > 4;
UPDATE task_comments SET likes_count = likes_count + 1 WHERE task_id = 1;
UPDATE project_assignments SET note = 'Primary contact' WHERE role_name = 'Lead';
UPDATE users SET is_active = FALSE WHERE department = 'Sales';
UPDATE projects SET progress_percentage = 100 WHERE status = 'COMPLETED';
UPDATE tasks SET estimated_hours = estimated_hours + 5 WHERE project_id = 2;
UPDATE task_comments SET is_flagged = TRUE WHERE content LIKE '%error%';
UPDATE project_assignments SET is_active = FALSE WHERE joined_date < '2023-01-01';
UPDATE users SET department = 'Operations' WHERE department = 'Management';
UPDATE projects SET tags = 'Critical, Urgent' WHERE budget > 40000;
UPDATE tasks SET title = 'High Priority: ' || title WHERE priority > 3;
UPDATE task_comments SET content = 'Archived: ' || content WHERE posted_at < '2023-01-01';
UPDATE project_assignments SET role_name = 'Senior Lead' WHERE role_name = 'Lead';
UPDATE users SET phone_number = '000-0000' WHERE phone_number IS NULL;
UPDATE projects SET priority_level = 'High' WHERE budget > 30000;
UPDATE tasks SET due_date = CURRENT_TIMESTAMP + INTERVAL '7 days' WHERE due_date IS NULL;
UPDATE task_comments SET likes_count = 0 WHERE likes_count < 0;
UPDATE project_assignments SET note = 'Assigned for testing' WHERE project_id = 3;
UPDATE users SET city = 'New York' WHERE department = 'IT';
UPDATE projects SET tags = 'Internal' WHERE owner_id = 1;
UPDATE tasks SET title = UPPER(title) WHERE completed = TRUE;
UPDATE task_comments SET content = 'Review needed' WHERE author_id = 3;
UPDATE project_assignments SET joined_date = '2023-05-01' WHERE joined_date IS NULL;
UPDATE users SET country = 'USA' WHERE country IS NULL;
UPDATE projects SET description = description || ' - Phase 1' WHERE status = 'PENDING';
UPDATE tasks SET priority = 1 WHERE priority = 0;
UPDATE task_comments SET author_id = 1 WHERE author_id IS NULL;
UPDATE project_assignments SET is_active = TRUE WHERE is_active IS NULL;
UPDATE users SET postal_code = '10001' WHERE city = 'New York';
UPDATE projects SET status = 'ACTIVE' WHERE status = 'IN_PROGRESS';
UPDATE tasks SET completed = FALSE WHERE completed IS NULL;
UPDATE task_comments SET posted_at = CURRENT_TIMESTAMP WHERE posted_at IS NULL;
UPDATE project_assignments SET note = 'None' WHERE note IS NULL;
UPDATE users SET address = '123 Main St' WHERE address IS NULL;
UPDATE projects SET priority_level = 'Medium' WHERE priority_level IS NULL;
UPDATE tasks SET created_by = 1 WHERE created_by IS NULL;
UPDATE task_comments SET is_flagged = FALSE WHERE is_flagged IS NULL;
UPDATE project_assignments SET user_id = 1 WHERE user_id IS NULL;
UPDATE users SET access_level = 2 WHERE department = 'IT';
UPDATE projects SET budget = budget * 1.1 WHERE budget < 20000;
UPDATE tasks SET estimated_hours = 0 WHERE estimated_hours < 0;
UPDATE task_comments SET likes_count = 1 WHERE likes_count IS NULL;
UPDATE project_assignments SET role_name = 'Junior' WHERE role_name IS NULL;
UPDATE users SET username = LOWER(username);
UPDATE projects SET name = INITCAP(name);
UPDATE tasks SET title = TRIM(title);
UPDATE task_comments SET content = LTRIM(content);
UPDATE project_assignments SET role_name = RTRIM(role_name);
UPDATE users SET email = LOWER(email);
UPDATE projects SET tags = LOWER(tags);
UPDATE tasks SET title = REPLACE(title, ' ', '_');
UPDATE task_comments SET content = REPLACE(content, ' ', '_');
UPDATE project_assignments SET note = 'Updated' WHERE note = 'None';
UPDATE users SET department = 'Operations' WHERE department = 'IT';
UPDATE projects SET tags = 'High-Value' WHERE budget > 40000;
UPDATE tasks SET priority = 10 WHERE title LIKE '%URGENT%';
UPDATE task_comments SET likes_count = 5 WHERE likes_count > 10;
UPDATE project_assignments SET is_active = FALSE WHERE joined_date < '2023-06-01';