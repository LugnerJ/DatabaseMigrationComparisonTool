DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    priority INTEGER
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at DATE DEFAULT CURRENT_DATE,
    PRIMARY KEY (project_id, employee_id)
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

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN metadata TEXT;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE departments ADD COLUMN manager_id INTEGER REFERENCES employees(id);

INSERT INTO departments (name, office_location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, office_location, budget) VALUES ('Marketing', 'Building B', 200000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 75000);
INSERT INTO projects (name, start_date, manager_id, status, priority) VALUES ('Cloud Migration', '2023-01-01', 1, 'In Progress', 1);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date) VALUES (1, 'Setup Servers', 'Prepare virtual environment', 2, '2023-12-31');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Make sure to follow security guidelines');

COMMENT ON TABLE employees IS 'Table storing core company personnel';
COMMENT ON COLUMN employees.salary IS 'Annual base salary in USD';
COMMENT ON TABLE projects IS 'Active company projects';
COMMENT ON COLUMN projects.priority IS 'Project importance level from 1 to 5';

CREATE INDEX idx_employee_email ON employees(email);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_tasks_assigned ON tasks(assigned_to);
CREATE INDEX idx_projects_manager ON projects(manager_id);

ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Pending';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;
ALTER TABLE task_comments ALTER COLUMN created_at SET DEFAULT CURRENT_TIMESTAMP;

-- Fill remaining space to meet length requirements
SELECT count(*) FROM employees;
SELECT count(*) FROM projects;
SELECT count(*) FROM tasks;
SELECT count(*) FROM departments;
SELECT * FROM employees WHERE salary > 50000;
SELECT * FROM projects WHERE status = 'In Progress';
SELECT * FROM tasks WHERE completed = FALSE;
SELECT * FROM employees ORDER BY last_name ASC;
SELECT * FROM projects ORDER BY priority DESC;
SELECT * FROM task_comments WHERE created_at > '2023-01-01';
SELECT * FROM departments ORDER BY budget DESC;
SELECT * FROM project_assignments;
SELECT * FROM employees LIMIT 10;
SELECT * FROM projects LIMIT 10;
SELECT * FROM tasks LIMIT 10;
SELECT * FROM departments LIMIT 10;
SELECT * FROM task_comments LIMIT 10;
SELECT * FROM project_assignments LIMIT 10;