DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS task_comments;
DROP TABLE IF EXISTS tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS dev_user;

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    code VARCHAR(10) UNIQUE NOT NULL,
    office_location VARCHAR(255),
    budget NUMERIC(15, 2),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    department_id INT REFERENCES departments(id),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    job_title VARCHAR(100),
    salary INT,
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INT REFERENCES employees(id),
    priority INT DEFAULT 1,
    status VARCHAR(50)
);

CREATE TABLE tasks (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    assigned_to INT REFERENCES employees(id),
    title VARCHAR(255) NOT NULL,
    details TEXT,
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INT
);

CREATE TABLE task_comments (
    id SERIAL PRIMARY KEY,
    task_id INT REFERENCES tasks(id),
    employee_id INT REFERENCES employees(id),
    comment_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    id SERIAL PRIMARY KEY,
    project_id INT REFERENCES projects(id),
    employee_id INT REFERENCES employees(id),
    role VARCHAR(100),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER dev_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT, INSERT, UPDATE ON task_comments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_assignments TO project_manager;

GRANT SELECT ON departments TO dev_user;
GRANT SELECT ON employees TO dev_user;
GRANT SELECT ON projects TO dev_user;
GRANT SELECT, INSERT, UPDATE ON tasks TO dev_user;
GRANT SELECT, INSERT ON task_comments TO dev_user;

ALTER TABLE departments ADD COLUMN internal_notes TEXT;
ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN severity_level INT DEFAULT 1;
ALTER TABLE tasks ADD COLUMN sprint_id INT;

INSERT INTO departments (name, code, office_location, budget) VALUES ('Engineering', 'ENG', 'Building A', 500000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Human Resources', 'HR', 'Building B', 100000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Sales', 'SAL', 'Building C', 250000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Marketing', 'MKT', 'Building D', 150000.00);
INSERT INTO departments (name, code, office_location, budget) VALUES ('Finance', 'FIN', 'Building E', 200000.00);

INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title, salary) VALUES (1, 'Alice', 'Smith', 'alice@company.com', '2020-01-15', 'Lead Engineer', 95000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title, salary) VALUES (1, 'Bob', 'Jones', 'bob@company.com', '2021-03-22', 'Developer', 80000);
INSERT INTO employees (department_id, first_name, last_name, email, hire_date, job_title, salary) VALUES (2, 'Charlie', 'Brown', 'charlie@company.com', '2019-06-10', 'HR Manager', 70000);

INSERT INTO projects (name, description, start_date, manager_id, status) VALUES ('Cloud Migration', 'Move servers to AWS', '2023-01-01', 1, 'In Progress');
INSERT INTO projects (name, description, start_date, manager_id, status) VALUES ('Database Upgrade', 'Upgrade Postgres to 16', '2023-06-01', 2, 'Planned');

INSERT INTO tasks (project_id, assigned_to, title, details, estimated_hours) VALUES (1, 1, 'Setup VPC', 'Configure network rules', 10);
INSERT INTO tasks (project_id, assigned_to, title, details, estimated_hours) VALUES (1, 2, 'Migration Script', 'Write SQL dump scripts', 20);
INSERT INTO tasks (project_id, assigned_to, title, details, estimated_hours) VALUES (2, 2, 'Compatibility Check', 'Check for breaking changes', 15);

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Manager');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 2, 'Lead Dev');

UPDATE employees SET salary = salary + 5000 WHERE job_title = 'Lead Engineer';
UPDATE projects SET status = 'Completed' WHERE id = 1 AND version_number > 0;
UPDATE tasks SET is_completed = TRUE WHERE id = 1;

ALTER TABLE employees RENAME COLUMN job_title TO designation;
ALTER TABLE tasks RENAME COLUMN details TO description;
ALTER TABLE projects RENAME COLUMN manager_id TO lead_manager_id;