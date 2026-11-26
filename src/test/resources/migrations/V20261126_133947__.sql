DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS analyst_user;

CREATE ROLE manager_role;
CREATE ROLE analyst_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority INTEGER,
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_date DATE
);

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT ON departments TO analyst_user;
GRANT SELECT ON employees TO analyst_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(100);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 100000, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 200000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 150000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Johnson', 'bob.j@corp.com', 2, 70000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Williams', 'alice.w@corp.com', 3, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie.b@corp.com', 4, 60000);

INSERT INTO projects (title, manager_id, priority, budget_allocated) VALUES ('Migration Project', 1, 1, 50000);
INSERT INTO projects (title, manager_id, priority, budget_allocated) VALUES ('UI Refresh', 2, 2, 25000);
INSERT INTO projects (title, manager_id, priority, budget_allocated) VALUES ('Database Optimization', 1, 1, 10000);

INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Schema Design', 1, 40);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (1, 'Data Import', 2, 80);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'CSS Updates', 2, 20);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial design looks good.', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Need more tables.', 2);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Developer');

UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET progress_percentage = 50 WHERE project_id = 1;
UPDATE tasks SET status = 'IN_PROGRESS' WHERE task_id = 1;

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Dave', 'Wilson', 'dave.w@corp.com', 5, 55000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Davis', 'eve.d@corp.com', 5, 58000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Frank', 'Miller', 'frank.m@corp.com', 1, 75000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Grace', 'Moore', 'grace.m@corp.com', 2, 65000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Hank', 'Taylor', 'hank.t@corp.com', 3, 72000);

UPDATE departments SET budget = budget + 10000 WHERE name = 'Engineering';
UPDATE departments SET location = 'Building F' WHERE name = 'Marketing';

INSERT INTO projects (title, manager_id, priority, budget_allocated) VALUES ('Q4 Goal', 3, 3, 5000);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (3, 'Review Logs', 4, 10);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Checked logs for errors.', 4);

ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE tasks ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE employees ADD COLUMN termination_date DATE;
ALTER TABLE projects ADD COLUMN project_lead VARCHAR(100);
ALTER TABLE tasks ADD COLUMN created_by_user VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(100);
ALTER TABLE task_comments ADD COLUMN is_resolved BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN skill_level INTEGER;