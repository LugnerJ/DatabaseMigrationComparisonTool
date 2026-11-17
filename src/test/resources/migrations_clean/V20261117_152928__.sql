DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(50) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    office_location VARCHAR(255),
    budget_limit NUMERIC(15, 2),
    department_head_id INTEGER
);
CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    status VARCHAR(50) DEFAULT 'active',
    created_on TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    role_type VARCHAR(50)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    priority_level INTEGER DEFAULT 1,
    owner_id INTEGER REFERENCES users_profiles(user_id),
    budget_allocated NUMERIC(15, 2),
    is_public BOOLEAN DEFAULT FALSE,
    description TEXT
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    status VARCHAR(50) DEFAULT 'todo',
    estimated_hours REAL,
    is_urgent BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    comment_text TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_internal BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_description VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE users_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON TABLE project_assignments TO project_manager;
GRANT SELECT ON TABLE departments TO developer_user;
GRANT SELECT ON TABLE users_profiles TO developer_user;
GRANT SELECT, UPDATE ON TABLE tasks TO developer_user;
GRANT SELECT, INSERT ON TABLE task_comments TO developer_user;
ALTER TABLE departments ADD COLUMN description_text TEXT;
ALTER TABLE departments ADD COLUMN updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN bio_data TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN blocker_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255)[];
ALTER TABLE task_comments ADD COLUMN reaction_count INTEGER DEFAULT 0;
ALTER TABLE task_comments ADD COLUMN parent_comment_id INTEGER REFERENCES task_comments(comment_id);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN access_level VARCHAR(50);
INSERT INTO departments (name, code, office_location, budget_limit) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget_limit) VALUES ('Marketing', 'MKT', 'Building B', 250000.00);
INSERT INTO users_profiles (username, email, role_type) VALUES ('john_doe', 'john@company.com', 'admin');
INSERT INTO users_profiles (username, email, role_type) VALUES ('jane_dev', 'jane@company.com', 'developer');
INSERT INTO projects (project_name, start_date, priority_level, budget_allocated) VALUES ('Migration Project', '2023-01-01', 5, 100000.00);
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (1, 'Initialize Database', 1, 'done');
INSERT INTO tasks (project_id, title, assigned_to, status) VALUES (1, 'Setup Schema', 2, 'in_progress');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (2, 2, 'Working on migrations');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Project Manager');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 2, 'Lead Developer');
UPDATE departments SET office_location = 'North Wing' WHERE code = 'ENG';
UPDATE users_profiles SET status = 'active' WHERE username = 'john_doe';
UPDATE projects SET progress_percentage = 25 WHERE project_name = 'Migration Project';
UPDATE tasks SET is_urgent = TRUE WHERE title = 'Setup Schema';
UPDATE task_comments SET reaction_count = 5 WHERE comment_id = 1;
UPDATE project_assignments SET access_level = 'full_access' WHERE role_description = 'Project Manager';