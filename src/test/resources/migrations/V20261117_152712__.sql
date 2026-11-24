DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_user;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    location TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    manager_id INTEGER
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE NOT NULL,
    salary INTEGER,
    status TEXT DEFAULT 'active'
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    budget INTEGER,
    owner_id INTEGER REFERENCES employees(id)
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    summary TEXT,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'pending',
    due_date TIMESTAMP WITH TIME ZONE
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    posted_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role TEXT,
    hours_allocated INTEGER,
    PRIMARY KEY (employee_id, project_id)
);
CREATE ROLE app_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO app_user;
GRANT SELECT, INSERT, UPDATE ON employees TO app_user;
GRANT SELECT, INSERT, UPDATE ON projects TO app_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO app_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO app_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO app_user;
INSERT INTO departments (name, code, location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, location) VALUES ('Human Resources', 'HR', 'Building B');
INSERT INTO departments (name, code, location) VALUES ('Marketing', 'MKT', 'Building C');
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-01', 80000);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-02-15', 75000);
INSERT INTO projects (title, description, budget) VALUES ('Database Migration', 'Upgrade system to PG16', 50000);
INSERT INTO tasks (project_id, assigned_to, summary, priority) VALUES (1, 1, 'Analyze schema', 5);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Initial review complete');
ALTER TABLE employees ADD COLUMN middle_name TEXT;
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE projects ADD COLUMN priority_level TEXT DEFAULT 'normal';
ALTER TABLE tasks ADD COLUMN created_by INTEGER;
ALTER TABLE tasks ADD COLUMN updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN budget_limit INTEGER;
ALTER TABLE departments ADD COLUMN head_count_target INTEGER;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE employees ALTER COLUMN status SET DEFAULT 'probation';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 3;
INSERT INTO departments (name, code, location) VALUES ('Finance', 'FIN', 'Building D');
INSERT INTO departments (name, code, location) VALUES ('Sales', 'SLS', 'Building E');
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', '2022-03-01', 60000);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Diana', 'Prince', 'diana@company.com', '2019-05-20', 95000);
INSERT INTO projects (title, description, budget) VALUES ('Cloud Deployment', 'Move servers to cloud', 120000);
INSERT INTO tasks (project_id, assigned_to, summary, priority) VALUES (2, 2, 'Backup data', 4);
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Testing phase started');
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (1, 2, 'Lead', 100);
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (2, 1, 'Dev', 200);
UPDATE employees SET salary = salary + 5000 WHERE salary < 70000;
UPDATE projects SET progress_percentage = 10 WHERE id = 1;
UPDATE tasks SET status = 'in-progress' WHERE id = 1;
INSERT INTO departments (name, code, location) VALUES ('Research', 'RND', 'Building F');
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Eve', 'Adams', 'eve@company.com', '2023-01-10', 85000);
INSERT INTO projects (title, description, budget) VALUES ('AI Initiative', 'Implementing LLMs', 200000);
INSERT INTO tasks (project_id, assigned_to, summary, priority) VALUES (3, 3, 'Data gathering', 2);
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 4, 'Research phase initiated');
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (3, 3, 'Researcher', 500);
UPDATE projects SET priority_level = 'high' WHERE budget > 150000;
UPDATE employees SET status = 'active' WHERE hire_date < '2022-01-01';
UPDATE tasks SET priority = 1 WHERE summary LIKE '%Critical%';
INSERT INTO departments (name, code, location) VALUES ('Legal', 'LEG', 'Building G');
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Frank', 'Castle', 'frank@company.com', '2021-11-11', 72000);
INSERT INTO projects (title, description, budget) VALUES ('Compliance Review', 'Audit internal processes', 30000);
INSERT INTO tasks (project_id, assigned_to, summary, priority) VALUES (4, 4, 'Documentation audit', 3);
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 1, 'Need more docs');
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (4, 4, 'Auditor', 80);
UPDATE departments SET budget_limit = 1000000 WHERE name = 'Engineering';
UPDATE departments SET head_count_target = 50 WHERE name = 'Engineering';
UPDATE employees SET middle_name = 'James' WHERE first_name = 'Bob';
UPDATE employees SET phone_number = '555-0101' WHERE email = 'alice@company.com';
UPDATE projects SET progress_percentage = 50 WHERE id = 2;
UPDATE tasks SET updated_at = CURRENT_TIMESTAMP WHERE id = 2;
INSERT INTO departments (name, code, location) VALUES ('Operations', 'OPS', 'Building H');
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Grace', 'Hopper', 'grace@company.com', '2020-09-09', 110000);
INSERT INTO projects (title, description, budget) VALUES ('System Optimization', 'Refactor legacy code', 45000);
INSERT INTO tasks (project_id, assigned_to, summary, priority) VALUES (5, 5, 'Profiling', 2);
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 5, 'Ready for deployment');
INSERT INTO project_assignments (employee_id, project_id, role, hours_allocated) VALUES (5, 5, 'Lead Architect', 300);
UPDATE employees SET salary = salary * 1.05 WHERE salary > 90000;
UPDATE projects SET priority_level = 'critical' WHERE title = 'Database Migration';
UPDATE tasks SET status = 'completed' WHERE id = 1;
UPDATE departments SET budget_limit = 500000 WHERE name = 'Marketing';
UPDATE departments SET head_count_target = 20 WHERE name = 'Marketing';
UPDATE employees SET middle_name = 'Marie' WHERE first_name = 'Diana';
UPDATE employees SET phone_number = '555-0202' WHERE email = 'bob@company.com';
UPDATE projects SET progress_percentage = 100 WHERE id = 1;
UPDATE tasks SET updated_at = CURRENT_TIMESTAMP WHERE id = 1;