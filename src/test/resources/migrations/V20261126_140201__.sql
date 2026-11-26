DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_user;

CREATE TABLE departments (
    dept_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);

CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    dept_id INTEGER REFERENCES departments(dept_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE,
    performance_rating INTEGER
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(500),
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    budget_allocated INTEGER
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(emp_id),
    title VARCHAR(255),
    priority INTEGER,
    due_date TIMESTAMP,
    completed BOOLEAN DEFAULT FALSE,
    complexity_level INTEGER
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(emp_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    emp_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE ROLE manager_role;
CREATE ROLE developer_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO manager_role;
GRANT SELECT ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 5000000, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 2000000, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 1000000, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 3000000, 'Chicago');
INSERT INTO departments (name, budget, location) VALUES ('Support', 500000, 'Seattle');

INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 85000, '2020-01-15');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 92000, '2019-05-20');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Alice', 'Brown', 'alice.brown@corp.com', 75000, '2021-03-10');
INSERT INTO employees (dept_id, first_name, last_name, email, salary, hire_date) VALUES (3, 'Bob', 'Davis', 'bob.davis@corp.com', 65000, '2022-07-01');

INSERT INTO projects (title, description, start_date, status, budget_allocated) VALUES ('Migration Alpha', 'DB migration project', '2023-01-01', 'Active', 100000);
INSERT INTO projects (title, description, start_date, status, budget_allocated) VALUES ('Web Redesign', 'Frontend overhaul', '2023-02-15', 'Planning', 200000);

INSERT INTO tasks (project_id, assigned_to, title, priority, complexity_level) VALUES (1, 1, 'Setup DB schemas', 1, 5);
INSERT INTO tasks (project_id, assigned_to, title, priority, complexity_level) VALUES (1, 2, 'Write migration scripts', 1, 8);
INSERT INTO tasks (project_id, assigned_to, title, priority, complexity_level) VALUES (2, 3, 'Design UI mockups', 2, 4);

INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Schema created successfully.', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Ready for review.', 1);

INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, emp_id, role_name) VALUES (2, 3, 'UX Designer');

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_score INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE task_comments ADD COLUMN is_read BOOLEAN DEFAULT FALSE;

UPDATE employees SET phone_number = '555-0101' WHERE emp_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE emp_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE emp_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE emp_id = 4;

UPDATE projects SET priority_score = 10 WHERE project_id = 1;
UPDATE projects SET priority_score = 8 WHERE project_id = 2;

UPDATE tasks SET estimated_hours = 40 WHERE task_id = 1;
UPDATE tasks SET estimated_hours = 80 WHERE task_id = 2;
UPDATE tasks SET estimated_hours = 20 WHERE task_id = 3;

UPDATE departments SET internal_code = 'ENG01' WHERE dept_id = 1;
UPDATE departments SET internal_code = 'MKT01' WHERE dept_id = 2;
UPDATE departments SET internal_code = 'HR01' WHERE dept_id = 3;
UPDATE departments SET internal_code = 'SAL01' WHERE dept_id = 4;
UPDATE departments SET internal_code = 'SUP01' WHERE dept_id = 5;

UPDATE task_comments SET is_read = TRUE WHERE comment_id = 1;