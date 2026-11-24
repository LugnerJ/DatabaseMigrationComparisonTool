DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE,
    salary INTEGER
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER
);
CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    due_date TIMESTAMP,
    assigned_to INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50),
    estimated_hours INTEGER
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_name VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    comment_text TEXT,
    author_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';
GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON tasks TO data_analyst;
GRANT SELECT ON project_assignments TO data_analyst;
INSERT INTO departments (department_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (department_name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, 85000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 2, 75000);
INSERT INTO projects (project_name, manager_id, priority_level) VALUES ('Database Migration', 1, 1);
INSERT INTO tasks (project_id, task_description, status, estimated_hours) VALUES (1, 'Schema design', 'In Progress', 40);
INSERT INTO tasks (project_id, task_description, status, estimated_hours) VALUES (1, 'Data migration', 'Pending', 80);
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 2, 'Project Coordinator');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial schema definition complete', 1);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (2, 'Waiting for production access', 1);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_location VARCHAR(100);
ALTER TABLE projects ADD COLUMN progress_percentage INTEGER DEFAULT 0;
ALTER TABLE tasks ADD COLUMN severity_score INTEGER DEFAULT 0;
INSERT INTO departments (department_name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO departments (department_name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (department_name, budget) VALUES ('Operations', 400000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Brown', 'alice.brown@corp.com', 3, 60000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Wilson', 'bob.wilson@corp.com', 4, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 5, 70000);
INSERT INTO projects (project_name, manager_id, priority_level) VALUES ('Cloud Infra', 2, 2);
INSERT INTO projects (project_name, manager_id, priority_level) VALUES ('Internal Portal', 3, 3);
INSERT INTO tasks (project_id, task_description, status, estimated_hours) VALUES (2, 'Setup VPC', 'Completed', 20);
INSERT INTO tasks (project_id, task_description, status, estimated_hours) VALUES (3, 'Design UI', 'Pending', 50);
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 3, 'DevOps Engineer');
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (3, 4, 'Designer');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'VPC ready', 3);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (4, 'UI mockup in progress', 4);
INSERT INTO departments (department_name, budget) VALUES ('Finance', 200000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Eve', 'Miller', 'eve.miller@corp.com', 6, 95000);
INSERT INTO projects (project_name, manager_id, priority_level) VALUES ('Tax Audit', 4, 1);
INSERT INTO tasks (project_id, task_description, status, estimated_hours) VALUES (1, 'Code Review', 'Pending', 10);
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (1, 3, 'Security Lead');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Reviewed PR #123', 3);
INSERT INTO departments (department_name, budget) VALUES ('IT Support', 150000.00);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Frank', 'Moore', 'frank.moore@corp.com', 7, 50000);
INSERT INTO projects (project_name, manager_id, priority_level) VALUES ('Desktop Upgrade', 4, 3);
INSERT INTO tasks (project_id, task_description, status, estimated_hours) VALUES (2, 'Software Audit', 'Pending', 30);
INSERT INTO project_assignments (project_id, employee_id, role_name) VALUES (2, 5, 'Support Lead');
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (3, 'Desktop audit phase started', 5)