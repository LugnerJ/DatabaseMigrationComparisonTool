DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50),
    budget_allocated INTEGER
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    priority_level INTEGER,
    completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE ROLE manager_role;
CREATE USER analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO analyst_user;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'London');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000, 'Berlin');
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 92000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 2, 75000);
INSERT INTO projects (project_name, start_date, status, budget_allocated) VALUES ('Cloud Migration', '2023-01-01', 'In Progress', 50000);
INSERT INTO projects (project_name, start_date, status, budget_allocated) VALUES ('Web Redesign', '2023-06-01', 'Planned', 25000);
INSERT INTO tasks (project_id, title, priority_level) VALUES (1, 'Setup AWS', 1);
INSERT INTO tasks (project_id, title, priority_level) VALUES (1, 'Migrate Database', 2);
INSERT INTO tasks (project_id, title, priority_level) VALUES (2, 'Design Logo', 3);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial setup started', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Completed networking', 2);
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Developer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 3, 'Designer');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(id);
ALTER TABLE tasks ADD COLUMN difficulty_score INTEGER;
ALTER TABLE departments ADD COLUMN description TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER;
ALTER TABLE employees ALTER COLUMN job_title SET DEFAULT 'Junior Staff';
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Not Started';
ALTER TABLE tasks ALTER COLUMN completed SET DEFAULT FALSE;
ALTER TABLE departments ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE task_comments ALTER COLUMN is_flagged SET DEFAULT FALSE;
ALTER TABLE project_assignments ALTER COLUMN role_name SET DEFAULT 'Member';
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', 3, 60000, 'Recruiter');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Davis', 'c.davis@corp.com', 1, 110000, 'Architect');
INSERT INTO projects (project_name, start_date, status, budget_allocated, manager_id) VALUES ('Internal Audit', '2023-09-01', 'Not Started', 10000, 1);
INSERT INTO tasks (project_id, title, priority_level, difficulty_score) VALUES (3, 'Review Logs', 1, 5);
INSERT INTO task_comments (task_id, comment_text, author_id, is_flagged) VALUES (4, 'Starting review soon', 1, FALSE);
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_allocated) VALUES (3, 1, 'Manager', 40);
UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE id = 1;
UPDATE tasks SET completed = TRUE WHERE id = 1;
UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';
UPDATE employees SET job_title = 'Senior Developer' WHERE email = 'jane.smith@corp.com';
UPDATE projects SET budget_allocated = 30000 WHERE id = 2;
UPDATE tasks SET priority_level = 1 WHERE id = 3;
UPDATE task_comments SET is_flagged = TRUE WHERE id = 2;
UPDATE project_assignments SET hours_allocated = 20 WHERE id = 1;
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Eve', 'Wilson', 'e.wilson@corp.com', 2, 72000, 'Analyst');
INSERT INTO tasks (project_id, title, priority_level, difficulty_score) VALUES (2, 'Typography Selection', 2, 3);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (5, 'Need more fonts', 3);
INSERT INTO project_assignments (project_id, employee_id, role_name, hours_allocated) VALUES (2, 3, 'Designer', 15);