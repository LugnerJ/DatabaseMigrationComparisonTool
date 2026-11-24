DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    code TEXT NOT NULL,
    location TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary INTEGER,
    status TEXT DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget INTEGER,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    status TEXT DEFAULT 'pending'
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT NOT NULL,
    comment_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments, employees, projects, tasks, task_comments, project_assignments TO project_manager;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects, tasks, employees TO developer_user;

INSERT INTO departments (name, code, location) VALUES ('Engineering', 'ENG', 'Building A');
INSERT INTO departments (name, code, location) VALUES ('Marketing', 'MKT', 'Building B');
INSERT INTO departments (name, code, location) VALUES ('Human Resources', 'HR', 'Building C');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', '2020-01-15', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', '2021-03-22', 92000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (2, 'Bob', 'Brown', 'bbrown@corp.com', '2019-11-05', 70000);

INSERT INTO projects (name, budget, start_date, manager_id) VALUES ('Alpha', 50000, '2023-01-01', 1);
INSERT INTO projects (name, budget, start_date, manager_id) VALUES ('Beta', 75000, '2023-06-01', 2);

INSERT INTO tasks (project_id, title, assigned_to, due_date) VALUES (1, 'Setup DB', 2, '2023-02-01');
INSERT INTO tasks (project_id, title, assigned_to, due_date) VALUES (1, 'Configure Server', 2, '2023-02-15');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Initial setup required');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Working on it');

ALTER TABLE employees ADD COLUMN active_status BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER DEFAULT 1;

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');

INSERT INTO departments (name, code, location) VALUES ('Sales', 'SLS', 'Building D');
INSERT INTO departments (name, code, location) VALUES ('Finance', 'FIN', 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (3, 'Alice', 'White', 'awhite@corp.com', '2022-01-10', 65000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (4, 'Charlie', 'Green', 'cgreen@corp.com', '2022-05-15', 75000);

INSERT INTO projects (name, budget, start_date, manager_id) VALUES ('Gamma', 20000, '2024-01-01', 3);
INSERT INTO projects (name, budget, start_date, manager_id) VALUES ('Delta', 30000, '2024-02-01', 4);

INSERT INTO tasks (project_id, title, assigned_to, due_date) VALUES (2, 'Market Research', 3, '2024-03-01');
INSERT INTO tasks (project_id, title, assigned_to, due_date) VALUES (3, 'Budget Review', 4, '2024-04-01');

INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Analyzing market data');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 4, 'Budget draft ready');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Analyst');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 4, 'Finance Lead');

INSERT INTO departments (name, code, location) VALUES ('Support', 'SPT', 'Building F');
INSERT INTO departments (name, code, location) VALUES ('Operations', 'OPS', 'Building G');

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (5, 'Dave', 'Black', 'dblack@corp.com', '2023-09-01', 55000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (6, 'Eve', 'Grey', 'egrey@corp.com', '2023-10-01', 80000);

INSERT INTO projects (name, budget, start_date, manager_id) VALUES ('Epsilon', 15000, '2024-05-01', 5);
INSERT INTO projects (name, budget, start_date, manager_id) VALUES ('Zeta', 40000, '2024-06-01', 6);

INSERT INTO tasks (project_id, title, assigned_to, due_date) VALUES (4, 'Support Ticket System', 5, '2024-07-01');
INSERT INTO tasks (project_id, title, assigned_to, due_date) VALUES (4, 'Ops Dashboard', 6, '2024-08-01');

INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 5, 'Testing support flow');
INSERT INTO task_comments (task_id, author_id, content) VALUES (6, 6, 'Dashboard design ready');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 5, 'Admin');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 6, 'Lead');

UPDATE employees SET salary = salary + 1000 WHERE salary < 60000;
UPDATE projects SET budget = budget + 5000 WHERE name = 'Alpha';
UPDATE tasks SET status = 'in_progress' WHERE status = 'pending' AND due_date < '2024-12-31';
UPDATE task_comments SET content = 'Updated comment' WHERE id = 1;

ALTER TABLE departments ADD COLUMN internal_code TEXT DEFAULT 'INT';
ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE tasks ADD COLUMN priority_label TEXT;
ALTER TABLE task_comments ADD COLUMN is_private BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN hours_allocated INTEGER DEFAULT 0;

INSERT INTO departments (name, code, location) VALUES ('Legal', 'LGL', 'Building H');
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, salary) VALUES (7, 'Frank', 'Blue', 'fblue@corp.com', '2024-01-01', 95000);
INSERT INTO projects (name, budget, start_date, manager_id) VALUES ('Theta', 10000, '2024-09-01', 7);
INSERT INTO tasks (project_id, title, assigned_to, due_date) VALUES (5, 'Compliance check', 7, '2024-10-01');
INSERT INTO task_comments (task_id, author_id, content) VALUES (7, 7, 'Final review');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (5, 7, 'Legal Lead');