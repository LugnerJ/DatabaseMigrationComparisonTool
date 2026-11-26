DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS developer;

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(255) NOT NULL,
    location_code INT,
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    department_id INT REFERENCES departments(department_id),
    salary INT,
    is_active BOOLEAN DEFAULT TRUE,
    hire_date DATE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255),
    deadline DATE,
    priority INT,
    status_code VARCHAR(50),
    budget_limit INT
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    task_title VARCHAR(500),
    description TEXT,
    assigned_to INT REFERENCES employees(employee_id),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(task_id),
    comment_text TEXT,
    user_id INT REFERENCES employees(employee_id),
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(project_id),
    employee_id INT REFERENCES employees(employee_id),
    role_description VARCHAR(200),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer;
GRANT SELECT ON employees TO developer;
GRANT SELECT, UPDATE ON tasks TO developer;
GRANT SELECT, INSERT ON task_comments TO developer;

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE employees ADD COLUMN office_number INT;
ALTER TABLE employees ADD COLUMN shift_pattern VARCHAR(50);
ALTER TABLE employees ADD COLUMN emergency_contact_name VARCHAR(100);
ALTER TABLE employees ADD COLUMN emergency_contact_phone VARCHAR(20);
ALTER TABLE projects ADD COLUMN client_name VARCHAR(255);
ALTER TABLE projects ADD COLUMN contract_id VARCHAR(50);
ALTER TABLE projects ADD COLUMN tech_stack TEXT;
ALTER TABLE projects ADD COLUMN repository_url VARCHAR(500);
ALTER TABLE projects ADD COLUMN project_manager_id INT;

INSERT INTO departments (department_name, location_code, budget) VALUES ('Engineering', 101, 5000000);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Research', 102, 2500000);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Operations', 103, 1000000);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Sales', 104, 3000000);
INSERT INTO departments (department_name, location_code, budget) VALUES ('Marketing', 105, 1500000);

INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Alice', 'Smith', 'alice@company.com', 1, 95000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Bob', 'Jones', 'bob@company.com', 1, 88000);
INSERT INTO employees (first_name, last_name, email, department_id, salary) VALUES ('Charlie', 'Brown', 'charlie@company.com', 2, 75000);

INSERT INTO projects (project_name, deadline, priority, status_code, budget_limit) VALUES ('Migration Alpha', '2025-12-31', 1, 'ACTIVE', 50000);
INSERT INTO projects (project_name, deadline, priority, status_code, budget_limit) VALUES ('Research Beta', '2026-06-30', 2, 'PLANNED', 100000);

INSERT INTO tasks (project_id, task_title, assigned_to, is_completed) VALUES (1, 'Schema Design', 1, TRUE);
INSERT INTO tasks (project_id, task_title, assigned_to, is_completed) VALUES (1, 'Data Migration', 2, FALSE);

INSERT INTO task_comments (task_id, comment_text, user_id) VALUES (1, 'Initial schema created', 1);
INSERT INTO task_comments (task_id, comment_text, user_id) VALUES (1, 'Reviewed by QA', 2);

INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 1, 'Lead Architect');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (1, 2, 'Backend Developer');
INSERT INTO project_assignments (project_id, employee_id, role_description) VALUES (2, 3, 'Data Analyst');