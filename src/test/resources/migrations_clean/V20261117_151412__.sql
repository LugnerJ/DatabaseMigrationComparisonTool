DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS app_user_admin;
DROP ROLE IF EXISTS app_user_staff;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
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
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;

CREATE USER app_user_admin WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER app_user_staff WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT manager_role TO app_user_admin;
GRANT developer_role TO app_user_staff;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (name, budget) VALUES ('Marketing', 200000.00);
INSERT INTO departments (name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (name, budget) VALUES ('HR', 100000.00);
INSERT INTO departments (name, budget) VALUES ('Finance', 150000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Bob', 'Johnson', 'bob@company.com', 88000, '2021-03-22');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Charlie', 'Davis', 'charlie@company.com', 75000, '2019-11-05');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (3, 'Diana', 'Evans', 'diana@company.com', 82000, '2022-06-10');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (4, 'Edward', 'Frank', 'edward@company.com', 70000, '2023-01-12');

INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Cloud Migration', '2023-05-01', '2024-05-01', 'Active');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Mobile App Redesign', '2023-08-01', '2024-02-01', 'Planned');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Database Audit', '2023-10-01', '2023-12-31', 'Completed');

INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Infrastructure Setup', 'Initialize AWS environment', 1, '2023-06-01 17:00:00');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Load Testing', 'Execute JMeter scripts', 2, '2023-07-15 17:00:00');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (2, 'Design Mockups', 'Create UI prototypes', 1, '2023-09-01 17:00:00');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (3, 'Backup Logs', 'Extract logs for analysis', 3, '2023-11-01 17:00:00');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (3, 'Generate Report', 'Final summary document', 2, '2023-12-15 17:00:00');

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Starting setup now', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Infrastructure ready', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'Logs are too large', 1);

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'DevOps Engineer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'UI Designer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 1, 'Project Manager');

ALTER TABLE employees ADD COLUMN active BOOLEAN DEFAULT TRUE;
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100) DEFAULT 'Remote';
ALTER TABLE project_assignments ADD COLUMN is_remote BOOLEAN DEFAULT FALSE;

UPDATE employees SET salary = salary + 5000 WHERE department_id = 1;
UPDATE projects SET status = 'Completed' WHERE status = 'Active' AND end_date < '2024-01-01';
UPDATE tasks SET priority = priority - 1 WHERE priority > 1;
UPDATE departments SET budget = budget * 1.1 WHERE name = 'Sales';
UPDATE task_comments SET comment_text = UPPER(comment_text) WHERE id = 1;

INSERT INTO departments (name, budget) VALUES ('R&D', 999999.99);
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (6, 'Frank', 'Geller', 'frank@company.com', 120000, '2024-01-01');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('AI Initiative', '2024-02-01', '2025-02-01', 'Planned');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (4, 'Model Training', 'Train neural network', 1, '2024-06-01 17:00:00');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 6, 'Data Scientist');

INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (1, 'Cleanup', 'Remove temporary instances', 3, '2024-05-01 17:00:00');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (6, 'Cleanup scheduled', 2);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (6, 'Task completed successfully', 1);

UPDATE projects SET priority_level = 2 WHERE project_name = 'Cloud Migration';
UPDATE employees SET salary = 150000 WHERE first_name = 'Alice' AND last_name = 'Smith';
UPDATE departments SET office_location = 'New York' WHERE name = 'Sales';
UPDATE project_assignments SET is_remote = TRUE WHERE role = 'UI Designer';
UPDATE tasks SET estimated_hours = 40 WHERE project_id = 1;

INSERT INTO departments (name, budget) VALUES ('Legal', 50000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (7, 'Grace', 'Hopper', 'grace@company.com', 110000, '2024-02-01');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 7, 'Analyst');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Compliance Review', '2024-03-01', '2024-06-01', 'Planned');
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (5, 'Audit Docs', 'Review internal contracts', 1, '2024-05-01 17:00:00');

UPDATE departments SET office_location = 'London' WHERE name = 'Finance';
UPDATE employees SET salary = salary + 1000 WHERE hire_date < '2020-01-01';
UPDATE tasks SET description = 'Update: ' || description WHERE priority = 1;
UPDATE project_assignments SET role = 'Lead ' || role WHERE project_id = 1 AND employee_id = 1;
UPDATE projects SET priority_level = 3 WHERE status = 'Planned';

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (5, 'Waiting for legal approval', 7);
INSERT INTO tasks (project_id, title, description, priority, due_date) VALUES (5, 'Drafting Policies', 'Write new security guidelines', 2, '2024-05-15 17:00:00');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Security Upgrade', '2024-04-01', '2024-09-01', 'Planned');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (7, 'Drafting started', 7);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (8, 'Reviewing policies', 1);

UPDATE employees SET salary = 90000 WHERE salary < 80000;
UPDATE projects SET status = 'Ongoing' WHERE status = 'Planned' AND project_name LIKE '%Migration%';
UPDATE departments SET budget = budget * 1.05 WHERE budget > 200000;
UPDATE tasks SET estimated_hours = 20 WHERE priority = 2;
UPDATE project_assignments SET is_remote = FALSE WHERE role = 'Lead Architect';