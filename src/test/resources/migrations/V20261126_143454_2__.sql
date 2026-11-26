DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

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
    is_active BOOLEAN DEFAULT TRUE
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    start_date DATE,
    end_date DATE,
    manager_id INTEGER REFERENCES employees(employee_id),
    priority_level INTEGER
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(50),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    task_name VARCHAR(255) NOT NULL,
    status VARCHAR(50),
    assigned_to INTEGER REFERENCES employees(employee_id),
    due_date DATE,
    complexity_score INTEGER,
    estimated_hours INTEGER
);

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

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

INSERT INTO departments (name, location, budget) VALUES ('Engineering', 'Building A', 500000.00);
INSERT INTO departments (name, location, budget) VALUES ('Marketing', 'Building B', 250000.00);
INSERT INTO departments (name, location, budget) VALUES ('HR', 'Building C', 100000.00);

INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@example.com', 1, '2020-01-15', 85000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Bob', 'Jones', 'bob@example.com', 1, '2021-03-22', 75000);
INSERT INTO employees (first_name, last_name, email, department_id, hire_date, salary) VALUES ('Charlie', 'Brown', 'charlie@example.com', 2, '2019-11-05', 65000);

INSERT INTO projects (title, description, start_date, end_date, manager_id, priority_level) VALUES ('Database Migration', 'Migrate systems to PostgreSQL 16', '2023-01-01', '2023-12-31', 1, 1);
INSERT INTO projects (title, description, start_date, end_date, manager_id, priority_level) VALUES ('Cloud Infra', 'Move to cloud', '2023-06-01', '2024-06-01', 2, 2);

INSERT INTO project_tasks (project_id, task_name, status, assigned_to, due_date, complexity_score, estimated_hours) VALUES (1, 'Schema Design', 'Completed', 1, '2023-02-01', 8, 40);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, due_date, complexity_score, estimated_hours) VALUES (1, 'Data Migration', 'In Progress', 2, '2023-05-01', 9, 120);
INSERT INTO project_tasks (project_id, task_name, status, assigned_to, due_date, complexity_score, estimated_hours) VALUES (2, 'Provision Servers', 'Pending', 1, '2023-07-01', 5, 20);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN budget_limit INTEGER;
ALTER TABLE project_tasks ADD COLUMN priority VARCHAR(20);
ALTER TABLE departments ADD COLUMN internal_code VARCHAR(10);
ALTER TABLE employees ADD COLUMN office_room_number VARCHAR(10);
ALTER TABLE projects ADD COLUMN tags TEXT;
ALTER TABLE project_tasks ADD COLUMN resolution_notes TEXT;
ALTER TABLE departments ADD COLUMN department_head_id INTEGER;
ALTER TABLE employees ADD COLUMN last_login TIMESTAMP;
ALTER TABLE projects ADD COLUMN project_type VARCHAR(50);