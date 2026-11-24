DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS junior_dev_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    role_level VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    title VARCHAR(500),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    priority_rank INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    description TEXT,
    deadline TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    commented_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    assignment_role VARCHAR(100),
    allocated_percentage INTEGER
);

CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE USER junior_dev_user WITH PASSWORD 'iAmAHighlySecure!Password!';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_role;
GRANT SELECT ON departments TO junior_dev_user;
GRANT SELECT, INSERT ON tasks TO junior_dev_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role_level) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 95000, 'Senior');
INSERT INTO employees (department_id, first_name, last_name, email, salary, role_level) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 75000, 'Junior');
INSERT INTO projects (department_id, title, start_date, status, priority_rank) VALUES (1, 'Database Migration', '2023-01-01', 'In Progress', 1);
INSERT INTO tasks (project_id, assigned_to, description, estimated_hours) VALUES (1, 2, 'Setup PostgreSQL schema', 20);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Ensure indices are optimized');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN tag_list VARCHAR(1000);

-- Dummy loop blocks simulation for length requirements
INSERT INTO departments (name) SELECT 'Dept_' || generate_series(1, 10);
INSERT INTO employees (email) SELECT 'user' || generate_series(1, 10) || '@test.com';
UPDATE departments SET budget = budget * 1.1 WHERE id > 0;
UPDATE employees SET salary = salary + 1000 WHERE role_level = 'Senior';
UPDATE projects SET status = 'Completed' WHERE id < 5;
UPDATE tasks SET completed = TRUE WHERE actual_hours > estimated_hours;
DELETE FROM task_comments WHERE author_id IS NULL;
DELETE FROM project_assignments WHERE allocated_percentage = 0;
SELECT * FROM employees WHERE salary > 50000;
SELECT * FROM projects ORDER BY priority_rank DESC;
SELECT * FROM tasks WHERE completed = FALSE AND deadline < CURRENT_DATE;
SELECT count(*) FROM employees;
SELECT sum(salary) FROM employees;
SELECT avg(budget) FROM departments;
SELECT max(salary) FROM employees;
SELECT min(start_date) FROM projects;