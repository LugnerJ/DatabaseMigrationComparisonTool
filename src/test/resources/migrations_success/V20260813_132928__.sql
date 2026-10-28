DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE,
    salary NUMERIC(15, 2),
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned'
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    priority INTEGER,
    deadline TIMESTAMP
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role_description TEXT
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT ON employees TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
GRANT SELECT, INSERT ON tasks TO junior_dev;
INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 85000.00, 1, '2020-01-15');
INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date) VALUES ('Bob', 'Johnson', 'bob@company.com', 75000.00, 1, '2021-03-22');
INSERT INTO projects (title, start_date, end_date, status) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 'active');
INSERT INTO projects (title, start_date, end_date, status) VALUES ('Cloud Deployment', '2023-06-01', '2024-06-01', 'planned');
INSERT INTO tasks (project_id, title, priority, deadline) VALUES (1, 'Schema Design', 1, '2023-05-01 17:00:00');
INSERT INTO tasks (project_id, title, priority, deadline) VALUES (1, 'Data Import', 2, '2023-08-01 17:00:00');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Support Developer');
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial schema looks good');
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Added constraints for safety');
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET status = 'completed' WHERE id = 1 AND end_date < CURRENT_DATE;
ALTER TABLE departments ADD COLUMN internal_code TEXT;
ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_rank INTEGER;
ALTER TABLE tasks ADD COLUMN assigned_to INTEGER REFERENCES employees(id);
INSERT INTO departments (name, budget, location, internal_code) VALUES ('Sales', 150000.00, 'Building C', 'SLS-001');
INSERT INTO employees (first_name, last_name, email, salary, department_id, hire_date, active) VALUES ('Charlie', 'Davis', 'charlie@company.com', 65000.00, 2, '2022-05-10', TRUE);
INSERT INTO tasks (project_id, title, priority, deadline, assigned_to) VALUES (2, 'Setup Infrastructure', 1, '2023-12-01 12:00:00', 1);
INSERT INTO task_comments (task_id, comment_text) VALUES (3, 'Infrastructure started');
UPDATE projects SET priority_rank = 1 WHERE title = 'Database Migration';
UPDATE projects SET priority_rank = 2 WHERE title = 'Cloud Deployment';
COMMIT;