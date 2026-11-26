DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS user_profiles;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE user_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login TIMESTAMP,
    login_count INTEGER DEFAULT 0,
    bio TEXT,
    preferences TEXT,
    account_status VARCHAR(50)
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    head_id INTEGER,
    established_date DATE,
    internal_code VARCHAR(20)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(200) NOT NULL,
    description TEXT,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES user_profiles(user_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES user_profiles(user_id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    details TEXT,
    due_date DATE,
    assigned_to INTEGER REFERENCES user_profiles(user_id),
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    task_type VARCHAR(50)
);

CREATE ROLE manager_role;
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!';

GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;
GRANT SELECT ON company_departments TO manager_role;
GRANT SELECT ON user_profiles TO developer_user;
GRANT SELECT, INSERT ON project_tasks TO developer_user;

ALTER TABLE user_profiles ADD COLUMN internal_key VARCHAR(100);
ALTER TABLE company_departments ADD COLUMN contact_email VARCHAR(255);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority_label VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN phone_number VARCHAR(30);
ALTER TABLE company_departments ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER;
ALTER TABLE project_tasks ADD COLUMN review_status VARCHAR(50);
ALTER TABLE user_profiles ADD COLUMN language_code VARCHAR(10);

INSERT INTO company_departments (dept_name, location, budget, established_date) VALUES ('Engineering', 'Building A', 500000.00, '2020-01-01');
INSERT INTO company_departments (dept_name, location, budget, established_date) VALUES ('Marketing', 'Building B', 250000.00, '2021-05-15');
INSERT INTO company_departments (dept_name, location, budget, established_date) VALUES ('Human Resources', 'Building C', 100000.00, '2019-11-20');
INSERT INTO user_profiles (username, email, account_status) VALUES ('admin_user', 'admin@corp.com', 'active');
INSERT INTO projects (title, status, priority_level) VALUES ('System Migration', 'In Progress', 1);
INSERT INTO projects (title, status, priority_level) VALUES ('Market Research', 'Planning', 2);
INSERT INTO project_tasks (title, is_completed, estimated_hours) VALUES ('Database Setup', FALSE, 20);
INSERT INTO project_tasks (title, is_completed, estimated_hours) VALUES ('API Design', FALSE, 40);
INSERT INTO project_tasks (title, is_completed, estimated_hours) VALUES ('Frontend Layout', FALSE, 30);
INSERT INTO project_tasks (title, is_completed, estimated_hours) VALUES ('Security Audit', FALSE, 50);
INSERT INTO project_tasks (title, is_completed, estimated_hours) VALUES ('Load Testing', FALSE, 25);

UPDATE company_departments SET contact_email = 'eng@corp.com' WHERE dept_name = 'Engineering';
UPDATE company_departments SET contact_email = 'mkt@corp.com' WHERE dept_name = 'Marketing';
UPDATE projects SET progress_percentage = 10 WHERE title = 'System Migration';
UPDATE projects SET category = 'IT' WHERE title = 'System Migration';
UPDATE user_profiles SET phone_number = '555-0101' WHERE username = 'admin_user';
UPDATE user_profiles SET language_code = 'en-US' WHERE username = 'admin_user';

INSERT INTO project_members (role_name, hours_allocated) VALUES ('Lead', 160);
INSERT INTO project_members (role_name, hours_allocated) VALUES ('Support', 80);

ALTER TABLE company_departments ALTER COLUMN internal_code SET DATA TYPE VARCHAR(50);
ALTER TABLE user_profiles ALTER COLUMN bio SET DATA TYPE VARCHAR(1000);
ALTER TABLE project_tasks ALTER COLUMN task_type SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN status SET DATA TYPE VARCHAR(100);
ALTER TABLE projects ALTER COLUMN title SET DATA TYPE VARCHAR(500);

GRANT manager_role TO developer_user;

CREATE INDEX idx_user_email ON user_profiles(email);
CREATE INDEX idx_project_dept ON projects(dept_id);
CREATE INDEX idx_task_project ON project_tasks(project_id);
CREATE INDEX idx_member_user ON project_members(user_id);
CREATE INDEX idx_dept_name ON company_departments(dept_name);
CREATE INDEX idx_task_due ON project_tasks(due_date);
CREATE INDEX idx_project_manager ON projects(manager_id);
CREATE INDEX idx_user_status ON user_profiles(account_status);
CREATE INDEX idx_project_status ON projects(status);
CREATE INDEX idx_task_status ON project_tasks(is_completed);

INSERT INTO user_profiles (username, email) VALUES ('dev_one', 'dev1@corp.com');
INSERT INTO user_profiles (username, email) VALUES ('dev_two', 'dev2@corp.com');
INSERT INTO user_profiles (username, email) VALUES ('manager_one', 'mgr1@corp.com');

UPDATE project_tasks SET priority_label = 'High' WHERE estimated_hours > 40;
UPDATE project_tasks SET priority_label = 'Medium' WHERE estimated_hours BETWEEN 20 AND 40;
UPDATE project_tasks SET priority_label = 'Low' WHERE estimated_hours < 20;

COMMIT;