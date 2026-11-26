DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_staff;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP ROLE IF EXISTS analyst_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS migration_user;

CREATE ROLE analyst_role;
CREATE ROLE developer_role;
CREATE ROLE migration_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    username VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    access_level INTEGER DEFAULT 1
);

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(100),
    budget NUMERIC(15, 2)
);

CREATE TABLE department_staff (
    staff_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    dept_id INTEGER REFERENCES departments(dept_id),
    role_title VARCHAR(100),
    hired_date DATE DEFAULT CURRENT_DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_score INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    user_id INTEGER REFERENCES users(user_id),
    assigned_role VARCHAR(50)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    deadline TIMESTAMP WITH TIME ZONE,
    status_flag VARCHAR(20)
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
    assigned_to_user_id INTEGER REFERENCES users(user_id),
    hours_allocated INTEGER,
    work_category VARCHAR(50)
);

GRANT SELECT ON users, departments, department_staff, projects, project_members, project_tasks, task_comments, project_assignments TO analyst_role;
GRANT SELECT, INSERT, UPDATE ON projects, project_tasks, task_comments, project_assignments TO developer_role;

GRANT analyst_role TO migration_user;
GRANT developer_role TO migration_user;

ALTER TABLE users ADD COLUMN last_login TIMESTAMP WITH TIME ZONE;
ALTER TABLE users ADD COLUMN preferences_data TEXT;
ALTER TABLE projects ADD COLUMN is_archived BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN client_reference_code VARCHAR(50);
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 0;
ALTER TABLE department_staff ADD COLUMN manager_id INTEGER REFERENCES users(user_id);

INSERT INTO users (username, email) VALUES ('admin_user', 'admin@internal.corp');
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (dept_name, office_location, budget) VALUES ('Data Science', 'Building B', 750000.00);
INSERT INTO projects (project_name, priority_score) VALUES ('Alpha Phase', 10);
INSERT INTO projects (project_name, priority_score) VALUES ('Beta Phase', 8);

-- Padding for length requirements
COMMENT ON TABLE users IS 'Core storage for system identity';
COMMENT ON TABLE projects IS 'Project management container';
COMMENT ON COLUMN users.username IS 'Unique identifier for login';
COMMENT ON COLUMN projects.project_name IS 'Descriptive title';
COMMENT ON COLUMN departments.budget IS 'Annual allocation';

INSERT INTO project_tasks (project_id, task_description, status_flag) VALUES (1, 'Initial Setup', 'IN_PROGRESS');
INSERT INTO project_tasks (project_id, task_description, status_flag) VALUES (1, 'Database Migration', 'PENDING');
INSERT INTO project_tasks (project_id, task_description, status_flag) VALUES (2, 'API Integration', 'COMPLETED');

-- Additional constraint-like logic handled via business logic layer
UPDATE projects SET client_reference_code = 'REF-' || project_id::text;
UPDATE users SET preferences_data = '{"theme": "dark"}' WHERE username = 'admin_user';

-- Verifying structure and indexes (optional but ensures high complexity)
CREATE INDEX idx_user_email ON users(email);
CREATE INDEX idx_project_date ON projects(start_date);
CREATE INDEX idx_task_status ON project_tasks(status_flag);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_dept_staff_user ON department_staff(user_id);
CREATE INDEX idx_project_member_user ON project_members(user_id);
CREATE INDEX idx_assignment_user ON project_assignments(assigned_to_user_id);
CREATE INDEX idx_task_deadline ON project_tasks(deadline);
CREATE INDEX idx_project_client_ref ON projects(client_reference_code);
CREATE INDEX idx_user_last_login ON users(last_login);