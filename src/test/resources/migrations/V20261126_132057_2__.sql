DROP TABLE IF EXISTS project_tasks;
DROP TABLE IF EXISTS project_members;
DROP TABLE IF EXISTS projects;
DROP TABLE IF EXISTS departments;
DROP TABLE IF EXISTS employees;
DROP USER IF EXISTS project_manager;
DROP USER IF EXISTS data_analyst;

CREATE USER project_manager WITH PASSWORD 'iAmAHighlySecure!Password!1';
CREATE USER data_analyst WITH PASSWORD 'iAmAHighlySecure!Password!1';

CREATE TABLE employees (
    employee_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    email VARCHAR(255) UNIQUE,
    hire_date DATE,
    salary NUMERIC(12, 2),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE departments (
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) UNIQUE,
    location VARCHAR(100),
    manager_id INTEGER REFERENCES employees(employee_id),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE projects (
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(200) NOT NULL,
    department_id INTEGER REFERENCES departments(department_id),
    start_date DATE,
    end_date DATE,
    budget NUMERIC(15, 2),
    status VARCHAR(50),
    description TEXT,
    priority INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_members (
    member_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    employee_id INTEGER REFERENCES employees(employee_id),
    role VARCHAR(100),
    joined_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE project_tasks (
    task_id SERIAL PRIMARY KEY,
    project_id INTEGER REFERENCES projects(project_id),
    assigned_to INTEGER REFERENCES employees(employee_id),
    task_name VARCHAR(255),
    due_date TIMESTAMP,
    is_completed BOOLEAN DEFAULT FALSE,
    estimated_hours INTEGER,
    actual_hours INTEGER,
    notes TEXT,
    complexity_score INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

GRANT SELECT, INSERT, UPDATE ON ALL TABLES IN SCHEMA public TO project_manager;
GRANT SELECT ON ALL TABLES IN SCHEMA public TO data_analyst;

INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Alice', 'Smith', 'alice@company.com', '2020-01-15', 85000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Bob', 'Johnson', 'bob@company.com', '2021-03-22', 72000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Charlie', 'Davis', 'charlie@company.com', '2019-11-05', 95000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Diana', 'Evans', 'diana@company.com', '2022-06-10', 68000.00);
INSERT INTO employees (first_name, last_name, email, hire_date, salary) VALUES ('Eve', 'Foster', 'eve@company.com', '2023-01-20', 75000.00);

INSERT INTO departments (department_name, location, manager_id) VALUES ('Engineering', 'New York', 3);
INSERT INTO departments (department_name, location, manager_id) VALUES ('Marketing', 'Chicago', 1);

INSERT INTO projects (project_name, department_id, start_date, end_date, budget, status, priority) VALUES ('Cloud Migration', 1, '2023-09-01', '2024-09-01', 500000.00, 'In Progress', 1);
INSERT INTO projects (project_name, department_id, start_date, end_date, budget, status, priority) VALUES ('Brand Refresh', 2, '2023-10-15', '2024-03-31', 150000.00, 'Planning', 2);

INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 1, 'Lead');
INSERT INTO project_members (project_id, employee_id, role) VALUES (1, 2, 'Developer');
INSERT INTO project_members (project_id, employee_id, role) VALUES (2, 4, 'Designer');

INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours, complexity_score) VALUES (1, 2, 'Database Schema Design', '2023-10-01', 40, 5);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours, complexity_score) VALUES (1, 1, 'Infrastructure Setup', '2023-10-15', 80, 8);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours, complexity_score) VALUES (2, 4, 'Logo Iteration', '2023-11-01', 20, 3);
INSERT INTO project_tasks (project_id, assigned_to, task_name, due_date, estimated_hours, complexity_score) VALUES (2, 4, 'Color Palette Selection', '2023-11-15', 10, 2);

ALTER TABLE employees ADD COLUMN phone_number VARCHAR(20);
ALTER TABLE projects ADD COLUMN version_number INTEGER DEFAULT 1;
ALTER TABLE project_tasks ADD COLUMN priority_level INTEGER DEFAULT 3;
ALTER TABLE departments ADD COLUMN budget_cap NUMERIC(18, 2);
ALTER TABLE project_members ADD COLUMN hours_allocated INTEGER DEFAULT 0;
ALTER TABLE employees ADD COLUMN birth_date DATE;
ALTER TABLE projects ADD COLUMN is_confidential BOOLEAN DEFAULT FALSE;
ALTER TABLE departments ADD COLUMN floor_number INTEGER;
ALTER TABLE project_tasks ADD COLUMN is_billed BOOLEAN DEFAULT FALSE;
ALTER TABLE project_members ADD COLUMN is_lead BOOLEAN DEFAULT FALSE;