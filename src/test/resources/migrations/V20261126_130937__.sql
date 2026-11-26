DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_role;
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP,
    login_count INT DEFAULT 0,
    failed_attempts INT DEFAULT 0
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT UNIQUE NOT NULL,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    avatar_url VARCHAR(255),
    birth_date DATE,
    phone_number VARCHAR(20),
    department VARCHAR(50),
    office_location VARCHAR(100),
    FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    priority INT,
    status VARCHAR(20),
    manager_id INT,
    created_by INT,
    FOREIGN KEY (manager_id) REFERENCES system_users(user_id),
    FOREIGN KEY (created_by) REFERENCES system_users(user_id)
);
CREATE TABLE project_milestones (
    milestone_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    title VARCHAR(100) NOT NULL,
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP,
    notes TEXT,
    FOREIGN KEY (project_id) REFERENCES projects(project_id)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    milestone_id INT,
    task_name VARCHAR(100) NOT NULL,
    task_description TEXT,
    assigned_to INT,
    difficulty_level INT,
    estimated_hours INT,
    actual_hours INT,
    task_type VARCHAR(20),
    priority VARCHAR(10),
    FOREIGN KEY (milestone_id) REFERENCES project_milestones(milestone_id),
    FOREIGN KEY (assigned_to) REFERENCES system_users(user_id)
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT NOT NULL,
    user_id INT NOT NULL,
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_edited BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (task_id) REFERENCES project_tasks(task_id),
    FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT NOT NULL,
    user_id INT NOT NULL,
    role_name VARCHAR(50),
    joined_date DATE,
    is_lead BOOLEAN DEFAULT FALSE,
    hourly_rate NUMERIC(10, 2),
    FOREIGN KEY (project_id) REFERENCES projects(project_id),
    FOREIGN KEY (user_id) REFERENCES system_users(user_id)
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_role WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON system_users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_milestones TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;
GRANT SELECT ON system_users TO developer_role;
GRANT SELECT ON user_profiles TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON project_milestones TO developer_role;
GRANT SELECT, UPDATE ON project_tasks TO developer_role;
GRANT SELECT, INSERT ON task_comments TO developer_role;
GRANT SELECT ON project_assignments TO developer_role;
ALTER TABLE system_users ADD COLUMN bio_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN display_name VARCHAR(100);
ALTER TABLE system_users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE user_profiles ADD COLUMN social_link VARCHAR(255);
ALTER TABLE user_profiles ADD COLUMN theme_preference VARCHAR(20);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_public BOOLEAN DEFAULT TRUE;
ALTER TABLE project_tasks ADD COLUMN due_at TIMESTAMP;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_tasks ADD COLUMN complexity_score INT;
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE project_assignments ADD COLUMN project_contribution_percentage INT;
ALTER TABLE project_assignments ADD COLUMN access_level INT;
ALTER TABLE project_milestones ADD COLUMN milestone_code VARCHAR(20);
ALTER TABLE project_milestones ADD COLUMN weight_factor INT;
INSERT INTO system_users (username, email) VALUES ('admin_user', 'admin@enterprise.com');
INSERT INTO projects (project_name, manager_id) VALUES ('Core System Migration', 1);
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'Super', 'Admin');
INSERT INTO project_tasks (task_name, task_type) VALUES ('Initial Setup', 'Infrastructure');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 1, 'Owner');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initiating migration process.');
INSERT INTO project_milestones (project_id, title) VALUES (1, 'Phase 1 Completion');
UPDATE system_users SET last_login = CURRENT_TIMESTAMP WHERE username = 'admin_user';
UPDATE projects SET status = 'IN_PROGRESS' WHERE project_name = 'Core System Migration';
UPDATE project_tasks SET priority = 'HIGH' WHERE task_name = 'Initial Setup';
UPDATE user_profiles SET department = 'IT' WHERE user_id = 1;
UPDATE project_assignments SET hourly_rate = 150.00 WHERE user_id = 1;
UPDATE task_comments SET is_edited = TRUE WHERE comment_id = 1;
UPDATE project_milestones SET notes = 'Milestone reached' WHERE milestone_id = 1;
INSERT INTO system_users (username, email) VALUES ('dev_user_01', 'dev01@company.com');
INSERT INTO system_users (username, email) VALUES ('dev_user_02', 'dev02@company.com');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'John', 'Doe');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Jane', 'Smith');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, user_id, role_name) VALUES (1, 3, 'Senior Developer');
UPDATE system_users SET login_count = 1 WHERE username = 'dev_user_01';
UPDATE system_users SET login_count = 1 WHERE username = 'dev_user_02';