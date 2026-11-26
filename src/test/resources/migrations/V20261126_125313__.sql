DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS user_profiles;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS admin_role;
DROP ROLE IF EXISTS app_user;
CREATE ROLE admin_role;
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    budget NUMERIC(15, 2),
    is_active BOOLEAN DEFAULT TRUE,
    manager_name VARCHAR(255),
    office_floor INTEGER,
    phone_extension INTEGER
);
CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    dept_id INTEGER REFERENCES departments(dept_id),
    role VARCHAR(50),
    hired_date DATE,
    salary INTEGER,
    is_admin BOOLEAN DEFAULT FALSE,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    bio TEXT,
    preferences JSON
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20),
    priority INTEGER,
    budget_allocated INTEGER,
    owner_id INTEGER REFERENCES user_profiles(user_id),
    client_name VARCHAR(255),
    is_public BOOLEAN DEFAULT FALSE,
    tags TEXT[],
    repo_url VARCHAR(500),
    jira_link VARCHAR(500)
);
CREATE TABLE project_members (
    membership_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    role_in_project VARCHAR(50),
    is_lead BOOLEAN DEFAULT FALSE,
    access_level INTEGER
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    created_by INTEGER REFERENCES user_profiles(user_id),
    due_date TIMESTAMP,
    completed_at TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    priority VARCHAR(10),
    complexity_score INTEGER,
    category VARCHAR(50),
    estimated_hours INTEGER,
    actual_hours INTEGER,
    comments TEXT,
    version_number INTEGER DEFAULT 1
);
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON user_profiles TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_members TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO app_user;
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO admin_role;
INSERT INTO departments (name, code, location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000);
INSERT INTO departments (name, code, location, budget) VALUES ('Human Resources', 'HR', 'Building B', 100000);
INSERT INTO user_profiles (username, email, first_name, last_name, dept_id) VALUES ('jdoe', 'jdoe@company.com', 'John', 'Doe', 1);
INSERT INTO user_profiles (username, email, first_name, last_name, dept_id) VALUES ('asmith', 'asmith@company.com', 'Alice', 'Smith', 1);
INSERT INTO projects (name, description, status, priority) VALUES ('Cloud Migration', 'Migrate on-prem servers to AWS', 'IN_PROGRESS', 1);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Design Architecture', 'HIGH', 40);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Setup VPC', 'MEDIUM', 20);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Migrate DB', 'HIGH', 100);
INSERT INTO project_tasks (project_id, title, priority, estimated_hours) VALUES (1, 'Final Testing', 'LOW', 30);
UPDATE departments SET budget = 550000 WHERE code = 'ENG';
UPDATE user_profiles SET role = 'Lead Engineer' WHERE username = 'jdoe';
UPDATE projects SET status = 'COMPLETED' WHERE name = 'Cloud Migration';
ALTER TABLE user_profiles ADD COLUMN active_flag BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN version_str VARCHAR(20);
ALTER TABLE project_tasks ADD COLUMN labels TEXT;
ALTER TABLE departments ADD COLUMN internal_mail_alias VARCHAR(100);
ALTER TABLE project_members ADD COLUMN notification_enabled BOOLEAN DEFAULT TRUE;
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO user_profiles (username, email) VALUES ('mscott', 'mscott@company.com');
INSERT INTO projects (name, status) VALUES ('Marketing Campaign 2024', 'PLANNED');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Draft Content');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Review Content');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Launch');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Analyze Metrics');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Optimize');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Final Report');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Close Campaign');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Archive Data');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Send Feedback');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Lessons Learned');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Celebrate');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Cleanup');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Close Tasks');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Verify');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Complete');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Finalize');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Submit');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Approve');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Log Hours');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Pay Invoices');
INSERT INTO project_tasks (project_id, title) VALUES (2, 'Close Project');