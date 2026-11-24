DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS junior_dev;
CREATE TABLE departments (
    dept_id INTEGER PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    emp_id INTEGER PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    dept_id INTEGER REFERENCES departments(dept_id),
    hire_date DATE,
    salary INTEGER,
    active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(emp_id),
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    title VARCHAR(500),
    description TEXT,
    priority INTEGER,
    due_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(emp_id),
    content TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(emp_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER junior_dev WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;
GRANT SELECT ON departments TO junior_dev;
GRANT SELECT, UPDATE ON tasks TO junior_dev;
GRANT SELECT, INSERT ON task_comments TO junior_dev;
GRANT SELECT ON projects TO junior_dev;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN audit_trail VARCHAR(1000);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE tasks ADD COLUMN complexity_score INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(50);
ALTER TABLE task_comments ADD COLUMN attachment_path VARCHAR(500);
ALTER TABLE project_assignments ADD COLUMN hourly_rate NUMERIC(10, 2);
ALTER TABLE project_assignments ADD COLUMN contract_type VARCHAR(50);
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (1, 'Engineering', 'Building A', 500000.00, 'ENG-001');
INSERT INTO departments (dept_id, dept_name, location, budget, internal_code) VALUES (2, 'Design', 'Building B', 200000.00, 'DSN-001');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number) VALUES (101, 'Alice', 'Smith', 'alice@company.com', 1, '2023-01-10', 95000, '555-0101');
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id, hire_date, salary, phone_number) VALUES (102, 'Bob', 'Jones', 'bob@company.com', 2, '2023-02-15', 75000, '555-0102');
INSERT INTO projects (project_id, project_name, start_date, end_date, manager_id, status, priority_level) VALUES (1, 'Cloud Migration', '2023-06-01', '2024-06-01', 101, 'Active', 'High');
INSERT INTO tasks (task_id, project_id, title, description, priority, complexity_score, estimated_hours) VALUES (5001, 1, 'Database Refactor', 'Rewrite core schemas', 1, 8, 40);
INSERT INTO task_comments (comment_id, task_id, author_id, content, visibility_level) VALUES (9001, 5001, 102, 'Initial review completed.', 'Public');
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_name, hourly_rate) VALUES (10001, 1, 102, 'Developer', 65.00);
UPDATE departments SET budget = 550000.00 WHERE dept_id = 1;
UPDATE employees SET salary = 98000 WHERE emp_id = 101;
UPDATE projects SET status = 'Completed' WHERE project_id = 1;
UPDATE tasks SET priority = 2 WHERE task_id = 5001;
UPDATE task_comments SET content = 'Re-review pending' WHERE comment_id = 9001;
UPDATE project_assignments SET hourly_rate = 70.00 WHERE assignment_id = 10001;
ALTER TABLE departments RENAME COLUMN location TO building_site;
ALTER TABLE employees RENAME COLUMN phone_number TO contact_number;
ALTER TABLE tasks RENAME COLUMN complexity_score TO task_difficulty;
ALTER TABLE projects RENAME COLUMN status TO project_phase;
ALTER TABLE task_comments RENAME COLUMN visibility_level TO comment_visibility;
ALTER TABLE project_assignments RENAME COLUMN role_name TO project_role;