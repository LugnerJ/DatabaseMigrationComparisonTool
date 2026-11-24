DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_metadata;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS department_members;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    is_active BOOLEAN DEFAULT TRUE,
    job_title VARCHAR(100)
);
CREATE TABLE departments (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    budget NUMERIC(15, 2),
    location VARCHAR(100)
);
CREATE TABLE department_members (
    member_id INT PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    department_id INT REFERENCES departments(department_id),
    join_date DATE
);
CREATE TABLE projects (
    project_id INT PRIMARY KEY,
    project_name VARCHAR(200),
    start_date DATE,
    end_date DATE,
    status VARCHAR(50)
);
CREATE TABLE tasks (
    task_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    assigned_to INT REFERENCES employees(employee_id),
    title VARCHAR(255),
    description TEXT,
    priority INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_metadata (
    metadata_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    key_name VARCHAR(50),
    key_value TEXT
);
CREATE TABLE task_comments (
    comment_id INT PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    commenter_id INT REFERENCES employees(employee_id),
    content TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id INT PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description TEXT
);
INSERT INTO employees VALUES (1, 'Alice', 'Smith', 'alice@example.com', '2020-01-01', TRUE, 'Manager');
INSERT INTO employees VALUES (2, 'Bob', 'Jones', 'bob@example.com', '2021-02-15', TRUE, 'Developer');
INSERT INTO departments VALUES (10, 'Engineering', 500000.00, 'Building A');
INSERT INTO departments VALUES (20, 'Sales', 250000.00, 'Building B');
INSERT INTO department_members VALUES (1, 1, 10, '2020-01-01');
INSERT INTO department_members VALUES (2, 2, 10, '2021-02-15');
INSERT INTO projects VALUES (100, 'Cloud Migration', '2023-01-01', '2023-12-31', 'In Progress');
INSERT INTO tasks VALUES (1000, 100, 2, 'Setup API', 'Configure endpoints', 1, CURRENT_TIMESTAMP);
INSERT INTO task_metadata VALUES (5000, 1000, 'complexity', 'high');
INSERT INTO task_comments VALUES (9000, 1000, 1, 'Looks good');
INSERT INTO project_assignments VALUES (1, 100, 1, 'Lead');
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN department_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE projects ADD COLUMN priority_level INT;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE tasks ADD COLUMN due_date DATE;
ALTER TABLE tasks ADD COLUMN completion_percentage INT;
ALTER TABLE task_comments ADD COLUMN visibility_level VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(100);
ALTER TABLE projects ADD COLUMN budget_estimate NUMERIC(15, 2);
ALTER TABLE departments ADD COLUMN established_year INT;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE employees ADD COLUMN access_level INT;
ALTER TABLE projects ADD COLUMN region VARCHAR(50);
ALTER TABLE tasks ADD COLUMN tag VARCHAR(50);
ALTER TABLE task_metadata ADD COLUMN created_by VARCHAR(50);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE departments ADD COLUMN floor_number INT;
ALTER TABLE project_assignments ADD COLUMN participation_percentage INT;