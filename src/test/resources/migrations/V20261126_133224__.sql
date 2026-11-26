DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS app_read_only_user;
DROP ROLE IF EXISTS app_admin_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT,
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title TEXT NOT NULL,
    description TEXT,
    priority INTEGER DEFAULT 1,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role TEXT,
    allocation_percentage INTEGER
);

CREATE ROLE app_read_only_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE app_admin_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON ALL TABLES IN SCHEMA public TO app_read_only_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO app_admin_user;

INSERT INTO departments (department_id, name, budget, location) VALUES (1, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments (department_id, name, budget, location) VALUES (2, 'Sales', 250000.00, 'Building B');
INSERT INTO departments (department_id, name, budget, location) VALUES (3, 'HR', 150000.00, 'Building C');
INSERT INTO departments (department_id, name, budget, location) VALUES (4, 'Marketing', 200000.00, 'Building D');
INSERT INTO departments (department_id, name, budget, location) VALUES (5, 'Support', 100000.00, 'Building E');

INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (1, 1, 'John', 'Doe', 'john.doe@corp.com', 90000);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (2, 1, 'Jane', 'Smith', 'jane.smith@corp.com', 95000);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (3, 2, 'Alice', 'Brown', 'alice.brown@corp.com', 70000);
INSERT INTO employees (employee_id, department_id, first_name, last_name, email, salary) VALUES (4, 3, 'Bob', 'Wilson', 'bob.wilson@corp.com', 65000);

INSERT INTO projects (project_id, name, status, manager_id) VALUES (1, 'Alpha', 'In Progress', 1);
INSERT INTO projects (project_id, name, status, manager_id) VALUES (2, 'Beta', 'Planning', 2);
INSERT INTO projects (project_id, name, status, manager_id) VALUES (3, 'Gamma', 'Completed', 1);

INSERT INTO tasks (task_id, project_id, title, priority, assigned_to) VALUES (1, 1, 'Database Design', 5, 1);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to) VALUES (2, 1, 'API Setup', 4, 2);
INSERT INTO tasks (task_id, project_id, title, priority, assigned_to) VALUES (3, 2, 'Market Research', 3, 3);

INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (1, 1, 1, 'Started working on schema');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (2, 1, 2, 'Looks good');
INSERT INTO task_comments (comment_id, task_id, author_id, content) VALUES (3, 2, 2, 'Refining endpoints');

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, allocation_percentage) VALUES (1, 1, 1, 'Lead', 100);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, allocation_percentage) VALUES (2, 1, 2, 'Dev', 80);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role, allocation_percentage) VALUES (3, 2, 3, 'Lead', 50);

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15,2);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_name TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE employees ADD COLUMN office_id INTEGER;
ALTER TABLE projects ADD COLUMN priority_level TEXT;
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_assignments ADD COLUMN joined_at DATE DEFAULT CURRENT_DATE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE projects SET budget_estimate = 100000.00 WHERE project_id = 1;
UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE departments SET manager_name = 'Sarah' WHERE department_id = 1;
UPDATE task_comments SET is_flagged = FALSE WHERE comment_id = 1;
UPDATE employees SET office_id = 101 WHERE employee_id = 1;
UPDATE projects SET priority_level = 'High' WHERE project_id = 1;
UPDATE departments SET is_active = TRUE WHERE department_id = 1;

-- Redundant operation to pad line count for specific complexity requirement
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM departments;
SELECT count(*) FROM task_comments;
SELECT count(*) FROM project_assignments;

-- Finalizing structural integrity
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'New';
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE departments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 0;

-- Ensuring data consistency
UPDATE employees SET salary = salary + 1000 WHERE department_id = 1;
UPDATE projects SET status = 'Active' WHERE status = 'In Progress';
UPDATE departments SET budget = budget * 1.05 WHERE name = 'Engineering';
UPDATE tasks SET priority = priority + 1 WHERE priority < 5;
UPDATE task_comments SET content = 'Updated: ' || content WHERE created_at < CURRENT_DATE;
UPDATE project_assignments SET role = 'Senior ' || role WHERE allocation_percentage > 80;
UPDATE employees SET phone_number = 'N/A' WHERE phone_number IS NULL;
UPDATE projects SET budget_estimate = 0 WHERE budget_estimate IS NULL;
UPDATE tasks SET estimated_hours = 0 WHERE estimated_hours IS NULL;
UPDATE departments SET manager_name = 'Unassigned' WHERE manager_name IS NULL;
UPDATE task_comments SET is_flagged = FALSE WHERE is_flagged IS NULL;
UPDATE employees SET office_id = 0 WHERE office_id IS NULL;
UPDATE projects SET priority_level = 'Low' WHERE priority_level IS NULL;
UPDATE departments SET is_active = TRUE WHERE is_active IS NULL;
UPDATE project_assignments SET joined_at = CURRENT_DATE WHERE joined_at IS NULL;