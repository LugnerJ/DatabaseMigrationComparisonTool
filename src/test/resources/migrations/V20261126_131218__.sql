DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS company_departments;
DROP TABLE IF EXISTS users_profiles;
DROP USER IF EXISTS service_app_user;
DROP USER IF EXISTS reporting_analyst;

CREATE USER service_app_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER reporting_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users_profiles (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_balance NUMERIC(15, 2) DEFAULT 0.00,
    login_count INTEGER DEFAULT 0,
    last_login TIMESTAMP,
    bio TEXT
);

CREATE TABLE company_departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    manager_id INTEGER REFERENCES users_profiles(user_id),
    budget NUMERIC(20, 2),
    location_code VARCHAR(10)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE NOT NULL,
    deadline DATE,
    dept_id INTEGER REFERENCES company_departments(dept_id),
    priority_level INTEGER DEFAULT 1,
    project_status VARCHAR(50) DEFAULT 'planned',
    total_allocated_hours INTEGER DEFAULT 0
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES users_profiles(user_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours NUMERIC(10, 2),
    actual_hours NUMERIC(10, 2)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES users_profiles(user_id),
    comment_body TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users_profiles(user_id),
    role_name VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);

ALTER TABLE users_profiles ADD COLUMN internal_rank INTEGER DEFAULT 0;
ALTER TABLE users_profiles ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users_profiles ADD COLUMN subscription_type VARCHAR(20) DEFAULT 'basic';
ALTER TABLE projects ADD COLUMN client_reference VARCHAR(100);
ALTER TABLE projects ADD COLUMN security_level INTEGER DEFAULT 0;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE company_departments ADD COLUMN floor_number INTEGER;

GRANT SELECT, INSERT, UPDATE ON users_profiles TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO service_app_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO service_app_user;
GRANT SELECT, INSERT ON task_comments TO service_app_user;
GRANT SELECT, INSERT ON project_assignments TO service_app_user;
GRANT SELECT ON users_profiles TO reporting_analyst;
GRANT SELECT ON projects TO reporting_analyst;
GRANT SELECT ON project_tasks TO reporting_analyst;
GRANT SELECT ON company_departments TO reporting_analyst;
GRANT SELECT ON project_assignments TO reporting_analyst;

INSERT INTO users_profiles (username, email, bio) VALUES ('admin_user', 'admin@corp.com', 'System Administrator');
INSERT INTO company_departments (dept_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO company_departments (dept_name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO company_departments (dept_name, budget) VALUES ('HR', 150000.00);
INSERT INTO company_departments (dept_name, budget) VALUES ('Sales', 300000.00);
INSERT INTO company_departments (dept_name, budget) VALUES ('Research', 450000.00);

INSERT INTO projects (project_name, start_date, dept_id) VALUES ('Alpha migration', '2023-01-01', 1);
INSERT INTO projects (project_name, start_date, dept_id) VALUES ('Beta launch', '2023-02-01', 2);
INSERT INTO projects (project_name, start_date, dept_id) VALUES ('Gamma upgrade', '2023-03-01', 1);
INSERT INTO projects (project_name, start_date, dept_id) VALUES ('Delta research', '2023-04-01', 5);
INSERT INTO projects (project_name, start_date, dept_id) VALUES ('Epsilon audit', '2023-05-01', 3);

INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (1, 'Database Schema Setup', 10.5);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (1, 'Data Validation', 5.0);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (2, 'Campaign Planning', 20.0);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (3, 'Refactoring Legacy', 40.0);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (4, 'Market Analysis', 15.0);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (5, 'Compliance Check', 12.0);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (2, 'Graphic Design', 8.0);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (3, 'Testing Module', 10.0);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (4, 'Data Gathering', 25.0);
INSERT INTO project_tasks (project_id, task_description, estimated_hours) VALUES (5, 'Report Writing', 10.0);

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 1, 'Validation pending');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 1, 'Need more resources');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (4, 1, 'Legacy code is complex');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (5, 1, 'Market trends looking good');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (6, 1, 'Compliance check passed');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (7, 1, 'Design review scheduled');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (8, 1, 'Testing phase initiated');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (9, 1, 'Gathering additional metrics');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (10, 1, 'Final report draft uploaded');