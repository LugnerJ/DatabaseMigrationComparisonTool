DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager_user;
DROP USER IF EXISTS data_analyst_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100) UNIQUE,
    department_id INT REFERENCES departments(department_id),
    hire_date DATE,
    salary INT
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    status VARCHAR(20) DEFAULT 'planned'
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    title VARCHAR(255),
    priority INT,
    due_date TIMESTAMP
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    comment_text TEXT,
    commented_by INT REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager_user;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager_user;

GRANT SELECT ON departments TO data_analyst_user;
GRANT SELECT ON employees TO data_analyst_user;
GRANT SELECT ON projects TO data_analyst_user;
GRANT SELECT ON tasks TO data_analyst_user;
GRANT SELECT ON task_comments TO data_analyst_user;
GRANT SELECT ON project_assignments TO data_analyst_user;

INSERT INTO departments (department_name, budget) VALUES ('Engineering', 500000.00);
INSERT INTO departments (department_name, budget) VALUES ('Marketing', 250000.00);
INSERT INTO departments (department_name, budget) VALUES ('Human Resources', 100000.00);
INSERT INTO departments (department_name, budget) VALUES ('Sales', 300000.00);
INSERT INTO departments (department_name, budget) VALUES ('Operations', 400000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice.smith@corp.com', 1, '2020-01-15', 90000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob.johnson@corp.com', 1, '2021-03-22', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie.davis@corp.com', 2, '2019-11-10', 70000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Diana', 'Evans', 'diana.evans@corp.com', 3, '2022-05-01', 65000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Edward', 'Franklin', 'edward.franklin@corp.com', 4, '2023-02-14', 75000);

INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Cloud Migration', '2024-01-01', '2024-12-31', 'active');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Mobile App Redesign', '2024-02-01', '2024-08-30', 'in-progress');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Internal Portal', '2024-03-01', '2024-06-30', 'active');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('Marketing Automation', '2024-04-01', '2024-09-30', 'planned');
INSERT INTO projects (project_name, start_date, end_date, status) VALUES ('HR System Upgrade', '2024-05-01', '2024-11-30', 'active');

INSERT INTO tasks (project_id, title, priority, due_date) VALUES (1, 'Setup Kubernetes Cluster', 1, '2024-02-15');
INSERT INTO tasks (project_id, title, priority, due_date) VALUES (1, 'Migrate Databases', 1, '2024-03-20');
INSERT INTO tasks (project_id, title, priority, due_date) VALUES (2, 'Design UX Prototypes', 2, '2024-03-01');
INSERT INTO tasks (project_id, title, priority, due_date) VALUES (3, 'Setup Auth Module', 3, '2024-04-10');
INSERT INTO tasks (project_id, title, priority, due_date) VALUES (5, 'Data Cleansing', 2, '2024-06-01');

INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (1, 'Infrastructure ready.', 1);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (2, 'Waiting for source DB access.', 2);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (3, 'Prototypes reviewed by stakeholders.', 3);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (4, 'Initial setup complete.', 1);
INSERT INTO task_comments (task_id, comment_text, commented_by) VALUES (5, 'Cleaning duplicate entries.', 4);

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'DevOps Engineer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'UI Designer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (5, 4, 'HR Coordinator');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (4, 5, 'Sales Strategist');

ALTER TABLE employees ADD COLUMN middle_name VARCHAR(50);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN address TEXT;
ALTER TABLE projects ADD COLUMN description TEXT;
ALTER TABLE projects ADD COLUMN priority_level INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE tasks ADD COLUMN actual_hours INT;
ALTER TABLE task_comments ADD COLUMN is_flagged BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN office_location VARCHAR(100);
ALTER TABLE departments ADD COLUMN manager_id INT;

UPDATE employees SET middle_name = 'Marie' WHERE employee_id = 1;
UPDATE employees SET phone_number = '555-0101' WHERE employee_id = 1;
UPDATE projects SET description = 'Migrating local infrastructure to AWS' WHERE project_id = 1;
UPDATE tasks SET estimated_hours = 40, actual_hours = 35 WHERE task_id = 1;
UPDATE departments SET office_location = 'Building A' WHERE department_id = 1;