DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS application_user;
CREATE USER application_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE,
    salary INT,
    status VARCHAR(50) DEFAULT 'active'
);
CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INT REFERENCES departments(department_id),
    priority INT,
    description TEXT
);
CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    assigned_to INT REFERENCES employees(employee_id),
    due_date DATE,
    is_completed BOOLEAN DEFAULT FALSE
);
CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES project_tasks(task_id),
    author_id INT REFERENCES employees(employee_id),
    comment_text TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(100),
    hours_allocated INT
);
GRANT SELECT, INSERT, UPDATE ON departments TO application_user;
GRANT SELECT, INSERT, UPDATE ON employees TO application_user;
GRANT SELECT, INSERT, UPDATE ON projects TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO application_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO application_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO application_user;
INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('John', 'Doe', 'john.doe@corp.com', 1, '2023-01-10', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Jane', 'Smith', 'jane.smith@corp.com', 1, '2022-05-15', 92000);
INSERT INTO projects (project_name, start_date, end_date, department_id, priority, description) VALUES ('Infrastructure Migration', '2024-01-01', '2024-12-31', 1, 1, 'Migrating on-prem servers');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed) VALUES (1, 'Database Schema Setup', 1, '2024-02-01', TRUE);
INSERT INTO task_comments (task_id, author_id, comment_text) VALUES (1, 2, 'Initial schema design complete and reviewed');
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_room VARCHAR(10);
ALTER TABLE projects ADD COLUMN progress_percentage INT DEFAULT 0;
ALTER TABLE projects ADD COLUMN project_lead INT;
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE departments ADD COLUMN manager_id INT;
ALTER TABLE task_comments ADD COLUMN importance_level INT DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN start_date DATE;
ALTER TABLE projects RENAME COLUMN description TO details;
ALTER TABLE employees RENAME COLUMN salary TO annual_salary;
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, annual_salary) VALUES ('Robert', 'Brown', 'r.brown@corp.com', 2, '2023-09-01', 65000);
INSERT INTO projects (project_name, start_date, end_date, department_id, priority, details) VALUES ('Social Media Campaign', '2024-03-01', '2024-06-01', 2, 2, 'Spring marketing push');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed) VALUES (2, 'Design Banners', 3, '2024-03-15', FALSE);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (1, 1, 'Lead Developer', 400);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (2, 3, 'Designer', 150);
UPDATE departments SET internal_code = 'ENG-001' WHERE name = 'Engineering';
UPDATE departments SET internal_code = 'MKT-001' WHERE name = 'Marketing';
UPDATE projects SET progress_percentage = 50 WHERE project_id = 1;
UPDATE projects SET progress_percentage = 10 WHERE project_id = 2;
INSERT INTO task_comments (task_id, author_id, comment_text, importance_level) VALUES (2, 3, 'Need high resolution assets', 2);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, annual_salary) VALUES ('Alice', 'Johnson', 'alice.j@corp.com', 1, '2021-11-12', 98000);
INSERT INTO projects (project_name, start_date, end_date, department_id, priority, details) VALUES ('Security Audit', '2024-04-01', '2024-05-01', 1, 1, 'Compliance check');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed) VALUES (3, 'Run automated scans', 4, '2024-04-05', FALSE);
ALTER TABLE employees ALTER COLUMN first_name SET NOT NULL;
ALTER TABLE departments ALTER COLUMN name SET NOT NULL;
ALTER TABLE project_tasks ALTER COLUMN task_name SET NOT NULL;
ALTER TABLE projects ALTER COLUMN project_name SET NOT NULL;
ALTER TABLE task_comments ALTER COLUMN comment_text SET NOT NULL;
ALTER TABLE project_assignments ALTER COLUMN role SET NOT NULL;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0102' WHERE employee_id = 2;
UPDATE employees SET phone_number = '555-0103' WHERE employee_id = 3;
UPDATE employees SET phone_number = '555-0104' WHERE employee_id = 4;
UPDATE employees SET office_room = '101' WHERE employee_id = 1;
UPDATE employees SET office_room = '102' WHERE employee_id = 2;
UPDATE employees SET office_room = '201' WHERE employee_id = 3;
UPDATE employees SET office_room = '105' WHERE employee_id = 4;
INSERT INTO task_comments (task_id, author_id, comment_text, importance_level) VALUES (3, 4, 'Scanners updated to version 2.0', 3);
INSERT INTO project_assignments (project_id, employee_id, role, hours_allocated) VALUES (3, 4, 'Security Lead', 80);
UPDATE projects SET project_lead = 4 WHERE project_id = 3;
UPDATE projects SET project_lead = 1 WHERE project_id = 1;
UPDATE projects SET project_lead = 3 WHERE project_id = 2;
UPDATE departments SET manager_id = 2 WHERE department_id = 1;
UPDATE departments SET manager_id = 3 WHERE department_id = 2;
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, is_completed) VALUES (1, 'Documentation update', 2, '2024-05-01', FALSE);
INSERT INTO task_comments (task_id, author_id, comment_text, importance_level) VALUES (4, 1, 'Waiting for technical inputs', 1);
UPDATE project_assignments SET start_date = '2024-01-01' WHERE assignment_id = 1;
UPDATE project_assignments SET start_date = '2024-03-01' WHERE assignment_id = 2;
UPDATE project_assignments SET start_date = '2024-04-01' WHERE assignment_id = 3;
UPDATE employees SET annual_salary = annual_salary + 5000 WHERE department_id = 1;
UPDATE departments SET budget = budget + 50000 WHERE name = 'Engineering';
GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO application_user;