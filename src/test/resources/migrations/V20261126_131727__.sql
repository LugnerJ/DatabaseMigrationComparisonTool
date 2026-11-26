DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS team_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;
CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE team_members (
    member_id SERIAL PRIMARY KEY,
    emp_id INTEGER REFERENCES employees(emp_id),
    role VARCHAR(50),
    joined_date DATE DEFAULT CURRENT_DATE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status VARCHAR(20) DEFAULT 'planned'
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT ON departments TO developer;
GRANT SELECT, UPDATE ON tasks TO developer;
GRANT SELECT ON projects TO developer;
GRANT INSERT ON task_comments TO developer;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Design', 'San Francisco', 250000);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2022-01-10', 95000, 'Senior Developer');
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2023-03-15', 80000, 'Junior Developer');
INSERT INTO projects (name, description, start_date, status) VALUES ('Cloud Migration', 'Move servers to AWS', '2024-01-01', 'in-progress');
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 1, 'Setup VPC', 20);
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (1, 2, 'Configure IAM', 15);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial phase started');
INSERT INTO project_assignments (project_id, emp_id) VALUES (1, 1);
INSERT INTO project_assignments (project_id, emp_id) VALUES (1, 2);
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20) DEFAULT 'low';
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(emp_id);
ALTER TABLE employees ADD COLUMN supervisor_id INTEGER REFERENCES employees(emp_id);
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2023-06-01', 75000, 'Designer');
INSERT INTO team_members (emp_id, role) VALUES (1, 'Lead');
INSERT INTO team_members (emp_id, role) VALUES (2, 'Member');
INSERT INTO team_members (emp_id, role) VALUES (3, 'Lead');
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours, severity_level) VALUES (1, 3, 'Create Mockups', 40, 'medium');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'IAM roles updated');
INSERT INTO project_assignments (project_id, emp_id) VALUES (1, 3);
UPDATE employees SET salary = salary * 1.05 WHERE salary < 85000;
UPDATE projects SET status = 'completed' WHERE project_id = 1 AND progress_percentage = 100;
UPDATE tasks SET is_completed = TRUE WHERE task_id = 1;
UPDATE tasks SET severity_level = 'high' WHERE estimated_hours > 30;
UPDATE departments SET budget = budget + 50000 WHERE name = 'Engineering';
INSERT INTO employees (dept_id, first_name, last_name, email, hire_date, salary, job_title) VALUES (1, 'David', 'Miller', 'david@company.com', '2024-02-01', 90000, 'Developer');
INSERT INTO projects (name, description, start_date, status) VALUES ('Mobile App', 'Internal app', '2024-05-01', 'planned');
INSERT INTO tasks (project_id, assigned_to, title, estimated_hours) VALUES (2, 4, 'UI Implementation', 60);
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 4, 'Started mobile repo');
INSERT INTO project_assignments (project_id, emp_id) VALUES (2, 4);
INSERT INTO team_members (emp_id, role) VALUES (4, 'Member');