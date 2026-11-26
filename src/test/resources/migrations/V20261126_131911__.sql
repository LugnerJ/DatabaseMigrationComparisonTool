DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title TEXT NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority INTEGER DEFAULT 1,
    status TEXT DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title TEXT NOT NULL,
    details TEXT,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, budget) VALUES ('Engineering', 500000.00), ('Design', 200000.00), ('Marketing', 300000.00);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000), ('Bob', 'Jones', 'bob@company.com', 1, '2021-03-22', 75000), ('Charlie', 'Brown', 'charlie@company.com', 2, '2022-06-10', 65000);
INSERT INTO projects (title, description, start_date, status) VALUES ('Database Migration', 'Migrate all tables to new structure', '2023-10-01', 'in-progress'), ('UI Overhaul', 'Redesign the front-end components', '2023-11-01', 'planned');
INSERT INTO tasks (project_id, assigned_to, title, details, is_completed) VALUES (1, 1, 'Initial Schema', 'Create tables', TRUE), (1, 2, 'Migration Script', 'Develop SQL scripts', FALSE), (2, 3, 'Draft Mockups', 'Draw initial sketches', FALSE);
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Completed the base table structure.'), (2, 2, 'Working on the constraints now.');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect'), (1, 2, 'Junior Dev'), (2, 3, 'UI Designer');

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN manager_id INTEGER REFERENCES employees(employee_id);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN office_location TEXT;
ALTER TABLE project_assignments ADD COLUMN is_primary_assignment BOOLEAN DEFAULT TRUE;

UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE projects SET manager_id = 1 WHERE project_id = 1;
UPDATE tasks SET estimated_hours = 40 WHERE project_id = 1;
UPDATE departments SET office_location = 'New York' WHERE department_id = 1;
UPDATE departments SET office_location = 'San Francisco' WHERE department_id = 2;
UPDATE departments SET office_location = 'London' WHERE department_id = 3;

INSERT INTO departments (name, budget, office_location) VALUES ('HR', 100000, 'Chicago');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, phone_number) VALUES ('Diana', 'Prince', 'diana@company.com', 4, '2023-01-01', 90000, '555-0202');

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000;
ALTER TABLE projects ALTER COLUMN priority SET DEFAULT 2;
ALTER TABLE tasks ALTER COLUMN is_completed SET DEFAULT FALSE;

UPDATE tasks SET estimated_hours = 20 WHERE task_id = 3;
UPDATE project_assignments SET is_primary_assignment = FALSE WHERE assignment_id = 2;
UPDATE projects SET status = 'completed' WHERE project_id = 1;

INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Mockups finalized.');
INSERT INTO tasks (project_id, assigned_to, title, details, estimated_hours) VALUES (2, 3, 'React Components', 'Build components based on mockups', 80);
INSERT INTO project_assignments (project_id, employee_id, role_description, is_primary_assignment) VALUES (2, 3, 'Lead UI Developer', TRUE);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO project_manager_user;
GRANT ALL PRIVILEGES ON ALL SEQUENCES IN SCHEMA public TO project_manager_user;

SELECT * FROM employees WHERE salary > 70000;
SELECT t.title, p.title AS project FROM tasks t JOIN projects p ON t.project_id = p.project_id;
SELECT d.name, SUM(e.salary) FROM departments d LEFT JOIN employees e ON d.department_id = e.department_id GROUP BY d.name;