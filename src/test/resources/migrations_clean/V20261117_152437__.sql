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
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50),
    manager_id INTEGER REFERENCES employees(id)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1,
    deadline TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    employee_id INTEGER REFERENCES employees(id),
    project_id INTEGER REFERENCES projects(id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 200000.00, 'Building E');

INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000.00, 'Senior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 85000.00, 'Junior Engineer');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 70000.00, 'HR Manager');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('David', 'Davis', 'david@company.com', 3, 75000.00, 'Marketing Specialist');
INSERT INTO employees (first_name, last_name, email, department_id, salary, job_title) VALUES ('Eve', 'White', 'eve@company.com', 4, 80000.00, 'Sales Representative');

INSERT INTO projects (title, description, status, manager_id) VALUES ('Alpha', 'Migration to Cloud', 'In Progress', 1);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Beta', 'Market Expansion', 'Planned', 4);
INSERT INTO projects (title, description, status, manager_id) VALUES ('Gamma', 'Internal Tooling', 'Completed', 1);

INSERT INTO tasks (project_id, title, assigned_to, priority) VALUES (1, 'Setup CI/CD', 1, 3);
INSERT INTO tasks (project_id, title, assigned_to, priority) VALUES (1, 'Refactor Auth', 2, 2);
INSERT INTO tasks (project_id, title, assigned_to, priority) VALUES (2, 'Website Redesign', 4, 1);
INSERT INTO tasks (project_id, title, assigned_to, priority) VALUES (3, 'Log Parsing', 2, 2);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Starting on the CI/CD pipeline implementation.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Let me know if you need help with the runner configs.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Review the auth PR by end of day.');

INSERT INTO project_assignments (employee_id, project_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 1, 'Developer');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (4, 2, 'Owner');
INSERT INTO project_assignments (employee_id, project_id, role) VALUES (2, 3, 'Support');

ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 50000.00;
ALTER TABLE tasks ALTER COLUMN priority SET DEFAULT 1;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN title SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN content SET NOT NULL;
ALTER TABLE projects ALTER COLUMN status SET DEFAULT 'Open';
ALTER TABLE employees ALTER COLUMN is_active SET DEFAULT TRUE;