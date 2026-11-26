DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INTEGER REFERENCES departments(department_id),
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    salary INTEGER,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    name VARCHAR(255),
    start_date DATE,
    end_date DATE,
    priority INTEGER,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    title VARCHAR(255),
    description TEXT,
    due_date TIMESTAMP,
    status VARCHAR(50)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    author_id INTEGER REFERENCES employees(employee_id),
    comment_body TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    assigned_at DATE
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN emergency_contact VARCHAR(255);
ALTER TABLE employees ADD COLUMN office_code VARCHAR(10);
ALTER TABLE projects ADD COLUMN manager_id INTEGER;
ALTER TABLE projects ADD COLUMN budget_estimate INTEGER;
ALTER TABLE projects ADD COLUMN department_id INTEGER;
ALTER TABLE tasks ADD COLUMN estimated_hours INTEGER;
ALTER TABLE tasks ADD COLUMN actual_hours INTEGER;
ALTER TABLE tasks ADD COLUMN difficulty_level INTEGER;
ALTER TABLE departments ADD COLUMN manager_name VARCHAR(255);

INSERT INTO departments (name, budget, location) VALUES ('Engineering', 500000, 'Building A');
INSERT INTO departments (name, budget, location) VALUES ('Marketing', 200000, 'Building B');

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'John', 'Doe', 'jdoe@example.com', 85000, '2020-01-15');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (1, 'Jane', 'Smith', 'jsmith@example.com', 92000, '2019-03-22');

INSERT INTO projects (name, start_date, end_date, priority, status) VALUES ('Cloud Migration', '2023-06-01', '2024-06-01', 1, 'In Progress');
INSERT INTO projects (name, start_date, end_date, priority, status) VALUES ('Database Upgrade', '2023-08-10', '2023-12-01', 2, 'Pending');

INSERT INTO tasks (project_id, assigned_to, title, description, status) VALUES (1, 1, 'Setup VPC', 'Configure VPC and subnets', 'Open');
INSERT INTO tasks (project_id, assigned_to, title, description, status) VALUES (1, 2, 'IAM Roles', 'Define roles for microservices', 'In Progress');

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (1, 2, 'Need more access to AWS console');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (2, 1, 'Working on the security policies');

INSERT INTO project_assignments (project_id, employee_id, role, assigned_at) VALUES (1, 1, 'Lead', '2023-06-01');
INSERT INTO project_assignments (project_id, employee_id, role, assigned_at) VALUES (1, 2, 'Developer', '2023-06-05');

INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Bob', 'Brown', 'bbrown@example.com', 75000, '2021-05-10');
INSERT INTO employees (department_id, first_name, last_name, email, salary, hire_date) VALUES (2, 'Alice', 'White', 'awhite@example.com', 78000, '2022-02-12');

INSERT INTO tasks (project_id, assigned_to, title, description, status) VALUES (2, 2, 'Backup existing', 'Export data to S3', 'Open');
INSERT INTO tasks (project_id, assigned_to, title, description, status) VALUES (2, 1, 'Schema migration', 'Run Flyway scripts', 'Open');

INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (3, 1, 'Backup started');
INSERT INTO task_comments (task_id, author_id, comment_body) VALUES (4, 2, 'Reviewing scripts');

INSERT INTO project_assignments (project_id, employee_id, role, assigned_at) VALUES (2, 1, 'Architect', '2023-08-10');
INSERT INTO project_assignments (project_id, employee_id, role, assigned_at) VALUES (2, 2, 'Senior Developer', '2023-08-10');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN passport_number VARCHAR(50);
ALTER TABLE employees ADD COLUMN health_insurance_id VARCHAR(50);
ALTER TABLE departments ADD COLUMN head_count_limit INTEGER;
ALTER TABLE departments ADD COLUMN tax_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN sponsor_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN project_code VARCHAR(20);
ALTER TABLE tasks ADD COLUMN created_by_user_id INTEGER;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE task_comments ADD COLUMN importance_level INTEGER;