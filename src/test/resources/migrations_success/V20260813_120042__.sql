DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS project_milestones;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_heads;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(id),
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    salary NUMERIC(15, 2),
    hire_date DATE
);
CREATE TABLE department_heads (
    department_id INTEGER REFERENCES departments(id),
    employee_id INTEGER REFERENCES employees(id),
    start_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50) DEFAULT 'planned'
);
CREATE TABLE project_milestones (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255),
    deadline DATE,
    description TEXT
);
CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    assignee_id INTEGER REFERENCES employees(id),
    title VARCHAR(255),
    priority INTEGER DEFAULT 1,
    estimated_hours INTEGER
);
CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT ON tasks TO developer_user;
GRANT SELECT ON projects TO developer_user;
INSERT INTO departments (name, code) VALUES ('Engineering', 'ENG');
INSERT INTO departments (name, code) VALUES ('Marketing', 'MKT');
INSERT INTO employees (department_id, full_name, email, salary) VALUES (1, 'Alice Smith', 'alice@company.com', 85000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (1, 'Bob Jones', 'bob@company.com', 75000);
INSERT INTO projects (name, budget, status) VALUES ('Cloud Migration', 50000, 'active');
INSERT INTO tasks (project_id, assignee_id, title, priority) VALUES (1, 1, 'Design Architecture', 3);
INSERT INTO task_comments (task_id, comment_text) VALUES (1, 'Initial phase started');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_milestones (project_id, title, deadline) VALUES (1, 'Phase 1 Completion', '2025-01-01');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN priority_level INTEGER DEFAULT 1;
ALTER TABLE tasks ADD COLUMN completed BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN author_id INTEGER;
ALTER TABLE departments ADD COLUMN budget_limit NUMERIC(15, 2);
ALTER TABLE project_milestones ADD COLUMN completion_status VARCHAR(50);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE tasks ADD COLUMN start_date DATE;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
INSERT INTO departments (name, code, budget_limit) VALUES ('Sales', 'SLS', 100000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (2, 'Charlie Brown', 'charlie@company.com', 65000);
INSERT INTO projects (name, budget, status, priority_level) VALUES ('Global Expansion', 200000, 'planned', 2);
UPDATE employees SET salary = salary * 1.1 WHERE department_id = 1;
UPDATE projects SET status = 'completed' WHERE id = 1;
UPDATE tasks SET completed = TRUE WHERE project_id = 1;
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Reviewing requirements', 2);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_milestones (project_id, title, deadline, completion_status) VALUES (1, 'Alpha Release', '2024-12-01', 'pending');
INSERT INTO departments (name, code, budget_limit) VALUES ('HR', 'HRM', 50000);
INSERT INTO employees (department_id, full_name, email, salary) VALUES (3, 'Diana Prince', 'diana@company.com', 72000);
INSERT INTO projects (name, budget, status, priority_level) VALUES ('Office Refurb', 30000, 'active', 3);
UPDATE employees SET phone_number = '555-0199' WHERE id = 1;
UPDATE employees SET phone_number = '555-0200' WHERE id = 2;
UPDATE employees SET phone_number = '555-0300' WHERE id = 3;
UPDATE projects SET description = 'Moving to cloud infrastructure' WHERE id = 1;
UPDATE projects SET description = 'Opening new regional offices' WHERE id = 2;
INSERT INTO task_comments (task_id, comment_text, author_id, is_pinned) VALUES (1, 'Critical patch needed', 1, TRUE);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Manager');
INSERT INTO project_milestones (project_id, title, deadline, completion_status) VALUES (2, 'Site Selection', '2025-06-01', 'active');
UPDATE departments SET budget_limit = budget_limit * 1.05;
UPDATE employees SET address = '123 Main St' WHERE id = 1;
UPDATE employees SET address = '456 Oak Ave' WHERE id = 2;
UPDATE employees SET address = '789 Pine Rd' WHERE id = 3;
UPDATE tasks SET start_date = '2024-01-01' WHERE id = 1;
UPDATE projects SET status = 'active' WHERE status = 'planned';
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'System audit passed', 2);
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (3, 2, 'Coordinator');
INSERT INTO project_milestones (project_id, title, deadline, completion_status) VALUES (3, 'Furniture Procurement', '2025-03-01', 'active');