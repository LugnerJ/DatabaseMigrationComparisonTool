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
    name TEXT NOT NULL,
    budget NUMERIC(15, 2),
    location TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name TEXT NOT NULL,
    last_name TEXT NOT NULL,
    email TEXT UNIQUE NOT NULL,
    department_id INTEGER REFERENCES departments(id),
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name TEXT NOT NULL,
    start_date DATE,
    end_date DATE,
    status TEXT DEFAULT 'planned',
    priority INTEGER DEFAULT 1
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title TEXT NOT NULL,
    description TEXT,
    assigned_to INTEGER REFERENCES employees(id),
    due_date DATE,
    estimated_hours INTEGER
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role TEXT,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_by INTEGER REFERENCES employees(id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO developer_user;

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000.00, 'New York');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000.00, 'San Francisco');
INSERT INTO departments (name, budget, location) VALUES ('HR', 100000.00, 'Chicago');

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 2, 75000);

INSERT INTO projects (project_name, start_date, end_date, status, priority) VALUES ('Alpha', '2023-01-01', '2023-12-31', 'active', 2);
INSERT INTO projects (project_name, start_date, end_date, status, priority) VALUES ('Beta', '2023-06-01', '2024-06-01', 'planned', 1);

INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Design Database', 'Create physical schema', 1, '2023-02-01', 40);
INSERT INTO tasks (project_id, title, description, assigned_to, due_date, estimated_hours) VALUES (1, 'Develop API', 'Implement REST endpoints', 2, '2023-03-01', 80);

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Initial schema review complete', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Waiting for DB approval', 1);

ALTER TABLE employees ADD COLUMN phone_number TEXT;
ALTER TABLE projects ADD COLUMN client_name TEXT;
ALTER TABLE departments ADD COLUMN manager_id INTEGER;

INSERT INTO departments (name, budget, location) VALUES ('Support', 150000.00, 'Austin');
INSERT INTO departments (name, budget, location) VALUES ('Sales', 300000.00, 'Seattle');
INSERT INTO departments (name, budget, location) VALUES ('Legal', 250000.00, 'DC');
INSERT INTO departments (name, budget, location) VALUES ('Finance', 400000.00, 'Boston');
INSERT INTO departments (name, budget, location) VALUES ('Logistics', 120000.00, 'Dallas');

INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Bob', 'Brown', 'bob.b@corp.com', 3, 60000, '555-0101');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Charlie', 'Davis', 'charlie.d@corp.com', 4, 85000, '555-0102');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Eve', 'Miller', 'eve.m@corp.com', 2, 78000, '555-0103');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Frank', 'Wilson', 'frank.w@corp.com', 5, 72000, '555-0104');
INSERT INTO employees (first_name, last_name, email, department_id, salary, phone_number) VALUES ('Grace', 'Moore', 'grace.m@corp.com', 6, 92000, '555-0105');

INSERT INTO projects (project_name, client_name, status, priority) VALUES ('Gamma', 'Acme Corp', 'active', 3);
INSERT INTO projects (project_name, client_name, status, priority) VALUES ('Delta', 'Global Inc', 'completed', 1);
INSERT INTO projects (project_name, client_name, status, priority) VALUES ('Epsilon', 'Tech Solutions', 'active', 2);

INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Setup environment', 3, 10);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (2, 'Finalize contract', 4, 20);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours) VALUES (3, 'Hardware procurement', 5, 50);

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (3, 'Hardware delayed', 3);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (4, 'Ready to sign', 4);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (5, 'Pending budget approval', 5);

UPDATE projects SET status = 'active' WHERE priority > 2;
UPDATE employees SET salary = salary + 5000 WHERE salary < 80000;
UPDATE departments SET budget = budget * 1.1 WHERE location = 'New York';