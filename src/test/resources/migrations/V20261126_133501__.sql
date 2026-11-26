DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_admin;
DROP USER IF EXISTS project_viewer;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(150),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    account_status VARCHAR(20) DEFAULT 'active'
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL UNIQUE,
    location VARCHAR(100),
    manager_id INT REFERENCES users(user_id),
    budget NUMERIC(15, 2)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    dept_id INT REFERENCES departments(dept_id),
    start_date DATE DEFAULT CURRENT_DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INT DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    user_id INT REFERENCES users(user_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INT REFERENCES users(user_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT,
    actual_hours INT,
    task_notes TEXT
);

CREATE USER project_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER project_viewer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO project_viewer;

INSERT INTO users (username, email, full_name) VALUES ('admin_user', 'admin@example.com', 'Admin User');
INSERT INTO users (username, email, full_name) VALUES ('view_user', 'viewer@example.com', 'Viewer User');

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'Building B', 200000.00);

INSERT INTO projects (project_name, dept_id, status) VALUES ('Migration Alpha', 1, 'in-progress');
INSERT INTO projects (project_name, dept_id, status) VALUES ('Campaign Beta', 2, 'planned');

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Setup Database', 1, 10);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (1, 'Write Schema', 1, 20);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (2, 'Design Banners', 2, 5);

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE users ADD COLUMN department_id INT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN owner_id INT;
ALTER TABLE projects ADD COLUMN tags TEXT[];
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE departments ADD COLUMN established_date DATE;
ALTER TABLE project_tasks ADD COLUMN priority_level INT;
ALTER TABLE project_tasks ADD COLUMN created_by INT;

INSERT INTO users (username, email, full_name) VALUES ('dev_one', 'dev1@example.com', 'Dev One');
INSERT INTO users (username, email, full_name) VALUES ('dev_two', 'dev2@example.com', 'Dev Two');
INSERT INTO users (username, email, full_name) VALUES ('mgr_one', 'mgr1@example.com', 'Manager One');
INSERT INTO users (username, email, full_name) VALUES ('staff_one', 'staff1@example.com', 'Staff One');
INSERT INTO users (username, email, full_name) VALUES ('staff_two', 'staff2@example.com', 'Staff Two');
INSERT INTO users (username, email, full_name) VALUES ('hr_lead', 'hr@example.com', 'HR Lead');
INSERT INTO users (username, email, full_name) VALUES ('it_support', 'it@example.com', 'IT Support');

INSERT INTO departments (dept_name, location, budget) VALUES ('Human Resources', 'Building C', 150000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('IT Operations', 'Building A', 300000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Sales', 'Building D', 400000.00);

INSERT INTO projects (project_name, dept_id, status) VALUES ('HR Audit', 3, 'planned');
INSERT INTO projects (project_name, dept_id, status) VALUES ('Server Upgrade', 4, 'active');
INSERT INTO projects (project_name, dept_id, status) VALUES ('Sales Expansion', 5, 'active');

INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (3, 'Employee Review', 6, 40);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (4, 'Patching', 7, 15);
INSERT INTO project_tasks (project_id, task_name, assigned_to, estimated_hours) VALUES (5, 'Lead Gen', 5, 100);

ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN difficulty_score INT;
ALTER TABLE project_members ADD COLUMN hours_allocated INT;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;