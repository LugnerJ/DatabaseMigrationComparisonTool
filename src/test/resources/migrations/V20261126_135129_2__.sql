DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS system_users;
DROP USER IF EXISTS application_manager;
DROP USER IF EXISTS report_viewer;
CREATE USER application_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER report_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE system_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    department_code VARCHAR(10)
);
CREATE TABLE user_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES system_users(user_id),
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    bio TEXT,
    date_of_birth DATE,
    phone_number VARCHAR(20),
    address_line_1 VARCHAR(100),
    city VARCHAR(50),
    postal_code VARCHAR(15),
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    budget INTEGER,
    status VARCHAR(20) DEFAULT 'planned',
    priority_level INTEGER DEFAULT 1,
    description TEXT,
    manager_id INTEGER REFERENCES system_users(user_id)
);
CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES system_users(user_id),
    role VARCHAR(50),
    joined_at DATE DEFAULT CURRENT_DATE
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES system_users(user_id),
    title VARCHAR(150),
    description TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    difficulty_score INTEGER DEFAULT 0
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES system_users(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_public BOOLEAN DEFAULT TRUE,
    is_flagged BOOLEAN DEFAULT FALSE
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_id INTEGER REFERENCES project_tasks(task_id),
    assigned_user_id INTEGER REFERENCES system_users(user_id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
ALTER TABLE system_users ADD COLUMN temporary_flag BOOLEAN DEFAULT FALSE;
ALTER TABLE system_users ADD COLUMN internal_note TEXT;
ALTER TABLE projects ADD COLUMN project_tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN sub_task_count INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN progress_percentage INTEGER DEFAULT 0;
GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO application_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO report_viewer;
INSERT INTO system_users (username, email, department_code) VALUES ('admin_user', 'admin@corp.com', 'IT');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Migration Project', '2023-01-01', 50000);
INSERT INTO system_users (username, email, department_code) VALUES ('dev_one', 'dev1@corp.com', 'DEV');
INSERT INTO system_users (username, email, department_code) VALUES ('dev_two', 'dev2@corp.com', 'DEV');
INSERT INTO system_users (username, email, department_code) VALUES ('qa_one', 'qa1@corp.com', 'QA');
INSERT INTO system_users (username, email, department_code) VALUES ('manager_one', 'man1@corp.com', 'MGMT');
INSERT INTO projects (project_name, start_date, budget) VALUES ('Cloud Infra', '2023-06-01', 100000);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Setup Database', 10);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (1, 'Configure Networking', 20);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Migrate Storage', 40);
INSERT INTO project_tasks (project_id, title, estimated_hours) VALUES (2, 'Update Policies', 5);
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Starting setup...');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 2, 'Networking issue detected');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 3, 'Data transfer in progress');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (4, 4, 'Policies approved');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (1, 'Super', 'Admin');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (2, 'Developer', 'One');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (3, 'Developer', 'Two');
INSERT INTO user_profiles (user_id, first_name, last_name) VALUES (4, 'Quality', 'Assurance');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 2, 'Lead');
INSERT INTO project_members (project_id, user_id, role) VALUES (1, 3, 'Contributor');
INSERT INTO project_members (project_id, user_id, role) VALUES (2, 4, 'Tester');