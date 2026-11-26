DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP ROLE IF EXISTS intern_user;
DROP ROLE IF EXISTS manager_user;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_city VARCHAR(100),
    budget_code INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    department_id INT REFERENCES departments(department_id),
    salary INT,
    hire_date DATE,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_description TEXT,
    priority INT,
    deadline TIMESTAMP,
    assigned_to INT REFERENCES employees(employee_id)
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    comment_text TEXT,
    created_by INT REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    employee_id INT REFERENCES employees(employee_id),
    project_id INT REFERENCES projects(project_id),
    role_description VARCHAR(200)
);

CREATE ROLE intern_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';
CREATE ROLE manager_user WITH LOGIN PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT ON departments, employees, projects, tasks, task_comments, project_assignments TO intern_user;
GRANT SELECT, INSERT, UPDATE ON tasks, task_comments, project_assignments TO manager_user;

INSERT INTO departments (department_name, location_city, budget_code) VALUES ('Engineering', 'Berlin', 1001);
INSERT INTO departments (department_name, location_city, budget_code) VALUES ('HR', 'Munich', 1002);
INSERT INTO departments (department_name, location_city, budget_code) VALUES ('Sales', 'Hamburg', 1003);

INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 80000, '2020-01-10');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 75000, '2021-03-15');
INSERT INTO employees (first_name, last_name, email, department_id, salary, hire_date) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 60000, '2022-05-20');

INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Database Migration', '2023-01-01', '2023-12-31', 1, 'In Progress');
INSERT INTO projects (project_name, start_date, end_date, manager_id, status) VALUES ('Cloud Infra', '2023-06-01', '2024-06-01', 2, 'Planning');

INSERT INTO tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Schema design', 1, 1);
INSERT INTO tasks (project_id, task_description, priority, assigned_to) VALUES (1, 'Data migration script', 2, 2);
INSERT INTO tasks (project_id, task_description, priority, assigned_to) VALUES (2, 'Networking setup', 1, 2);

INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Design approved by lead', 1);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (1, 'Starting implementation', 2);
INSERT INTO task_comments (task_id, comment_text, created_by) VALUES (2, 'Reviewing complexity', 1);

INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 1, 'Developer');
INSERT INTO project_assignments (employee_id, project_id, role_description) VALUES (2, 2, 'DevOps');

ALTER TABLE departments ADD COLUMN internal_code VARCHAR(20);
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN cost_estimate NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN estimated_hours INT;
ALTER TABLE task_comments ADD COLUMN visibility_level INT DEFAULT 1;
ALTER TABLE project_assignments ADD COLUMN is_primary BOOLEAN DEFAULT TRUE;

CREATE INDEX idx_emp_dept ON employees(department_id);
CREATE INDEX idx_tasks_project ON tasks(project_id);
CREATE INDEX idx_task_comments_task ON task_comments(task_id);
CREATE INDEX idx_projects_manager ON projects(manager_id);

GRANT ALL PRIVILEGES ON ALL TABLES IN SCHEMA public TO manager_user;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO intern_user;