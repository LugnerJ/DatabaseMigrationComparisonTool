DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS editor_role;
DROP ROLE IF EXISTS analyst_user;
DROP ROLE IF EXISTS editor_user;

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP WITH TIME ZONE,
    failed_attempts INTEGER DEFAULT 0
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_code VARCHAR(50)
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary_grade VARCHAR(10),
    years_of_service INTEGER DEFAULT 0
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE NOT NULL,
    deadline DATE,
    priority_level INTEGER DEFAULT 1
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description TEXT
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(250),
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES users(user_id),
    estimated_hours NUMERIC(10, 2)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    user_id INTEGER REFERENCES users(user_id),
    comment_text TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(task_id),
    employee_id INTEGER REFERENCES users(user_id),
    allocation_percentage NUMERIC(5, 2)
);

CREATE ROLE analyst_role;
CREATE ROLE editor_role;

CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER editor_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT analyst_role TO analyst_user;
GRANT editor_role TO editor_user;

GRANT SELECT ON users, departments, employee_profiles, projects, project_members, project_tasks, task_comments, project_assignments TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, task_comments, project_assignments TO editor_role;

INSERT INTO departments (dept_name, location, budget_code) VALUES ('Engineering', 'Building A', 'ENG-001');
INSERT INTO departments (dept_name, location, budget_code) VALUES ('Marketing', 'Building B', 'MKT-002');
INSERT INTO departments (dept_name, location, budget_code) VALUES ('Human Resources', 'Building C', 'HR-003');

INSERT INTO users (username, email) VALUES ('alice_dev', 'alice@company.com');
INSERT INTO users (username, email) VALUES ('bob_mkt', 'bob@company.com');
INSERT INTO users (username, email) VALUES ('charlie_hr', 'charlie@company.com');

INSERT INTO employee_profiles (user_id, dept_id, hire_date, salary_grade) 
SELECT u.user_id, d.dept_id, '2023-01-01', 'A1' 
FROM users u, departments d 
WHERE u.username = 'alice_dev' AND d.dept_name = 'Engineering';

INSERT INTO projects (project_name, start_date, deadline, priority_level) VALUES ('System Migration', '2024-01-01', '2024-12-31', 5);
INSERT INTO projects (project_name, start_date, deadline, priority_level) VALUES ('Brand Refresh', '2024-02-01', '2024-06-30', 3);

INSERT INTO project_tasks (project_id, title, status, assigned_to, estimated_hours) VALUES (1, 'Setup DB Schema', 'In Progress', 1, 40.00);
INSERT INTO project_tasks (project_id, title, status, assigned_to, estimated_hours) VALUES (1, 'Data Migration', 'Pending', 1, 120.50);

INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Initial setup complete');
INSERT INTO task_comments (task_id, user_id, comment_text) VALUES (1, 1, 'Waiting for further requirements');

ALTER TABLE users ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE users ADD COLUMN preferences TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE project_tasks ADD COLUMN priority_rank INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE project_assignments ADD COLUMN created_by INTEGER REFERENCES users(user_id);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE users ADD COLUMN middle_name VARCHAR(100);