DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    role_name VARCHAR(100)
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id),
    first_name VARCHAR(255),
    last_name VARCHAR(255),
    bio TEXT,
    date_of_birth DATE,
    department VARCHAR(255),
    office_location VARCHAR(255)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    description TEXT,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    assignment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(100)
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    assigned_to INT REFERENCES users(user_id),
    due_date TIMESTAMP WITH TIME ZONE,
    priority INT,
    estimated_hours INT
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    user_id INT REFERENCES users(user_id),
    comment_text TEXT,
    comment_date TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    member_id INT REFERENCES project_members(member_id),
    hours_logged INT,
    note TEXT
);
CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE, DELETE ON users TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON user_profiles TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_members TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;
GRANT SELECT ON users TO developer_user;
GRANT SELECT, UPDATE ON project_tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO developer_user;
INSERT INTO users (username, email, role_name) VALUES ('admin_user', 'admin@corp.com', 'Admin');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Migration Alpha', 'Initial database setup', 50000.00, 'Planning');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Migration Beta', 'Secondary phase implementation', 75000.00, 'In Progress');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Migration Gamma', 'Security audit', 25000.00, 'Pending');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Migration Delta', 'Performance optimization', 100000.00, 'Backlog');
INSERT INTO projects (project_name, description, budget, status) VALUES ('Migration Epsilon', 'Legacy system decommission', 30000.00, 'Planning');
ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN difficulty_level VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN approved BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN preferred_language VARCHAR(10);
ALTER TABLE projects ADD COLUMN priority_score INT;
ALTER TABLE project_tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN reaction_code INT;
ALTER TABLE user_profiles ADD COLUMN access_level INT;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN quality_score INT;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE projects ADD COLUMN manager_id INT;
ALTER TABLE project_tasks ADD COLUMN sprint_id INT;
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE user_profiles ADD COLUMN address_line1 VARCHAR(255);
ALTER TABLE project_members ADD COLUMN allocated_percentage INT;
ALTER TABLE project_assignments ADD COLUMN verification_status VARCHAR(50);
ALTER TABLE users ADD COLUMN timezone VARCHAR(100);
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sequence_order INT;
ALTER TABLE task_comments ADD COLUMN visibility_setting VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE project_members ADD COLUMN engagement_start_date DATE;
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE users ADD COLUMN avatar_url VARCHAR(1024);
ALTER TABLE projects ADD COLUMN completion_percentage INT;
ALTER TABLE project_tasks ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN edited BOOLEAN DEFAULT FALSE;
ALTER TABLE user_profiles ADD COLUMN city VARCHAR(255);
ALTER TABLE project_members ADD COLUMN engagement_end_date DATE;
ALTER TABLE project_assignments ADD COLUMN payment_status VARCHAR(50);
ALTER TABLE users ADD COLUMN password_last_changed TIMESTAMP WITH TIME ZONE;
ALTER TABLE projects ADD COLUMN risk_assessment TEXT;
ALTER TABLE project_tasks ADD COLUMN blocked_by INT;
ALTER TABLE task_comments ADD COLUMN ip_address VARCHAR(45);
ALTER TABLE user_profiles ADD COLUMN postal_code VARCHAR(20);
ALTER TABLE project_members ADD COLUMN weekly_capacity_hours INT;
ALTER TABLE project_assignments ADD COLUMN milestone_ref VARCHAR(100)