DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE departments (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    budget NUMERIC(15, 2),
    location VARCHAR(100),
    established_date DATE,
    department_code CHAR(5) UNIQUE
);

CREATE TABLE employees (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE DEFAULT CURRENT_DATE,
    salary INTEGER,
    department_id INTEGER REFERENCES departments(id)
);

CREATE TABLE projects (
    id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    priority SMALLINT,
    budget_allocated INTEGER,
    owner_id INTEGER REFERENCES employees(id)
);

CREATE TABLE project_members (
    project_id INTEGER REFERENCES projects(id),
    employee_id INTEGER REFERENCES employees(id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (project_id, employee_id)
);

CREATE TABLE project_tasks (
    id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(id),
    task_name VARCHAR(255),
    assigned_to INTEGER REFERENCES employees(id),
    status VARCHAR(50),
    due_date TIMESTAMP,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    priority_level INTEGER,
    notes TEXT
);

GRANT SELECT, INSERT, UPDATE ON departments TO project_manager;
GRANT SELECT, INSERT, UPDATE ON employees TO project_manager;
GRANT SELECT, INSERT, UPDATE ON projects TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_members TO project_manager;
GRANT SELECT, INSERT, UPDATE ON project_tasks TO project_manager;

GRANT SELECT ON departments TO data_analyst;
GRANT SELECT ON employees TO data_analyst;
GRANT SELECT ON projects TO data_analyst;
GRANT SELECT ON project_members TO data_analyst;
GRANT SELECT ON project_tasks TO data_analyst;

INSERT INTO departments (name, budget, location, established_date, department_code) VALUES ('Engineering', 500000.00, 'New York', '2020-01-01', 'ENG01');
INSERT INTO departments (name, budget, location, established_date, department_code) VALUES ('Sales', 300000.00, 'San Francisco', '2020-02-15', 'SAL02');
INSERT INTO departments (name, budget, location, established_date, department_code) VALUES ('HR', 100000.00, 'Chicago', '2020-03-10', 'HR003');

INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Alice', 'Smith', 'alice@example.com', 95000, 1);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Bob', 'Johnson', 'bob@example.com', 85000, 2);
INSERT INTO employees (first_name, last_name, email, salary, department_id) VALUES ('Charlie', 'Davis', 'charlie@example.com', 75000, 1);

INSERT INTO projects (title, description, start_date, end_date, priority, budget_allocated, owner_id) VALUES ('Cloud Migration', 'Migrating to AWS', '2023-01-01', '2023-12-31', 1, 50000, 1);
INSERT INTO projects (title, description, start_date, end_date, priority, budget_allocated, owner_id) VALUES ('CRM Update', 'Updating the CRM system', '2023-06-01', '2023-09-01', 2, 25000, 2);

INSERT INTO project_tasks (project_id, task_name, assigned_to, status, due_date, estimated_hours, actual_hours, priority_level) VALUES (1, 'Initial Audit', 1, 'Completed', '2023-02-01', 40, 35, 1);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, due_date, estimated_hours, actual_hours, priority_level) VALUES (1, 'Data Backup', 3, 'In Progress', '2023-03-01', 80, 20, 2);
INSERT INTO project_tasks (project_id, task_name, assigned_to, status, due_date, estimated_hours, actual_hours, priority_level) VALUES (2, 'Design Phase', 2, 'Planning', '2023-07-01', 120, 0, 1);

CREATE TABLE audit_logs (id SERIAL PRIMARY KEY, action VARCHAR(255), occurred_at TIMESTAMP);
INSERT INTO audit_logs (action, occurred_at) VALUES ('Database Migration Initialized', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (action, occurred_at) VALUES ('Tables Created', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (action, occurred_at) VALUES ('Users Configured', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (action, occurred_at) VALUES ('Sample Data Injected', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (action, occurred_at) VALUES ('Permissions Granted', CURRENT_TIMESTAMP);
INSERT INTO audit_logs (action, occurred_at) VALUES ('Migration Complete', CURRENT_TIMESTAMP);