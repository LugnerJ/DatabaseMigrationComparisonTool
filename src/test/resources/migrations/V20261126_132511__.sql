DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employee_profiles;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS users;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_developer;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    role VARCHAR(50),
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP
);

CREATE TABLE employee_profiles (
    id SERIAL PRIMARY KEY,
    user_id INTEGER UNIQUE REFERENCES users(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    bio TEXT,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    deadline DATE,
    owner_id INTEGER REFERENCES users(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES users(id),
    title VARCHAR(255),
    priority INTEGER,
    status VARCHAR(50),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES users(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    user_id INTEGER REFERENCES users(id),
    assignment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO junior_developer;

ALTER TABLE users ADD COLUMN age INTEGER;
ALTER TABLE users ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN division VARCHAR(100);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE tasks ADD COLUMN estimated_hours DECIMAL(5,2);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;

INSERT INTO departments (name, budget, division) VALUES ('Engineering', 500000.00, 'Tech');
INSERT INTO departments (name, budget, division) VALUES ('Human Resources', 100000.00, 'Operations');
INSERT INTO departments (name, budget, division) VALUES ('Sales', 250000.00, 'Marketing');
INSERT INTO departments (name, budget, division) VALUES ('Quality Assurance', 150000.00, 'Engineering');
INSERT INTO departments (name, budget, division) VALUES ('Product Design', 200000.00, 'Operations');

INSERT INTO users (username, email, role, age, office_location) VALUES ('alice_pm', 'alice@company.com', 'Manager', 34, 'New York');
INSERT INTO users (username, email, role, age, office_location) VALUES ('bob_dev', 'bob@company.com', 'Developer', 28, 'London');
INSERT INTO users (username, email, role, age, office_location) VALUES ('charlie_hr', 'charlie@company.com', 'HR', 42, 'Tokyo');
INSERT INTO users (username, email, role, age, office_location) VALUES ('dave_qa', 'dave@company.com', 'QA', 30, 'Berlin');
INSERT INTO users (username, email, role, age, office_location) VALUES ('eve_design', 'eve@company.com', 'Designer', 27, 'Paris');

INSERT INTO projects (name, description, owner_id, priority_level) VALUES ('Alpha Phase', 'Migration to cloud', 1, 'High');
INSERT INTO projects (name, description, owner_id, priority_level) VALUES ('Beta UI', 'Redesign interface', 1, 'Medium');
INSERT INTO projects (name, description, owner_id, priority_level) VALUES ('Gamma Docs', 'Update manuals', 3, 'Low');

INSERT INTO tasks (project_id, assigned_to, title, priority, status, estimated_hours) VALUES (1, 2, 'Setup infra', 1, 'In Progress', 40.5);
INSERT INTO tasks (project_id, assigned_to, title, priority, status, estimated_hours) VALUES (1, 4, 'Test connection', 2, 'Pending', 12.0);
INSERT INTO tasks (project_id, assigned_to, title, priority, status, estimated_hours) VALUES (2, 5, 'Create wireframes', 1, 'To Do', 20.0);

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Please focus on security first.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Working on VPC settings now.');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 5, 'Colors look great.');

INSERT INTO project_assignments (project_id, user_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 2);
INSERT INTO project_assignments (project_id, user_id) VALUES (1, 4);
INSERT INTO project_assignments (project_id, user_id) VALUES (2, 5);
INSERT INTO project_assignments (project_id, user_id) VALUES (3, 3);

CREATE INDEX idx_users_username ON users(username);
CREATE INDEX idx_tasks_status ON tasks(status);
CREATE INDEX idx_projects_owner ON projects(owner_id);
CREATE INDEX idx_task_comments_task ON task_comments(task_id);
CREATE INDEX idx_departments_name ON departments(name);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_profiles_user ON employee_profiles(user_id);
CREATE INDEX idx_assignments_project ON project_assignments(project_id);
CREATE INDEX idx_assignments_user ON project_assignments(user_id);

ALTER TABLE users ALTER COLUMN age SET DEFAULT 18;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 'Normal';
ALTER TABLE departments ALTER COLUMN budget SET DEFAULT 0.00;
ALTER TABLE task_comments ALTER COLUMN is_read SET DEFAULT FALSE;

UPDATE users SET last_login = CURRENT_TIMESTAMP WHERE username = 'alice_pm';
UPDATE tasks SET status = 'Completed' WHERE id = 2;
UPDATE projects SET description = 'Full migration to cloud' WHERE id = 1;
UPDATE departments SET budget = 600000.00 WHERE name = 'Engineering';
UPDATE employee_profiles SET hire_date = '2023-01-01' WHERE id = 1;

COMMIT;