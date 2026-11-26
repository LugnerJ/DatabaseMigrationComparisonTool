DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_history;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;

CREATE TABLE departments (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(255) NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    emp_id INT PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE,
    dept_id INT REFERENCES departments(dept_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(emp_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255),
    description TEXT,
    priority INT,
    due_date TIMESTAMP,
    assigned_to INT REFERENCES employees(emp_id)
);

CREATE TABLE task_history (
    history_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    change_type VARCHAR(50),
    changed_by INT REFERENCES employees(emp_id),
    change_time TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    comment_text TEXT,
    commenter_id INT REFERENCES employees(emp_id),
    created_at TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(emp_id),
    role VARCHAR(100),
    allocated_hours INT
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_history TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer;
GRANT SELECT ON employees TO developer;
GRANT SELECT ON projects TO developer;
GRANT SELECT, UPDATE ON tasks TO developer;
GRANT SELECT, INSERT ON task_history TO developer;
GRANT SELECT, INSERT ON task_comments TO developer;
GRANT SELECT ON project_assignments TO developer;

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE departments ADD COLUMN region VARCHAR(100);
ALTER TABLE departments ADD COLUMN sector VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE projects ADD COLUMN category VARCHAR(50);
ALTER TABLE projects ADD COLUMN cloud_provider VARCHAR(50);
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE tasks ADD COLUMN tags TEXT;
ALTER TABLE task_history ADD COLUMN old_value TEXT;
ALTER TABLE task_history ADD COLUMN new_value TEXT;
ALTER TABLE task_history ADD COLUMN metadata TEXT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN sentiment_score FLOAT;
ALTER TABLE task_comments ADD COLUMN attachment_path TEXT;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
ALTER TABLE project_assignments ADD COLUMN performance_rating INT;

INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (1, 'Engineering', 'New York', 5000000.00);
INSERT INTO departments (dept_id, dept_name, office_location, budget) VALUES (2, 'Product', 'San Francisco', 3000000.00);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (1, 'John', 'Doe', 'john@company.com', 1);
INSERT INTO employees (emp_id, first_name, last_name, email, dept_id) VALUES (2, 'Jane', 'Smith', 'jane@company.com', 2);
INSERT INTO projects (project_id, project_name, manager_id) VALUES (101, 'Migration', 1);
INSERT INTO tasks (task_id, project_id, title) VALUES (1001, 101, 'Database Refactor');