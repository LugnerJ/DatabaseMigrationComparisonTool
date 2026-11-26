DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS manager_role;
DROP ROLE IF EXISTS worker_role;
DROP USER IF EXISTS alice_user;
DROP USER IF EXISTS bob_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    budget_limit NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    manager_id INTEGER
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE DEFAULT CURRENT_DATE,
    department_id INTEGER REFERENCES departments(id),
    salary INTEGER,
    status VARCHAR(20)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    project_name VARCHAR(150) NOT NULL,
    start_date DATE NOT NULL,
    end_date DATE,
    department_id INTEGER REFERENCES departments(id),
    priority INTEGER,
    description TEXT
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role_name VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(200) NOT NULL,
    assigned_to INTEGER REFERENCES employees(id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level INTEGER,
    comments TEXT
);

CREATE ROLE manager_role;
CREATE ROLE worker_role;

CREATE USER alice_user WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER bob_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO manager_role;
GRANT SELECT, INSERT, UPDATE ON employees TO manager_role;
GRANT SELECT, INSERT, UPDATE ON projects TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_members TO manager_role;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO manager_role;

GRANT SELECT ON departments TO worker_role;
GRANT SELECT ON employees TO worker_role;
GRANT SELECT ON projects TO worker_role;
GRANT SELECT ON project_members TO worker_role;
GRANT SELECT, UPDATE(is_completed, actual_hours, comments) ON project_tasks TO worker_role;

GRANT manager_role TO alice_user;
GRANT worker_role TO bob_user;

INSERT INTO departments (department_name, location, budget_limit) VALUES ('Engineering', 'New York', 500000);
INSERT INTO departments (department_name, location, budget_limit) VALUES ('Marketing', 'London', 250000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@example.com', 1, 90000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@example.com', 2, 60000);
INSERT INTO projects (project_name, start_date, department_id, priority) VALUES ('Cloud Migration', '2023-01-01', 1, 1);
INSERT INTO projects (project_name, start_date, department_id, priority) VALUES ('Global Campaign', '2023-06-01', 2, 2);
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_members (project_id, employee_id, role_name) VALUES (2, 2, 'Content Manager');
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (1, 'Setup VPC', 1, '2023-02-01 17:00:00', 40, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (1, 'Database Migration', 1, '2023-03-01 17:00:00', 80, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (2, 'Write Blog', 2, '2023-07-01 17:00:00', 10, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (2, 'Email Blast', 2, '2023-07-15 17:00:00', 5, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (1, 'Audit Logs', 1, '2023-04-01 17:00:00', 20, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (2, 'Design Assets', 2, '2023-08-01 17:00:00', 30, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (1, 'IAM Configuration', 1, '2023-02-15 17:00:00', 15, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (2, 'Press Release', 2, '2023-09-01 17:00:00', 8, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (1, 'Security Review', 1, '2023-05-01 17:00:00', 60, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (2, 'Social Media Post', 2, '2023-08-15 17:00:00', 2, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (1, 'Frontend Refactor', 1, '2023-06-01 17:00:00', 100, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (2, 'Webinar Setup', 2, '2023-09-15 17:00:00', 25, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (1, 'Testing Phase', 1, '2023-07-01 17:00:00', 50, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (2, 'Post Mortem', 2, '2023-10-01 17:00:00', 5, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (1, 'Deployment', 1, '2023-08-01 17:00:00', 20, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (2, 'Summary Report', 2, '2023-10-15 17:00:00', 12, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (1, 'Backup Setup', 1, '2023-08-15 17:00:00', 10, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (2, 'Feedback Loop', 2, '2023-11-01 17:00:00', 15, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (1, 'Final Cleanup', 1, '2023-09-01 17:00:00', 5, 3);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (2, 'Final Report', 2, '2023-11-15 17:00:00', 10, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (1, 'Performance Tuning', 1, '2023-09-15 17:00:00', 40, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, due_date, estimated_hours, priority_level) VALUES (2, 'Archiving', 2, '2023-12-01 17:00:00', 5, 3);