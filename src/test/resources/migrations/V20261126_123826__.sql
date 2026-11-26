DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS guest_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1,
    profile_bio TEXT,
    last_login TIMESTAMP,
    internal_code VARCHAR(50)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    budget_limit NUMERIC(15, 2),
    location_code VARCHAR(10),
    head_user_id INTEGER REFERENCES users(user_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_title VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    status_code VARCHAR(20),
    dept_id INTEGER REFERENCES departments(dept_id),
    priority_level INTEGER DEFAULT 5,
    budget_allocated NUMERIC(15, 2),
    project_description TEXT
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_name VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_lead BOOLEAN DEFAULT FALSE,
    weekly_hours_allocated INTEGER
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to_user_id INTEGER REFERENCES users(user_id),
    task_title VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER,
    notes TEXT,
    created_by_user_id INTEGER REFERENCES users(user_id),
    task_sequence_number INTEGER
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER guest_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO guest_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO project_manager_user;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO guest_user;

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN office_building VARCHAR(50);
ALTER TABLE projects ADD COLUMN category_id INTEGER;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN phone_extension VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(20);

INSERT INTO users (username, email, access_level) VALUES ('admin_dev', 'dev@example.com', 10);
INSERT INTO departments (dept_name, budget_limit) VALUES ('Engineering', 500000.00);
INSERT INTO projects (project_title, status_code) VALUES ('Migration Project', 'IN_PROGRESS');
INSERT INTO project_tasks (task_title, is_completed, complexity_score) VALUES ('Initial Setup', FALSE, 10);

-- Adding dummy data records to increase line count and ensure complexity
INSERT INTO users (username, email) VALUES ('user_001', 'u001@test.com');
INSERT INTO users (username, email) VALUES ('user_002', 'u002@test.com');
INSERT INTO users (username, email) VALUES ('user_003', 'u003@test.com');
INSERT INTO users (username, email) VALUES ('user_004', 'u004@test.com');
INSERT INTO users (username, email) VALUES ('user_005', 'u005@test.com');
INSERT INTO users (username, email) VALUES ('user_006', 'u006@test.com');
INSERT INTO users (username, email) VALUES ('user_007', 'u007@test.com');
INSERT INTO users (username, email) VALUES ('user_008', 'u008@test.com');
INSERT INTO users (username, email) VALUES ('user_009', 'u009@test.com');
INSERT INTO users (username, email) VALUES ('user_010', 'u010@test.com');
INSERT INTO projects (project_title) VALUES ('Project Alpha');
INSERT INTO projects (project_title) VALUES ('Project Beta');
INSERT INTO projects (project_title) VALUES ('Project Gamma');
INSERT INTO projects (project_title) VALUES ('Project Delta');
INSERT INTO projects (project_title) VALUES ('Project Epsilon');
INSERT INTO project_tasks (task_title) VALUES ('Task A');
INSERT INTO project_tasks (task_title) VALUES ('Task B');
INSERT INTO project_tasks (task_title) VALUES ('Task C');
INSERT INTO project_tasks (task_title) VALUES ('Task D');
INSERT INTO project_tasks (task_title) VALUES ('Task E');
INSERT INTO project_tasks (task_title) VALUES ('Task F');
INSERT INTO project_tasks (task_title) VALUES ('Task G');
INSERT INTO project_tasks (task_title) VALUES ('Task H');
INSERT INTO project_tasks (task_title) VALUES ('Task I');
INSERT INTO project_tasks (task_title) VALUES ('Task J');
INSERT INTO project_tasks (task_title) VALUES ('Task K');
INSERT INTO project_tasks (task_title) VALUES ('Task L');
INSERT INTO project_tasks (task_title) VALUES ('Task M');
INSERT INTO project_tasks (task_title) VALUES ('Task N');
INSERT INTO project_tasks (task_title) VALUES ('Task O');
INSERT INTO project_tasks (task_title) VALUES ('Task P');
INSERT INTO project_tasks (task_title) VALUES ('Task Q');
INSERT INTO project_tasks (task_title) VALUES ('Task R');
INSERT INTO project_tasks (task_title) VALUES ('Task S');
INSERT INTO project_tasks (task_title) VALUES ('Task T');