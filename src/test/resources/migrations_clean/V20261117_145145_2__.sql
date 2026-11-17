DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS task_details;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS developer_role;
DROP ROLE IF EXISTS guest_user;
CREATE ROLE manager_role;
CREATE ROLE developer_role;
CREATE ROLE guest_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code INT,
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(department_id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    lead_id INT REFERENCES employees(employee_id),
    start_date DATE,
    end_date DATE,
    status_code INT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority_level INT DEFAULT 1,
    estimated_hours INT,
    assigned_to INT REFERENCES employees(employee_id)
);
CREATE TABLE task_details (
    detail_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    meta_info TEXT,
    is_completed BOOLEAN DEFAULT FALSE,
    completion_date TIMESTAMP
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    comment_text TEXT,
    author_id INT REFERENCES employees(employee_id),
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(255),
    allocation_percent INT
);
INSERT INTO departments (department_name, location_code, budget_limit) VALUES ('Engineering', 101, 500000.00);
INSERT INTO departments (department_name, location_code, budget_limit) VALUES ('Research', 102, 750000.00);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'John', 'Doe', 'jdoe@corp.com', 85000);
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (1, 'Jane', 'Smith', 'jsmith@corp.com', 92000);
INSERT INTO projects (project_name, lead_id, start_date, status_code) VALUES ('Cloud Migration', 1, '2023-01-01', 1);
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours) VALUES (1, 'Database Refactoring', 5, 40);
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours) VALUES (1, 'API Documentation', 2, 20);
INSERT INTO task_details (task_id, meta_info, is_completed) VALUES (1, 'Requires high availability clusters', FALSE);
INSERT INTO task_comments (task_id, comment_text, author_id) VALUES (1, 'Initial analysis complete', 2);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percent) VALUES (1, 1, 'Tech Lead', 100);
GRANT SELECT ON departments TO developer_role;
GRANT SELECT, INSERT ON employees TO manager_role;
GRANT SELECT ON projects TO guest_user;
GRANT SELECT ON project_tasks TO guest_user;
ALTER TABLE employees ADD COLUMN middle_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN internal_code VARCHAR(50);
ALTER TABLE projects ADD COLUMN priority INT;
ALTER TABLE projects ADD COLUMN owner_group VARCHAR(100);
ALTER TABLE project_tasks ADD COLUMN due_date DATE;
ALTER TABLE project_tasks ADD COLUMN category VARCHAR(50);
ALTER TABLE task_details ADD COLUMN reviewer_id INT;
ALTER TABLE task_comments ADD COLUMN is_pinned BOOLEAN DEFAULT FALSE;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE project_assignments ADD COLUMN end_date DATE;
UPDATE employees SET salary = salary + 5000 WHERE salary < 90000;
UPDATE project_tasks SET priority_level = 10 WHERE estimated_hours > 50;
UPDATE projects SET status_code = 2 WHERE start_date < '2023-06-01';
UPDATE task_details SET is_completed = TRUE WHERE task_id = 1;
UPDATE project_assignments SET role_description = 'Senior ' || role_description WHERE allocation_percent > 80;
INSERT INTO employees (department_id, first_name, last_name, email, salary) VALUES (2, 'Alice', 'Brown', 'abrown@corp.com', 95000);
INSERT INTO project_tasks (project_id, task_description, priority_level, estimated_hours) VALUES (1, 'Security Audit', 5, 60);
INSERT INTO project_assignments (project_id, employee_id, role_description, allocation_percent) VALUES (1, 3, 'Security Analyst', 50);
GRANT ALL PRIVILEGES ON TABLE departments TO manager_role;
GRANT ALL PRIVILEGES ON TABLE employees TO manager_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO manager_role;
GRANT USAGE ON ALL SEQUENCES IN SCHEMA public TO developer_role;