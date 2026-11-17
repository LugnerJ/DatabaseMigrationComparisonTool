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
    code VARCHAR(50) UNIQUE,
    budget NUMERIC(15, 2),
    location_city VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id),
    is_active BOOLEAN DEFAULT TRUE,
    role_level INTEGER DEFAULT 1
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority_rank INTEGER DEFAULT 0,
    manager_id INTEGER REFERENCES employees(id),
    status VARCHAR(50) DEFAULT 'planned'
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    title VARCHAR(255) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER DEFAULT 0,
    is_completed BOOLEAN DEFAULT FALSE,
    complexity_score INTEGER
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(id),
    author_id INTEGER REFERENCES employees(id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_description TEXT,
    allocated_percentage INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT ON projects TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON project_assignments TO developer_user;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN blocker_id INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level INTEGER DEFAULT 0;
ALTER TABLE project_assignments ADD COLUMN entry_date DATE DEFAULT CURRENT_DATE;

INSERT INTO departments (name, code, budget, location_city) VALUES ('Engineering', 'ENG01', 500000.00, 'New York');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Marketing', 'MKT01', 250000.00, 'San Francisco');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Human Resources', 'HR01', 100000.00, 'Chicago');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Finance', 'FIN01', 300000.00, 'Boston');
INSERT INTO departments (name, code, budget, location_city) VALUES ('Operations', 'OPS01', 400000.00, 'Austin');

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('John', 'Doe', 'j.doe@company.com', 85000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Jane', 'Smith', 'j.smith@company.com', 92000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Brown', 'a.brown@company.com', 78000, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'White', 'b.white@company.com', 72000, 3);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Green', 'c.green@company.com', 88000, 4);

INSERT INTO projects (title, description, start_date, end_date, manager_id) VALUES ('Cloud Migration', 'Migrate on-prem servers to cloud', '2024-01-01', '2024-06-01', 1);
INSERT INTO projects (title, description, start_date, end_date, manager_id) VALUES ('SEO Optimization', 'Improve web ranking', '2024-02-01', '2024-08-01', 3);
INSERT INTO projects (title, description, start_date, end_date, manager_id) VALUES ('HR System Upgrade', 'Update employee portal', '2024-03-01', '2024-09-01', 4);

INSERT INTO tasks (project_id, title, assigned_to, estimated_hours, complexity_score) VALUES (1, 'Database Schema Setup', 2, 20, 5);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours, complexity_score) VALUES (1, 'Load Balancer Config', 1, 15, 8);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours, complexity_score) VALUES (2, 'Keyword Analysis', 3, 40, 3);
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours, complexity_score) VALUES (3, 'Payroll Module Fix', 4, 30, 7);

INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_percentage) VALUES (1, 1, 'Project Manager', 50);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_percentage) VALUES (1, 2, 'Senior Developer', 100);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_percentage) VALUES (2, 3, 'Marketing Lead', 80);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocated_percentage) VALUES (3, 4, 'HR Coordinator', 60);

INSERT INTO task_comments (task_id, author_id, content) VALUES (1, 2, 'Schema defined successfully.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (2, 1, 'Waiting for cloud provider approval.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (3, 3, 'Researching keywords now.');
INSERT INTO task_comments (task_id, author_id, content) VALUES (4, 4, 'Testing payroll calculations.');

ALTER TABLE tasks ADD COLUMN priority VARCHAR(20) DEFAULT 'medium';
ALTER TABLE employees ADD COLUMN home_address TEXT;
ALTER TABLE departments ADD COLUMN region_id INTEGER;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;
ALTER TABLE task_comments ADD COLUMN reply_to_id INTEGER;

UPDATE projects SET category = 'IT' WHERE id = 1;
UPDATE projects SET category = 'Marketing' WHERE id = 2;
UPDATE projects SET category = 'Internal' WHERE id = 3;

UPDATE employees SET salary = salary * 1.05 WHERE salary < 80000;
UPDATE tasks SET priority = 'high' WHERE complexity_score > 6;
UPDATE tasks SET priority = 'low' WHERE complexity_score < 3;

UPDATE departments SET budget = budget * 1.10 WHERE name = 'Engineering';
UPDATE project_assignments SET is_primary = FALSE WHERE allocated_percentage < 50;

INSERT INTO departments (name, code, budget, location_city) VALUES ('Sales', 'SAL01', 200000.00, 'Miami');
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Diana', 'Prince', 'd.prince@company.com', 95000, 5);
INSERT INTO projects (title, description, start_date, end_date, manager_id, category) VALUES ('Market Expansion', 'Expand to new region', '2024-05-01', '2024-12-01', 5, 'Sales');
INSERT INTO tasks (project_id, title, assigned_to, estimated_hours, complexity_score, priority) VALUES (4, 'Territory Mapping', 5, 50, 4, 'medium');

UPDATE tasks SET actual_hours = 25 WHERE id = 1;
UPDATE tasks SET is_completed = TRUE WHERE id = 1;
UPDATE employees SET is_active = FALSE WHERE id = 4;
UPDATE projects SET status = 'in-progress' WHERE id = 1;
UPDATE projects SET status = 'completed' WHERE id = 2;
UPDATE departments SET internal_code = 'ENG_001' WHERE id = 1;

INSERT INTO task_comments (task_id, author_id, content, visibility_level) VALUES (1, 2, 'Task verified.', 1);
INSERT INTO task_comments (task_id, author_id, content, visibility_level) VALUES (2, 1, 'Reviewing requirements.', 0);
INSERT INTO task_comments (task_id, author_id, content, visibility_level) VALUES (3, 3, 'Draft submitted.', 0);
INSERT INTO task_comments (task_id, author_id, content, visibility_level) VALUES (4, 5, 'Mapping in progress.', 1);

UPDATE projects SET progress_percentage = 100 WHERE status = 'completed';
UPDATE projects SET progress_percentage = 45 WHERE status = 'in-progress';
UPDATE tasks SET blocker_id = NULL WHERE blocker_id IS NULL;
UPDATE employees SET phone_number = '555-0101' WHERE id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE id = 4;
UPDATE employees SET phone_number = '555-0105' WHERE id = 5;