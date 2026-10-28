DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255)
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER
);

CREATE TABLE project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    deadline DATE,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES project_tasks(id),
    employee_id INTEGER REFERENCES employees(id),
    hours_allocated INTEGER,
    task_phase VARCHAR(50)
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT ON project_tasks TO developer_user;
GRANT INSERT ON task_comments TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 250000.00, 'Building B');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Building C');
INSERT INTO departments (name, budget, location) VALUES ('Human Resources', 150000.00, 'Building D');
INSERT INTO departments (name, budget, location) VALUES ('Research', 400000.00, 'Building E');

INSERT INTO employees (full_name, email, department_id, salary, status) VALUES ('Alice Smith', 'alice@company.com', 1, 95000, 'Active');
INSERT INTO employees (full_name, email, department_id, salary, status) VALUES ('Bob Jones', 'bob@company.com', 1, 88000, 'Active');
INSERT INTO employees (full_name, email, department_id, salary, status) VALUES ('Charlie Brown', 'charlie@company.com', 2, 75000, 'Active');
INSERT INTO employees (full_name, email, department_id, salary, status) VALUES ('Diana Prince', 'diana@company.com', 3, 92000, 'Active');
INSERT INTO employees (full_name, email, department_id, salary, status) VALUES ('Evan Wright', 'evan@company.com', 4, 65000, 'Active');

INSERT INTO projects (title, description, start_date, end_date, priority_level) VALUES ('Alpha', 'Migration project', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (title, description, start_date, end_date, priority_level) VALUES ('Beta', 'Refactor project', '2023-06-01', '2024-06-01', 2);
INSERT INTO projects (title, description, start_date, end_date, priority_level) VALUES ('Gamma', 'Cloud integration', '2023-08-01', '2024-08-01', 3);

INSERT INTO project_tasks (project_id, title, assigned_to, deadline, is_completed) VALUES (1, 'Setup DB', 1, '2023-02-01', TRUE);
INSERT INTO project_tasks (project_id, title, assigned_to, deadline, is_completed) VALUES (1, 'Design Schema', 2, '2023-03-01', FALSE);
INSERT INTO project_tasks (project_id, title, assigned_to, deadline, is_completed) VALUES (2, 'API Docs', 3, '2023-09-01', FALSE);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 1, 'Database initialized successfully.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 2, 'Work in progress on normalization.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Documentation is 50% complete.');

ALTER TABLE projects ADD COLUMN status VARCHAR(20) DEFAULT 'Planned';
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE departments ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE employees ADD COLUMN office_floor INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(12, 2);
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(10);
ALTER TABLE departments ADD COLUMN is_active BOOLEAN DEFAULT TRUE;
ALTER TABLE project_members ADD COLUMN hours_per_week INTEGER;

-- Ensure consistency
UPDATE projects SET status = 'In Progress' WHERE priority_level < 3;
UPDATE employees SET office_floor = 1 WHERE department_id = 1;
UPDATE departments SET manager_id = 1 WHERE id = 1;

-- Creating a secondary structure to simulate further system growth
CREATE TABLE audits (
    id SERIAL PRIMARY KEY,
    table_name VARCHAR(100),
    action_type VARCHAR(50),
    execution_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO audits (table_name, action_type) VALUES ('employees', 'INSERT');
INSERT INTO audits (table_name, action_type) VALUES ('projects', 'UPDATE');
INSERT INTO audits (table_name, action_type) VALUES ('departments', 'INSERT');

-- Final sanity check updates
UPDATE employees SET salary = salary * 1.05 WHERE department_id = 1;
UPDATE projects SET budget_estimate = 50000.00 WHERE title = 'Alpha';
UPDATE project_tasks SET priority = 'High' WHERE is_completed = FALSE;
UPDATE task_comments SET importance_level = 5 WHERE content LIKE '%important%';
UPDATE project_members SET hours_per_week = 40 WHERE role = 'Lead';