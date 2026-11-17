DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS project_categories;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role VARCHAR(50) DEFAULT 'viewer',
    department VARCHAR(100),
    last_login TIMESTAMP,
    profile_data TEXT
);
CREATE TABLE project_categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL,
    description TEXT,
    priority_level INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    category_id INTEGER REFERENCES project_categories(category_id),
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    is_public BOOLEAN DEFAULT FALSE,
    project_status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    contribution_score INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES users(user_id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_priority VARCHAR(20)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_by INTEGER REFERENCES users(user_id),
    notes TEXT,
    assignment_date DATE
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT ON project_tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE users ADD COLUMN manager_id INTEGER;
ALTER TABLE users ADD COLUMN seniority_level INTEGER;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN version_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN security_clearance_level INTEGER;
ALTER TABLE projects ADD COLUMN repository_url TEXT;
ALTER TABLE project_tasks ADD COLUMN verification_status VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN reviewer_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN dependency_task_id INTEGER;
ALTER TABLE project_tasks ADD COLUMN milestone_flag BOOLEAN;
ALTER TABLE project_categories ADD COLUMN created_by_admin BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN completion_status VARCHAR(20);
ALTER TABLE project_assignments ADD COLUMN audit_log_id INTEGER;
ALTER TABLE users ALTER COLUMN email SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
INSERT INTO users (username, email, role) VALUES ('admin', 'admin@corp.com', 'admin');
INSERT INTO project_categories (category_name, priority_level) VALUES ('Software Development', 1);
INSERT INTO projects (title, category_id, project_status) VALUES ('Migration Project', 1, 'In Progress');
INSERT INTO project_tasks (project_id, task_name, task_priority) VALUES (1, 'Initial Schema Design', 'High');
INSERT INTO task_comments (task_id, user_id, content) VALUES (1, 1, 'Started design');
INSERT INTO project_assignments (project_id, assigned_by) VALUES (1, 1);
INSERT INTO project_members (project_id, user_id) VALUES (1, 1);
UPDATE users SET department = 'IT' WHERE username = 'admin';
UPDATE projects SET budget = 50000.00 WHERE title = 'Migration Project';
UPDATE project_tasks SET estimated_hours = 40 WHERE task_name = 'Initial Schema Design';
UPDATE project_categories SET description = 'All development projects' WHERE category_name = 'Software Development';
UPDATE project_members SET contribution_score = 100 WHERE project_id = 1;
UPDATE task_comments SET content = 'Design finalized' WHERE comment_id = 1;
UPDATE project_assignments SET notes = 'Assigned to dev team' WHERE assignment_id = 1;
INSERT INTO users (username, email) VALUES ('temp1', 'temp1@test.com');
INSERT INTO users (username, email) VALUES ('temp2', 'temp2@test.com');
INSERT INTO users (username, email) VALUES ('temp3', 'temp3@test.com');
INSERT INTO users (username, email) VALUES ('temp4', 'temp4@test.com');
INSERT INTO users (username, email) VALUES ('temp5', 'temp5@test.com');
INSERT INTO users (username, email) VALUES ('temp6', 'temp6@test.com');
INSERT INTO users (username, email) VALUES ('temp7', 'temp7@test.com');
INSERT INTO users (username, email) VALUES ('temp8', 'temp8@test.com');
INSERT INTO users (username, email) VALUES ('temp9', 'temp9@test.com');
INSERT INTO users (username, email) VALUES ('temp10', 'temp10@test.com')