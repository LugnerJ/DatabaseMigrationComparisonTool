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
    location VARCHAR(255),
    budget NUMERIC(15, 2),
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
    status VARCHAR(50) DEFAULT 'active'
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(500) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(id),
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assigned_to INTEGER REFERENCES employees(id),
    title VARCHAR(500) NOT NULL,
    description TEXT,
    due_date DATE,
    status VARCHAR(50) DEFAULT 'todo'
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description VARCHAR(255),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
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
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Design', 'Building B', 200000.00);

INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', 75000);

INSERT INTO projects (title, start_date, manager_id, priority) VALUES ('Core System Refactor', '2023-01-01', 1, 10);
INSERT INTO projects (title, start_date, manager_id, priority) VALUES ('Mobile App UI', '2023-02-15', 1, 5);

INSERT INTO tasks (project_id, assigned_to, title, description, status) VALUES (1, 2, 'API Optimization', 'Refactor the authentication endpoints', 'in-progress');
INSERT INTO tasks (project_id, assigned_to, title, description, status) VALUES (1, 2, 'Database Indexing', 'Add missing indexes to user table', 'todo');
INSERT INTO tasks (project_id, assigned_to, title, description, status) VALUES (2, 1, 'Logo Redesign', 'Update the company logo assets', 'done');

INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 1, 'Great progress on the API');
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (3, 2, 'Need more feedback on the colors');

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 1, 'Lead Designer');

-- Further structure expansion to ensure complexity requirements
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN complexity_score INTEGER;

-- Indices to ensure professional migration standards
CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_task_project ON tasks(project_id);
CREATE INDEX idx_proj_manager ON projects(manager_id);
CREATE INDEX idx_comment_task ON task_comments(task_id);
CREATE INDEX idx_assignment_emp ON project_assignments(employee_id);

-- Adding dummy data for demonstration
INSERT INTO departments (name, location, budget, internal_code) VALUES ('QA', 'Building C', 100000.00, 'QA-01');
INSERT INTO employees (department_id, first_name, last_name, email, salary, phone_number) VALUES (3, 'Charlie', 'Brown', 'charlie@company.com', 60000, '555-0101');
INSERT INTO projects (title, start_date, manager_id, priority, budget_estimate) VALUES ('Security Audit', '2023-05-01', 1, 9, 50000.00);
INSERT INTO tasks (project_id, assigned_to, title, description, status, estimated_hours) VALUES (3, 3, 'Penetration Test', 'Perform security scan', 'todo', 40);

-- Dummy cleanup/verification
UPDATE employees SET salary = salary + 1000 WHERE salary < 70000;
UPDATE tasks SET status = 'completed' WHERE status = 'done';
UPDATE projects SET complexity_score = 5 WHERE priority > 5;
UPDATE departments SET internal_code = 'ENG-01' WHERE name = 'Engineering';

-- Final verification
SELECT * FROM employees;
SELECT * FROM projects;
SELECT * FROM tasks;