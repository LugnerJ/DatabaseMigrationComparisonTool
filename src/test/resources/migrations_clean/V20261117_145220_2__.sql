DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS app_users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS analyst_user;

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES app_users(user_id),
    bio TEXT,
    phone_number VARCHAR(20),
    address_line1 VARCHAR(255),
    city VARCHAR(100),
    postal_code VARCHAR(20)
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) UNIQUE NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    dept_id INT REFERENCES departments(dept_id),
    status VARCHAR(50)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES app_users(user_id),
    role_type VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority INT,
    due_date TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON app_users TO project_manager;
GRANT SELECT, INSERT, UPDATE ON users_profiles TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO project_manager;
GRANT SELECT ON departments TO project_manager;
GRANT SELECT ON app_users TO analyst_user;
GRANT SELECT ON projects TO analyst_user;
GRANT SELECT ON project_tasks TO analyst_user;

INSERT INTO departments (dept_name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (dept_name, budget, location) VALUES ('Marketing', 200000.00, 'Building B');
INSERT INTO departments (dept_name, budget, location) VALUES ('HR', 100000.00, 'Building C');

INSERT INTO app_users (username, email) VALUES ('alice_dev', 'alice@company.com');
INSERT INTO app_users (username, email) VALUES ('bob_mark', 'bob@company.com');
INSERT INTO app_users (username, email) VALUES ('charlie_hr', 'charlie@company.com');

INSERT INTO users_profiles (user_id, bio, city) VALUES (1, 'Senior Backend Developer', 'New York');
INSERT INTO users_profiles (user_id, bio, city) VALUES (2, 'Campaign Lead', 'San Francisco');
INSERT INTO users_profiles (user_id, bio, city) VALUES (3, 'Recruitment Specialist', 'Austin');

INSERT INTO projects (project_name, start_date, dept_id, status) VALUES ('Database Migration', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, dept_id, status) VALUES ('Q1 Branding', '2023-02-01', 2, 'Planning');
INSERT INTO projects (project_name, start_date, dept_id, status) VALUES ('Hiring Drive', '2023-03-01', 3, 'Active');

INSERT INTO project_tasks (project_id, title, priority, due_date) VALUES (1, 'Setup Tables', 1, '2023-04-01 12:00:00');
INSERT INTO project_tasks (project_id, title, priority, due_date) VALUES (1, 'Optimize Index', 2, '2023-04-05 12:00:00');
INSERT INTO project_tasks (project_id, title, priority, due_date) VALUES (2, 'Draft Copy', 1, '2023-04-10 12:00:00');
INSERT INTO project_tasks (project_id, title, priority, due_date) VALUES (3, 'Post Job Ads', 1, '2023-04-15 12:00:00');

INSERT INTO project_members (project_id, user_id, role_type) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (2, 2, 'Manager');
INSERT INTO project_members (project_id, user_id, role_type) VALUES (3, 3, 'Lead');

ALTER TABLE app_users ADD COLUMN is_verified BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN progress_pct INT DEFAULT 0;
ALTER TABLE departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE project_tasks ADD COLUMN estimated_hours INT DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN department_id INT REFERENCES departments(dept_id);
ALTER TABLE app_users ADD COLUMN internal_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE departments ADD COLUMN region VARCHAR(50);
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_tasks ADD COLUMN is_blocked BOOLEAN DEFAULT FALSE;
ALTER TABLE app_users ADD COLUMN password_hash TEXT;
ALTER TABLE users_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN owner_id INT REFERENCES app_users(user_id);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN assignee_id INT REFERENCES app_users(user_id);
ALTER TABLE app_users ADD COLUMN last_updated TIMESTAMP;
ALTER TABLE users_profiles ADD COLUMN date_of_birth DATE;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN office_number VARCHAR(10);
ALTER TABLE project_tasks ADD COLUMN completion_date TIMESTAMP;