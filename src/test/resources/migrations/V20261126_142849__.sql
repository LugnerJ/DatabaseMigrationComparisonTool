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
    department_id INTEGER REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    description TEXT,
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
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (employee_id, project_id)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000, 'Building B');

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'john.doe@corp.com', 80000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jane.smith@corp.com', 85000);

INSERT INTO projects (name, description, status) VALUES ('Migration Project', 'Database migration task', 'active');

INSERT INTO tasks (project_id, assigned_to, title, description) VALUES (1, 1, 'Initial Setup', 'Set up the dev environment');
INSERT INTO tasks (project_id, assigned_to, title, description) VALUES (1, 2, 'Data Cleaning', 'Normalize existing user data');

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Started the task.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Waiting for source data.');

INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (employee_id, project_id, role_name) VALUES (2, 1, 'Contributor');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE tasks ADD COLUMN severity VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN date_of_birth DATE;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);

INSERT INTO departments (name, budget, location) VALUES ('Sales', 200000, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 150000, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Operations', 300000, 'Building E');

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Alice', 'Brown', 'alice@corp.com', 60000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (3, 'Bob', 'White', 'bob@corp.com', 70000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Charlie', 'Green', 'charlie@corp.com', 90000);

INSERT INTO projects (name, description, status, progress_percentage) VALUES ('Web Redesign', 'Update UI', 'in-progress', 45);
INSERT INTO projects (name, description, status, progress_percentage) VALUES ('Security Audit', 'Review logs', 'pending', 0);
INSERT INTO projects (name, description, status, progress_percentage) VALUES ('Mobile App', 'Native build', 'active', 15);

INSERT INTO tasks (project_id, assigned_to, title, description, severity) VALUES (2, 3, 'Fix Login', 'Fix CSS issues', 'High');
INSERT INTO tasks (project_id, assigned_to, title, description, severity) VALUES (2, 3, 'Fix Logo', 'Add new brand asset', 'Low');
INSERT INTO tasks (project_id, assigned_to, title, description, severity) VALUES (3, 4, 'API Sync', 'Endpoints for Auth', 'Medium');

INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Fixed login UI.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 3, 'Logo pending approval.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (5, 4, 'API structure defined.');

UPDATE employees SET salary = salary + 5000 WHERE salary < 75000;
UPDATE projects SET status = 'completed' WHERE progress_percentage = 100;
UPDATE tasks SET is_completed = TRUE WHERE title = 'Initial Setup';
UPDATE departments SET budget = budget * 1.05 WHERE name = 'Engineering';
UPDATE employees SET is_active = FALSE WHERE email = 'alice@corp.com';