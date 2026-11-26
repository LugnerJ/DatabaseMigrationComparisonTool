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
    department_name VARCHAR(100) NOT NULL,
    location_city VARCHAR(100),
    budget_code INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    hire_date DATE NOT NULL,
    salary NUMERIC(12, 2),
    department_id INTEGER REFERENCES departments(department_id),
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    priority_level INTEGER,
    manager_id INTEGER REFERENCES employees(employee_id),
    status VARCHAR(50)
);

CREATE TABLE tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_description TEXT,
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    is_completed BOOLEAN DEFAULT FALSE
);

CREATE TABLE task_comments (
    comment_id SERIAL PRIMARY KEY,
    task_id INTEGER REFERENCES tasks(task_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    comment_text TEXT,
    comment_timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role_description VARCHAR(100),
    assignment_start_date DATE,
    allocation_percentage INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER developer_user WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON tasks TO project_manager;
GRANT SELECT ON task_comments TO project_manager;
GRANT SELECT, INSERT ON project_assignments TO project_manager;

GRANT SELECT ON departments TO developer_user;
GRANT SELECT ON employees TO developer_user;
GRANT SELECT, UPDATE ON tasks TO developer_user;
GRANT SELECT, INSERT ON task_comments TO developer_user;
GRANT SELECT ON projects TO developer_user;

INSERT INTO departments (department_name, location_city, budget_code) VALUES ('Engineering', 'Berlin', 1001);
INSERT INTO departments (department_name, location_city, budget_code) VALUES ('Design', 'Munich', 1002);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('John', 'Doe', 'john.doe@example.com', '2020-01-15', 75000.00, 1);
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id) VALUES ('Jane', 'Smith', 'jane.smith@example.com', '2021-03-22', 82000.00, 1);
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id, status) VALUES ('Database Migration', '2023-01-01', '2024-01-01', 1, 1, 'In Progress');
INSERT INTO tasks (project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours) VALUES (1, 'Setup schemas', 2, '2023-06-01', 40, 35);
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (1, 1, 'Initial migration step completed.');
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_start_date, allocation_percentage) VALUES (1, 2, 'Lead Developer', '2023-01-01', 100);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_total NUMERIC(15, 2);
ALTER TABLE tasks ADD COLUMN severity_level VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ALTER COLUMN salary SET DEFAULT 0;
ALTER TABLE projects ALTER COLUMN priority_level SET DEFAULT 3;
ALTER TABLE task_comments ALTER COLUMN comment_timestamp SET DEFAULT CURRENT_TIMESTAMP;
ALTER TABLE project_assignments ALTER COLUMN allocation_percentage SET DEFAULT 50;

INSERT INTO departments (department_name, location_city, budget_code, internal_code) VALUES ('Operations', 'Hamburg', 1003, 'OPS-01');
INSERT INTO departments (department_name, location_city, budget_code, internal_code) VALUES ('Marketing', 'Berlin', 1004, 'MKT-01');
INSERT INTO departments (department_name, location_city, budget_code, internal_code) VALUES ('Finance', 'Frankfurt', 1005, 'FIN-01');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, phone_number) VALUES ('Alice', 'Brown', 'alice.brown@example.com', '2022-05-10', 68000.00, 2, '030-123456');
INSERT INTO employees (first_name, last_name, email, hire_date, salary, department_id, phone_number) VALUES ('Bob', 'Wilson', 'bob.wilson@example.com', '2022-06-15', 72000.00, 3, '040-654321');
INSERT INTO projects (project_name, start_date, end_date, priority_level, manager_id, status, budget_total) VALUES ('Cloud Infra', '2023-02-01', '2024-02-01', 2, 2, 'Planning', 500000.00);
INSERT INTO tasks (project_id, task_description, assigned_to, due_date, estimated_hours, actual_hours, severity_level) VALUES (2, 'Load testing', 1, '2023-07-01', 60, 0, 'High');
INSERT INTO task_comments (task_id, employee_id, comment_text) VALUES (2, 2, 'Load testing pending results.');
INSERT INTO project_assignments (project_id, employee_id, role_description, assignment_start_date, allocation_percentage) VALUES (2, 1, 'Consultant', '2023-02-01', 25);