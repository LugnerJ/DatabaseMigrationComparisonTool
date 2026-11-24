DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_dependencies;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE department_members (
    member_id SERIAL PRIMARY KEY,
    dept_id INT NOT NULL REFERENCES departments(dept_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    role_title VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INT REFERENCES users(user_id),
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    title VARCHAR(100) NOT NULL,
    due_date DATE NOT NULL,
    description TEXT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    assigned_to INT REFERENCES users(user_id),
    title VARCHAR(150) NOT NULL,
    priority INT DEFAULT 1,
    estimated_hours INT,
    status VARCHAR(20) DEFAULT 'pending'
);

CREATE TABLE task_dependencies (
    dependency_id SERIAL PRIMARY KEY,
    task_id INT NOT NULL REFERENCES tasks(task_id),
    depends_on_task_id INT NOT NULL REFERENCES tasks(task_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT NOT NULL REFERENCES tasks(task_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL REFERENCES projects(project_id),
    user_id INT NOT NULL REFERENCES users(user_id),
    hours_allocated INT DEFAULT 0
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON users TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT ON user_profiles TO project_manager;
GRANT SELECT ON department_members TO project_manager;

GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, INSERT ON task_dependencies TO developer_user;
GRANT SELECT ON users TO developer_user;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN failed_attempts INT DEFAULT 0;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_milestones ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN internal_rank INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN parent_dept_id INT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN role_type VARCHAR(30);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(100);

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@company.com');
INSERT INTO departments (dept_name, location) VALUES ('Engineering', 'Building A');
INSERT INTO projects (name, start_date) VALUES ('Alpha Phase', '2023-01-01');

UPDATE tasks SET status = 'in_progress' WHERE priority > 5;
UPDATE departments SET budget = 500000.00 WHERE dept_name = 'Engineering';
UPDATE projects SET status = 'active' WHERE name = 'Alpha Phase';
UPDATE users SET is_active = TRUE WHERE username = 'admin_user';

INSERT INTO user_profiles (user_id, first_name, last_name) SELECT user_id, 'Admin', 'Root' FROM users WHERE username = 'admin_user';
INSERT INTO department_members (dept_id, user_id, role_title) SELECT dept_id, user_id, 'Lead' FROM departments, users WHERE dept_name = 'Engineering' AND username = 'admin_user';

ALTER TABLE tasks ADD COLUMN complexity_level INT;
ALTER TABLE projects ADD COLUMN confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN security_clearance_level INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN head_user_id INT;
ALTER TABLE tasks ADD COLUMN verification_required BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN target_market VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20) DEFAULT 'public';
ALTER TABLE project_assignments ADD COLUMN access_level INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN due_date DATE;

-- Placeholder for end of script stability
SELECT count(*) FROM users;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM departments;