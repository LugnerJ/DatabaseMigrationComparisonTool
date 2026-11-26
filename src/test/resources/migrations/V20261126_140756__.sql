DROP TABLE IF EXISTS project_assignments;
DROP TABLE IF EXISTS employee_performance;
DROP TABLE IF EXISTS audit_logs;
DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;
DROP USER IF EXISTS db_manager;
DROP USER IF EXISTS db_analyst;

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
    department_id INTEGER REFERENCES departments(department_id),
    hire_date DATE,
    salary INTEGER,
    status VARCHAR(50)
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    start_date DATE,
    end_date DATE,
    department_id INTEGER REFERENCES departments(department_id)
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    description TEXT,
    priority INTEGER,
    due_date DATE
);

CREATE TABLE employee_performance (
    performance_id SERIAL PRIMARY KEY,
    employee_id INTEGER REFERENCES employees(employee_id),
    evaluation_date DATE,
    score INTEGER,
    reviewer_comments TEXT
);

CREATE TABLE project_assignments (
    assignment_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100)
);

CREATE TABLE audit_logs (
    log_id SERIAL PRIMARY KEY,
    event_type VARCHAR(50),
    entity_name VARCHAR(100),
    performed_by VARCHAR(100),
    timestamp TIMESTAMP
);

CREATE USER db_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER db_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

GRANT SELECT, INSERT, UPDATE, DELETE ON departments TO db_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employees TO db_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON projects TO db_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_tasks TO db_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON employee_performance TO db_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON project_assignments TO db_manager;
GRANT SELECT, INSERT, UPDATE, DELETE ON audit_logs TO db_manager;

GRANT SELECT ON departments TO db_analyst;
GRANT SELECT ON employees TO db_analyst;
GRANT SELECT ON projects TO db_analyst;
GRANT SELECT ON project_tasks TO db_analyst;
GRANT SELECT ON employee_performance TO db_analyst;
GRANT SELECT ON project_assignments TO db_analyst;

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building B', 100000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building C', 250000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Alice', 'Smith', 'alice@company.com', 1, '2020-01-15', 85000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Bob', 'Jones', 'bob@company.com', 2, '2021-03-22', 60000, 'Active');
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary, status) VALUES ('Charlie', 'Brown', 'charlie@company.com', 1, '2022-07-10', 95000, 'Active');

INSERT INTO projects (title, start_date, end_date, department_id) VALUES ('Alpha System', '2023-01-01', '2023-12-31', 1);
INSERT INTO projects (title, start_date, end_date, department_id) VALUES ('Beta Migration', '2023-06-01', '2024-06-01', 1);

INSERT INTO project_tasks (project_id, description, priority, due_date) VALUES (1, 'Initial Setup', 1, '2023-02-01');
INSERT INTO project_tasks (project_id, description, priority, due_date) VALUES (1, 'Database Schema', 2, '2023-03-01');
INSERT INTO project_tasks (project_id, description, priority, due_date) VALUES (2, 'Legacy Import', 1, '2023-07-01');

INSERT INTO employee_performance (employee_id, evaluation_date, score, reviewer_comments) VALUES (1, '2023-01-01', 5, 'Excellent performance');
INSERT INTO employee_performance (employee_id, evaluation_date, score, reviewer_comments) VALUES (2, '2023-01-01', 4, 'Good work');

INSERT INTO project_assignments (project_id, employee_id, role) VALUES (1, 1, 'Lead Developer');
INSERT INTO project_assignments (project_id, employee_id, role) VALUES (2, 3, 'Senior Architect');

INSERT INTO audit_logs (event_type, entity_name, performed_by, timestamp) VALUES ('CREATE', 'departments', 'admin', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (event_type, entity_name, performed_by, timestamp) VALUES ('CREATE', 'employees', 'admin', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (event_type, entity_name, performed_by, timestamp) VALUES ('CREATE', 'projects', 'admin', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (event_type, entity_name, performed_by, timestamp) VALUES ('INSERT', 'projects', 'admin', CURRENT_TIMESTAMP);