DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS users_profiles;
DROP TABLE IF EXISTS app_users;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS service_user_app;
DROP USER IF EXISTS read_only_analyst;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name TEXT NOT NULL,
    office_location TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    budget_allocation DECIMAL(15, 2)
);

CREATE TABLE app_users (
    user_id SERIAL PRIMARY KEY,
    username TEXT UNIQUE NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    account_created TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES app_users(user_id),
    bio TEXT,
    phone_number TEXT,
    last_login TIMESTAMP WITH TIME ZONE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES app_users(user_id),
    role_name TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_title TEXT NOT NULL,
    priority_level INTEGER,
    assigned_to INTEGER REFERENCES app_users(user_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    author_id INTEGER REFERENCES app_users(user_id),
    comment_text TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES app_users(user_id),
    hours_allocated DECIMAL(5, 2),
    start_time TIMESTAMP WITH TIME ZONE,
    end_time TIMESTAMP WITH TIME ZONE
);

CREATE USER service_user_app WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER read_only_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO service_user_app;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO read_only_analyst;

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Marketing', 'Building B', 250000.00);

INSERT INTO app_users (username, email, department_id) VALUES ('jdoe', 'jdoe@example.com', 1);
INSERT INTO app_users (username, email, department_id) VALUES ('asmith', 'asmith@example.com', 2);

INSERT INTO projects (project_name, start_date, department_id) VALUES ('Cloud Migration', '2023-01-01', 1);
INSERT INTO projects (project_name, start_date, department_id) VALUES ('Brand Refresh', '2023-06-01', 2);

INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (1, 'Database Schema Design', 1);
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (1, 'API Implementation', 2);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial design finalized.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (2, 1, 'In progress.');

ALTER TABLE app_users ADD COLUMN middle_name TEXT;
ALTER TABLE app_users ADD COLUMN employment_type TEXT;
ALTER TABLE projects ADD COLUMN status TEXT;
ALTER TABLE projects ADD COLUMN priority_score INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN reaction_code TEXT;

INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Human Resources', 'Building C', 100000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Legal', 'Building D', 150000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('Sales', 'Building E', 300000.00);
INSERT INTO departments (department_name, office_location, budget_allocation) VALUES ('R&D', 'Building F', 800000.00);

INSERT INTO app_users (username, email, department_id) VALUES ('mlee', 'mlee@example.com', 3);
INSERT INTO app_users (username, email, department_id) VALUES ('kross', 'kross@example.com', 4);
INSERT INTO app_users (username, email, department_id) VALUES ('twest', 'twest@example.com', 5);
INSERT INTO app_users (username, email, department_id) VALUES ('bgreen', 'bgreen@example.com', 6);

INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (2, 'Website Mockups', 1);
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (2, 'Social Media Campaign', 3);
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (1, 'Backup Strategy', 1);
INSERT INTO project_tasks (project_id, task_title, priority_level) VALUES (1, 'Cloud Cost Analysis', 2);

INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (1, 1, 40.0);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (2, 1, 20.0);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (3, 2, 10.0);
INSERT INTO project_assignments (task_id, user_id, hours_allocated) VALUES (4, 2, 15.0);

ALTER TABLE project_assignments ADD COLUMN milestone_date DATE;
ALTER TABLE project_assignments ADD COLUMN approved_by INTEGER;
ALTER TABLE project_tasks ADD COLUMN estimated_hours DECIMAL(6, 2);
ALTER TABLE project_tasks ADD COLUMN actual_hours DECIMAL(6, 2);
ALTER TABLE project_members ADD COLUMN joined_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_members ADD COLUMN exit_at TIMESTAMP WITH TIME ZONE;