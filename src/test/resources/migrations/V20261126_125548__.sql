DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id INTEGER PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    office_location VARCHAR(200),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id INTEGER PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE,
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id INTEGER PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    status_flag VARCHAR(20),
    manager_id INTEGER REFERENCES employees(employee_id)
);

CREATE TABLE tasks (
    task_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER
);

CREATE TABLE task_comments (
    comment_id INTEGER PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_body TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id INTEGER PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assignment_start_date DATE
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
GRANT SELECT ON projects TO developer_user;

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(100);
ALTER TABLE projects ADD COLUMN project_budget NUMERIC(15, 2);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN internal_notes TEXT;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER;
ALTER TABLE tasks ADD COLUMN labels VARCHAR(255);
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);

INSERT INTO departments (department_id, department_name, office_location, budget_code) VALUES (1, 'Engineering', 'Building A', 1001);
INSERT INTO departments (department_id, department_name, office_location, budget_code) VALUES (2, 'Design', 'Building B', 1002);

INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (1, 'John', 'Doe', 'john@example.com', 1, '2023-01-01', 80000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (2, 'Jane', 'Smith', 'jane@example.com', 2, '2023-02-01', 75000);

INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status_flag, manager_id) VALUES (10, 'Cloud Migration', '2024-01-01', '2024-12-31', 1, 'In Progress', 1);

INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours) VALUES (100, 10, 'Setup Database', 1, '2024-03-01', FALSE, 20);

INSERT INTO task_comments (comment_id, task_id, comment_body, author_id) VALUES (1000, 100, 'Initial setup started.', 1);

INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assignment_start_date) VALUES (500, 10, 1, 'Lead Architect', '2024-01-01');

INSERT INTO departments (department_id, department_name, office_location, budget_code) VALUES (3, 'HR', 'Building C', 1003);
INSERT INTO departments (department_id, department_name, office_location, budget_code) VALUES (4, 'Sales', 'Building D', 1004);
INSERT INTO departments (department_id, department_name, office_location, budget_code) VALUES (5, 'Marketing', 'Building E', 1005);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (3, 'Alice', 'Brown', 'alice@example.com', 3, '2023-03-01', 60000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (4, 'Bob', 'White', 'bob@example.com', 4, '2023-04-01', 65000);
INSERT INTO employees (employee_id, first_name, last_name, email, department_id, hire_date, salary) VALUES (5, 'Charlie', 'Green', 'charlie@example.com', 5, '2023-05-01', 70000);
INSERT INTO projects (project_id, project_name, start_date, end_date, priority_level, status_flag, manager_id) VALUES (11, 'Product Launch', '2024-02-01', '2024-08-31', 2, 'Planning', 2);
INSERT INTO tasks (task_id, project_id, task_description, assigned_to, due_date, is_completed, estimated_hours) VALUES (101, 11, 'Market Research', 5, '2024-04-01', FALSE, 40);
INSERT INTO task_comments (comment_id, task_id, comment_body, author_id) VALUES (1001, 101, 'Need data from Sales.', 5);
INSERT INTO project_assignments (assignment_id, project_id, employee_id, role_description, assignment_start_date) VALUES (501, 11, 5, 'Analyst', '2024-02-01');