DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL,
    department VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50),
    last_login TIMESTAMP,
    office_location VARCHAR(100),
    phone_number VARCHAR(20)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    owner_id INTEGER REFERENCES users(user_id),
    priority INTEGER,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_level INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assignment_role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
INSERT INTO users (username, email, department, role) VALUES ('admin', 'admin@corp.com', 'IT', 'Admin');
INSERT INTO users (username, email, department, role) VALUES ('dev1', 'dev1@corp.com', 'Dev', 'Developer');
INSERT INTO projects (project_name, budget, status, owner_id) VALUES ('Alpha Phase', 50000.00, 'Ongoing', 1);
INSERT INTO tasks (project_id, assigned_to, task_title, estimated_hours) VALUES (1, 2, 'Setup Database', 10);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Initial schema design complete');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (1, 2, 'Lead Backend');
INSERT INTO users (username, email, department, role) VALUES ('manager1', 'mgr1@corp.com', 'Management', 'Manager');
INSERT INTO users (username, email, department, role) VALUES ('tester1', 'tst1@corp.com', 'QA', 'Tester');
INSERT INTO projects (project_name, budget, status, owner_id) VALUES ('Beta Phase', 75000.00, 'Planning', 3);
INSERT INTO tasks (project_id, assigned_to, task_title, estimated_hours) VALUES (2, 2, 'Fix Bugs', 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 2, 'Started working on unit tests');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (2, 2, 'QA Engineer');
INSERT INTO users (username, email, department, role) VALUES ('dev2', 'dev2@corp.com', 'Dev', 'Developer');
INSERT INTO projects (project_name, budget, status, owner_id) VALUES ('Gamma Phase', 25000.00, 'Review', 3);
INSERT INTO tasks (project_id, assigned_to, task_title, estimated_hours) VALUES (3, 5, 'Documentation', 5);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 5, 'Reviewing technical specs');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (3, 5, 'Technical Writer');
INSERT INTO users (username, email, department, role) VALUES ('hr1', 'hr1@corp.com', 'HR', 'HR');
INSERT INTO projects (project_name, budget, status, owner_id) VALUES ('Delta Phase', 10000.00, 'Pending', 6);
INSERT INTO tasks (project_id, assigned_to, task_title, estimated_hours) VALUES (4, 1, 'Compliance Check', 8);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (4, 1, 'Checking legal requirements');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (4, 1, 'Compliance Auditor');
INSERT INTO users (username, email, department, role) VALUES ('support1', 'sup1@corp.com', 'Support', 'Support');
INSERT INTO projects (project_name, budget, status, owner_id) VALUES ('Epsilon Phase', 40000.00, 'Ongoing', 7);
INSERT INTO tasks (project_id, assigned_to, task_title, estimated_hours) VALUES (5, 7, 'User Onboarding', 15);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (5, 7, 'Contacting new hires');
INSERT INTO project_assignments (project_id, user_id, assignment_role) VALUES (5, 7, 'HR Liaison');
ALTER TABLE users ADD COLUMN age INTEGER;
ALTER TABLE users ADD COLUMN performance_rating NUMERIC(3, 2);
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE users ADD COLUMN skill_set TEXT;
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE tasks ADD COLUMN sprint_id INTEGER;
ALTER TABLE task_comments ADD COLUMN attachments_path VARCHAR(500)