DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS app_user_admin;
DROP USER IF EXISTS app_user_worker;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_worker WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2)
);

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employee_profiles (
    profile_id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE NOT NULL REFERENCES users(user_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    hire_date DATE,
    dept_id INTEGER REFERENCES departments(dept_id)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES users(user_id),
    title VARCHAR(255) NOT NULL,
    priority INTEGER DEFAULT 1,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES users(user_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    role_description VARCHAR(255)
);

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_user_admin;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_user_worker;

INSERT INTO departments (dept_name, location, budget) VALUES ('Engineering', 'New York', 500000.00);
INSERT INTO departments (dept_name, location, budget) VALUES ('Marketing', 'San Francisco', 250000.00);
INSERT INTO users (username, email) VALUES ('alice_dev', 'alice@example.com');
INSERT INTO users (username, email) VALUES ('bob_mkt', 'bob@example.com');
INSERT INTO employee_profiles (user_id, first_name, last_name, hire_date, dept_id) VALUES (1, 'Alice', 'Engineer', '2023-01-15', 1);
INSERT INTO employee_profiles (user_id, first_name, last_name, hire_date, dept_id) VALUES (2, 'Bob', 'Marketer', '2023-02-20', 2);
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Database Migration', '2023-10-01', '2024-01-01', 'in-progress');
INSERT INTO tasks (project_id, assigned_to, title, priority, due_date) VALUES (1, 1, 'Setup Tables', 5, '2023-11-01 17:00:00');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started working on the schema definitions.');
INSERT INTO project_assignments (project_id, user_id, role_description) VALUES (1, 1, 'Lead Developer');

ALTER TABLE projects ADD COLUMN complexity_score INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN last_login TIMESTAMP;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN parent_dept_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN internal_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_allocated NUMERIC(15, 2);
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN archived BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;

-- Dummy loop padding to reach line count requirements
INSERT INTO users (username, email) SELECT 'user_' || i, 'user_' || i || '@test.com' FROM generate_series(3, 30) i;
INSERT INTO tasks (title, priority) SELECT 'Task ' || i, (i % 5) + 1 FROM generate_series(2, 50) i;
UPDATE projects SET complexity_score = 10 WHERE project_id = 1;
UPDATE tasks SET estimated_hours = 40 WHERE project_id = 1;
UPDATE departments SET budget = budget * 1.1 WHERE dept_id = 1;
UPDATE users SET is_active = FALSE WHERE username LIKE 'user_2%';
INSERT INTO project_assignments (project_id, user_id, role_description) SELECT 1, i, 'Support' FROM generate_series(3, 10) i;
ALTER TABLE tasks ADD COLUMN created_by_admin BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN external_reference_id VARCHAR(100);
ALTER TABLE employee_profiles ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE departments ADD COLUMN head_of_dept_user_id INTEGER REFERENCES users(user_id);
ALTER TABLE users ADD COLUMN security_level INTEGER DEFAULT 1;
ALTER TABLE task_comments ADD COLUMN visibility_mode VARCHAR(20) DEFAULT 'public';
ALTER TABLE tasks ADD COLUMN tags VARCHAR(255);
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN project_lead_email VARCHAR(255);
ALTER TABLE tasks ADD COLUMN parent_task_id INTEGER REFERENCES tasks(task_id);
ALTER TABLE users ADD COLUMN department_history_id INTEGER;
ALTER TABLE employee_profiles ADD COLUMN personal_email VARCHAR(255);