DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS alice_user;
DROP ROLE IF EXISTS bob_user;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    job_title VARCHAR(100)
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    budget_allocated INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    status VARCHAR(50),
    due_date DATE,
    complexity_score INTEGER
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    assigned_at DATE
);
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT manager_role TO alice_user;
GRANT developer_role TO bob_user;
GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON tasks TO manager_role;
GRANT SELECT, INSERT, UPDATE ON task_comments TO manager_role;
GRANT SELECT, INSERT ON tasks TO developer_role;
GRANT SELECT, UPDATE ON tasks TO developer_role;
GRANT SELECT ON projects TO developer_role;
GRANT SELECT ON employees TO developer_role;
INSERT INTO departments (name, location, budget, is_active) VALUES ('Engineering', 'New York', 500000, TRUE);
INSERT INTO departments (name, location, budget, is_active) VALUES ('Design', 'San Francisco', 250000, TRUE);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2022-01-10', 95000, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, '2022-02-15', 85000, 'UI Designer');
INSERT INTO projects (title, description, start_date, end_date, priority, budget_allocated) VALUES ('Database Migration', 'Migrate internal systems', '2023-10-01', '2024-03-01', 1, 150000);
INSERT INTO tasks (project_id, assigned_to, task_name, status, due_date, complexity_score) VALUES (1, 1, 'Schema Design', 'In Progress', '2023-12-01', 8);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Initial schema definition completed.');
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN contact_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN is_completed BOOLEAN DEFAULT FALSE;
ALTER TABLE tasks ADD COLUMN notes TEXT;
INSERT INTO departments (name, location, budget, is_active) VALUES ('HR', 'Chicago', 100000, TRUE);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, job_title) VALUES ('Alice', 'Wonder', 'alice@corp.com', 3, '2023-05-01', 70000, 'HR Manager');
INSERT INTO tasks (project_id, assigned_to, task_name, status, due_date, complexity_score, notes) VALUES (1, 2, 'UI Components', 'Pending', '2023-12-15', 5, 'Requires Figma access');
INSERT INTO projects (title, description, start_date, end_date, priority, budget_allocated, is_completed) VALUES ('Legacy Cleanup', 'Remove old tables', '2023-11-01', '2024-01-01', 3, 20000, FALSE);
UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Senior Engineer';
UPDATE projects SET budget_allocated = budget_allocated + 10000 WHERE priority = 1;
UPDATE tasks SET status = 'Completed' WHERE task_name = 'Schema Design';
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Work finished ahead of schedule.');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_at) VALUES (1, 1, 'Lead Architect', '2023-10-01');
INSERT INTO project_assignments (project_id, employee_id, role_description, assigned_at) VALUES (1, 2, 'UI Support', '2023-10-15');
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'DSN-01' WHERE name = 'Design';
UPDATE departments SET internal_code = 'HR-01' WHERE name = 'HR';
INSERT INTO tasks (project_id, assigned_to, task_name, status, due_date, complexity_score, notes) VALUES (1, 1, 'Final Review', 'Pending', '2024-02-01', 2, 'Final sign off needed');